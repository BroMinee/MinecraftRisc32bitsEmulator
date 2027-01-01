/* llama2.c — adapted for RISC-V emulator on Minecraft */
/* Based on run.c by Andrej Karpathy */
/* Model and tokenizer are embedded in the binary */

#include <stdint.h>
#include <stddef.h>
#include "lib/stdlib.h"
#include "lib/string.h"
#include "lib/stdio.h"
#include "lib/math.h"
#include "lib/display.h"
#include "lib/timer.h"

// Embedded model and tokenizer data
#include "stories260K.h"
#include "tok512.h"

// ----------------------------------------------------------------------------
// Transformer model

typedef struct {
    int dim;
    int hidden_dim;
    int n_layers;
    int n_heads;
    int n_kv_heads;
    int vocab_size;
    int seq_len;
} Config;

typedef struct {
    float* token_embedding_table;
    float* rms_att_weight;
    float* rms_ffn_weight;
    float* wq;
    float* wk;
    float* wv;
    float* wo;
    float* w1;
    float* w2;
    float* w3;
    float* rms_final_weight;
    float* wcls;
} TransformerWeights;

typedef struct {
    float *x;
    float *xb;
    float *xb2;
    float *hb;
    float *hb2;
    float *q;
    float *k;
    float *v;
    float *att;
    float *logits;
    float* key_cache;
    float* value_cache;
    float* rope_freq;
    float* rope_cos;
    float* rope_sin;
} RunState;

typedef struct {
    Config config;
    TransformerWeights weights;
    RunState state;
} Transformer;

static void malloc_run_state(RunState* s, Config* p) {
    int kv_dim = (p->dim * p->n_kv_heads) / p->n_heads;
    s->x = calloc(p->dim, sizeof(float));
    s->xb = calloc(p->dim, sizeof(float));
    s->xb2 = calloc(p->dim, sizeof(float));
    s->hb = calloc(p->hidden_dim, sizeof(float));
    s->hb2 = calloc(p->hidden_dim, sizeof(float));
    s->q = calloc(p->dim, sizeof(float));
    s->key_cache = calloc(p->n_layers * p->seq_len * kv_dim, sizeof(float));
    s->value_cache = calloc(p->n_layers * p->seq_len * kv_dim, sizeof(float));
    s->att = calloc(p->n_heads * p->seq_len, sizeof(float));
    s->logits = calloc(p->vocab_size, sizeof(float));
    int head_size = p->dim / p->n_heads;
    s->rope_freq = calloc(p->dim / 2, sizeof(float));
    s->rope_cos = calloc(p->dim / 2, sizeof(float));
    s->rope_sin = calloc(p->dim / 2, sizeof(float));
    for (int i = 0; i < p->dim; i += 2) {
        int head_dim = i % head_size;
        s->rope_freq[i / 2] = 1.0f / powf(10000.0f, head_dim / (float)head_size);
    }
}

static void memory_map_weights(TransformerWeights *w, Config* p, float* ptr, int shared_weights) {
    int head_size = p->dim / p->n_heads;
    unsigned long long n_layers = p->n_layers;
    w->token_embedding_table = ptr;
    ptr += p->vocab_size * p->dim;
    w->rms_att_weight = ptr;
    ptr += n_layers * p->dim;
    w->wq = ptr;
    ptr += n_layers * p->dim * (p->n_heads * head_size);
    w->wk = ptr;
    ptr += n_layers * p->dim * (p->n_kv_heads * head_size);
    w->wv = ptr;
    ptr += n_layers * p->dim * (p->n_kv_heads * head_size);
    w->wo = ptr;
    ptr += n_layers * (p->n_heads * head_size) * p->dim;
    w->rms_ffn_weight = ptr;
    ptr += n_layers * p->dim;
    w->w1 = ptr;
    ptr += n_layers * p->dim * p->hidden_dim;
    w->w2 = ptr;
    ptr += n_layers * p->hidden_dim * p->dim;
    w->w3 = ptr;
    ptr += n_layers * p->dim * p->hidden_dim;
    w->rms_final_weight = ptr;
    ptr += p->dim;
    ptr += p->seq_len * head_size / 2; // skip freq_cis_real
    ptr += p->seq_len * head_size / 2; // skip freq_cis_imag
    w->wcls = shared_weights ? w->token_embedding_table : ptr;
}

static void build_transformer(Transformer *t) {
    unsigned char* data = stories260K_bin;
    memcpy(&t->config, data, sizeof(Config));
    int shared_weights = t->config.vocab_size > 0 ? 1 : 0;
    t->config.vocab_size = abs(t->config.vocab_size);
    float* weights_ptr = (float*)(data + sizeof(Config));
    memory_map_weights(&t->weights, &t->config, weights_ptr, shared_weights);
    malloc_run_state(&t->state, &t->config);
}

// ----------------------------------------------------------------------------
// neural net blocks

// expf inlined in the hot loops (softmax, SiLU): same range reduction as the lib expf,
// e^r by a polynomial in Horner form (much cheaper on the emulator than the lib's 12 divisions)
static inline __attribute__((always_inline)) float expf_inline(float x) {
    if (x > 88.0f) return 3.4028235e+38f;
    if (x < -88.0f) return 0.0f;

    float ln2 = 0.6931471805599453f;
    float inv_ln2 = 1.4426950408889634f;

    float kf = x * inv_ln2;
    int k = (int)(kf + (kf > 0.0f ? 0.5f : -0.5f));
    float r = x - k * ln2;

    // e^r for |r| <= ln2/2: degree 7 Taylor polynomial in Horner form (7 fmadd instead of 12 divisions)
    float sum = 1.0f / 5040.0f;
    sum = sum * r + 1.0f / 720.0f;
    sum = sum * r + 1.0f / 120.0f;
    sum = sum * r + 1.0f / 24.0f;
    sum = sum * r + 1.0f / 6.0f;
    sum = sum * r + 0.5f;
    sum = sum * r + 1.0f;
    sum = sum * r + 1.0f;

    float pow2 = 1.0f;
    if (k >= -126) {
        // 2^k is a normal float: built from its exponent bits, same value as the loops below.
        // fmv.w.x keeps it in a register (a union goes through the stack: sw then a slow flw)
        unsigned int bits_pow2 = (unsigned int)(k + 127) << 23;
        __asm__("fmv.w.x %0, %1" : "=f"(pow2) : "r"(bits_pow2));
    } else if (k > 0) {
        for (int i = 0; i < k; i++) pow2 *= 2.0f;
    } else {
        for (int i = 0; i < -k; i++) pow2 *= 0.5f;
    }

    return sum * pow2;
}

static void rmsnorm(float* o, float* x, float* weight, int size) {
    float ss = 0.0f;
    for (int j = 0; j < size; j++) {
        ss += x[j] * x[j];
    }
    ss /= size;
    ss += 1e-5f;
    ss = 1.0f / sqrtf(ss);
    for (int j = 0; j < size; j++) {
        o[j] = weight[j] * (ss * x[j]);
    }
}

static void softmax(float* x, int size) {
    float max_val = x[0];
    for (int i = 1; i < size; i++) {
        if (x[i] > max_val) {
            max_val = x[i];
        }
    }
    float sum = 0.0f;
    for (int i = 0; i < size; i++) {
        x[i] = expf_inline(x[i] - max_val);
        sum += x[i];
    }
    for (int i = 0; i < size; i++) {
        x[i] /= sum;
    }
}

#define MM_LOAD(k) float x##k = x[j + k];
#define MM_MAC(k) val += wr[k] * x##k;
#define MM_REP(M) M(0) M(1) M(2) M(3) M(4) M(5) M(6) M(7) M(8) M(9) M(10) M(11) M(12) M(13) M(14) M(15)

// xout = w (d x n) . x, same operations in the same order as the plain loop:
// x is read 16 values at a time into registers, the partial sums go through xout.
static __attribute__((noinline)) void matmul(float* xout, float* x, float* w, int n, int d) {
    int j = 0;
    for (; j + 16 <= n; j += 16) {
        MM_REP(MM_LOAD)
        float* wr = w + j;
        for (int i = 0; i < d; i++) {
            float val = j == 0 ? 0.0f : xout[i];
            MM_REP(MM_MAC)
            xout[i] = val;
            wr += n;
        }
    }
    if (j < n) {
        for (int i = 0; i < d; i++) {
            float val = j == 0 ? 0.0f : xout[i];
            for (int k = j; k < n; k++) {
                val += w[i * n + k] * x[k];
            }
            xout[i] = val;
        }
    }
}

#define HS_REP(M) M(0) M(1) M(2) M(3) M(4) M(5) M(6) M(7)
#define HS_LOAD_Q(n) float q##n = q[n];
#define HS_DOT(n) score += q##n * k[n];
#define HS_ZERO(n) float xb##n = 0.0f;
#define HS_ACC(n) xb##n += a * v[n];
#define HS_STORE(n) xb[n] = xb##n;

static float* forward(Transformer* transformer, int token, int pos) {
    Config* p = &transformer->config;
    TransformerWeights* w = &transformer->weights;
    RunState* s = &transformer->state;
    float *x = s->x;
    int dim = p->dim;
    int kv_dim = (p->dim * p->n_kv_heads) / p->n_heads;
    int kv_mul = p->n_heads / p->n_kv_heads;
    int hidden_dim = p->hidden_dim;
    int head_size = dim / p->n_heads;

    float* content_row = w->token_embedding_table + token * dim;
    memcpy(x, content_row, dim * sizeof(*x));

    // RoPE rotation factors depend only on pos: computed once for all layers
    for (int i = 0; i < dim; i += 2) {
        float val = pos * s->rope_freq[i / 2];
        s->rope_cos[i / 2] = cosf(val);
        s->rope_sin[i / 2] = sinf(val);
    }
    float score_scale = sqrtf(head_size);

    for (unsigned long long l = 0; l < p->n_layers; l++) {
        rmsnorm(s->xb, x, w->rms_att_weight + l*dim, dim);
        int loff = l * p->seq_len * kv_dim;
        s->k = s->key_cache + loff + pos * kv_dim;
        s->v = s->value_cache + loff + pos * kv_dim;
        matmul(s->q, s->xb, w->wq + l*dim*dim, dim, dim);
        matmul(s->k, s->xb, w->wk + l*dim*kv_dim, dim, kv_dim);
        matmul(s->v, s->xb, w->wv + l*dim*kv_dim, dim, kv_dim);

        for (int i = 0; i < dim; i += 2) {
            float fcr = s->rope_cos[i / 2];
            float fci = s->rope_sin[i / 2];
            int rotn = i < kv_dim ? 2 : 1;
            for (int v = 0; v < rotn; v++) {
                float* vec = v == 0 ? s->q : s->k;
                float v0 = vec[i];
                float v1 = vec[i+1];
                vec[i]   = v0 * fcr - v1 * fci;
                vec[i+1] = v0 * fci + v1 * fcr;
            }
        }

        for (int h = 0; h < p->n_heads && head_size == 8; h++) {
            // head_size 8: q and the xb accumulators stay in registers, same operations in the same order
            float* q = s->q + h * 8;
            float* att = s->att + h * p->seq_len;
            HS_REP(HS_LOAD_Q)
            for (int t = 0; t <= pos; t++) {
                float* k = s->key_cache + loff + t * kv_dim + (h / kv_mul) * 8;
                float score = 0.0f;
                HS_REP(HS_DOT)
                score /= score_scale;
                att[t] = score;
            }
            softmax(att, pos + 1);
            HS_REP(HS_ZERO)
            for (int t = 0; t <= pos; t++) {
                float* v = s->value_cache + loff + t * kv_dim + (h / kv_mul) * 8;
                float a = att[t];
                HS_REP(HS_ACC)
            }
            float* xb = s->xb + h * 8;
            HS_REP(HS_STORE)
        }
        for (int h = 0; h < p->n_heads && head_size != 8; h++) {
            float* q = s->q + h * head_size;
            float* att = s->att + h * p->seq_len;
            for (int t = 0; t <= pos; t++) {
                float* k = s->key_cache + loff + t * kv_dim + (h / kv_mul) * head_size;
                float score = 0.0f;
                for (int i = 0; i < head_size; i++) {
                    score += q[i] * k[i];
                }
                score /= score_scale;
                att[t] = score;
            }
            softmax(att, pos + 1);
            float* xb = s->xb + h * head_size;
            memset(xb, 0, head_size * sizeof(float));
            for (int t = 0; t <= pos; t++) {
                float* v = s->value_cache + loff + t * kv_dim + (h / kv_mul) * head_size;
                float a = att[t];
                for (int i = 0; i < head_size; i++) {
                    xb[i] += a * v[i];
                }
            }
        }

        matmul(s->xb2, s->xb, w->wo + l*dim*dim, dim, dim);
        for (int i = 0; i < dim; i++) {
            x[i] += s->xb2[i];
        }
        rmsnorm(s->xb, x, w->rms_ffn_weight + l*dim, dim);
        matmul(s->hb, s->xb, w->w1 + l*dim*hidden_dim, dim, hidden_dim);
        matmul(s->hb2, s->xb, w->w3 + l*dim*hidden_dim, dim, hidden_dim);
        for (int i = 0; i < hidden_dim; i++) {
            float val = s->hb[i];
            val *= (1.0f / (1.0f + expf_inline(-val)));
            val *= s->hb2[i];
            s->hb[i] = val;
        }
        matmul(s->xb, s->hb, w->w2 + l*dim*hidden_dim, hidden_dim, dim);
        for (int i = 0; i < dim; i++) {
            x[i] += s->xb[i];
        }
    }

    rmsnorm(x, x, w->rms_final_weight, dim);
    matmul(s->logits, x, w->wcls, p->dim, p->vocab_size);
    return s->logits;
}

// ----------------------------------------------------------------------------
// Tokenizer

typedef struct {
    char *str;
    int id;
} TokenIndex;

typedef struct {
    char** vocab;
    float* vocab_scores;
    TokenIndex *sorted_vocab;
    int vocab_size;
    unsigned int max_token_length;
    unsigned char byte_pieces[512];
} Tokenizer;

static int compare_tokens(const void *a, const void *b) {
    return strcmp(((TokenIndex*)a)->str, ((TokenIndex*)b)->str);
}

static void build_tokenizer(Tokenizer* t, int vocab_size) {
    t->vocab_size = vocab_size;
    t->vocab = (char**)malloc(vocab_size * sizeof(char*));
    t->vocab_scores = (float*)malloc(vocab_size * sizeof(float));
    t->sorted_vocab = (void*)0;
    for (int i = 0; i < 256; i++) {
        t->byte_pieces[i * 2] = (unsigned char)i;
        t->byte_pieces[i * 2 + 1] = '\0';
    }
    unsigned char* ptr = tok512_bin;
    memcpy(&t->max_token_length, ptr, sizeof(int));
    ptr += sizeof(int);
    int len;
    for (int i = 0; i < vocab_size; i++) {
        memcpy(t->vocab_scores + i, ptr, sizeof(float));
        ptr += sizeof(float);
        memcpy(&len, ptr, sizeof(int));
        ptr += sizeof(int);
        t->vocab[i] = (char *)malloc(len + 1);
        memcpy(t->vocab[i], ptr, len);
        ptr += len;
        t->vocab[i][len] = '\0';
    }
}

// Parse "<0xNN>" pattern, return 1 if matched and write byte_val
static int parse_hex_byte(const char *piece, unsigned char *byte_val) {
    if (piece[0] != '<' || piece[1] != '0' || piece[2] != 'x') return 0;
    // Parse two hex digits
    unsigned char val = 0;
    for (int i = 3; i < 5; i++) {
        char c = piece[i];
        val <<= 4;
        if (c >= '0' && c <= '9') val |= c - '0';
        else if (c >= 'a' && c <= 'f') val |= c - 'a' + 10;
        else if (c >= 'A' && c <= 'F') val |= c - 'A' + 10;
        else return 0;
    }
    if (piece[5] != '>') return 0;
    *byte_val = val;
    return 1;
}

static char* decode(Tokenizer* t, int prev_token, int token) {
    char *piece = t->vocab[token];
    if (prev_token == 1 && piece[0] == ' ') { piece++; }
    unsigned char byte_val;
    if (parse_hex_byte(piece, &byte_val)) {
        piece = (char*)t->byte_pieces + byte_val * 2;
    }
    return piece;
}

static int is_printable(unsigned char c) {
    return (c >= 32 && c <= 126);
}

static int is_space(unsigned char c) {
    return (c == ' ' || c == '\t' || c == '\n' || c == '\r');
}

static void safe_print(char *piece) {
    if (piece == (void*)0) return;
    if (piece[0] == '\0') return;
    if (piece[1] == '\0') {
        unsigned char byte_val = piece[0];
        if (!(is_printable(byte_val) || is_space(byte_val))) {
            return;
        }
    }
    my_printf("%s", piece);
}

static int str_lookup(char *str, TokenIndex *sorted_vocab, int vocab_size) {
    TokenIndex tok;
    tok.str = str;
    TokenIndex *res = bsearch(&tok, sorted_vocab, vocab_size, sizeof(TokenIndex), compare_tokens);
    return res != (void*)0 ? res->id : -1;
}

// Simple strcat: append src to dest, return dest
static char *my_strcat(char *dest, const char *src) {
    char *d = dest;
    while (*d) d++;
    while ((*d++ = *src++));
    return dest;
}

static void encode(Tokenizer* t, char *text, int bos, int eos, int *tokens, int *n_tokens) {
    if (t->sorted_vocab == (void*)0) {
        t->sorted_vocab = malloc(t->vocab_size * sizeof(TokenIndex));
        for (int i = 0; i < t->vocab_size; i++) {
            t->sorted_vocab[i].str = t->vocab[i];
            t->sorted_vocab[i].id = i;
        }
        qsort(t->sorted_vocab, t->vocab_size, sizeof(TokenIndex), compare_tokens);
    }

    char* str_buffer = malloc((t->max_token_length * 2 + 1 + 2) * sizeof(char));
    size_t str_len = 0;
    *n_tokens = 0;
    if (bos) tokens[(*n_tokens)++] = 1;

    if (text[0] != '\0') {
        int dummy_prefix = str_lookup(" ", t->sorted_vocab, t->vocab_size);
        tokens[(*n_tokens)++] = dummy_prefix;
    }

    for (char *c = text; *c != '\0'; c++) {
        if ((*c & 0xC0) != 0x80) {
            str_len = 0;
        }
        str_buffer[str_len++] = *c;
        str_buffer[str_len] = '\0';
        if ((*(c+1) & 0xC0) == 0x80 && str_len < 4) {
            continue;
        }
        int id = str_lookup(str_buffer, t->sorted_vocab, t->vocab_size);
        if (id != -1) {
            tokens[(*n_tokens)++] = id;
        } else {
            for (size_t i = 0; i < str_len; i++) {
                tokens[(*n_tokens)++] = (unsigned char)str_buffer[i] + 3;
            }
        }
        str_len = 0;
    }

    while (1) {
        float best_score = -1e10f;
        int best_id = -1;
        int best_idx = -1;
        for (int i = 0; i < (*n_tokens - 1); i++) {
            // Build merged string
            str_buffer[0] = '\0';
            my_strcat(str_buffer, t->vocab[tokens[i]]);
            my_strcat(str_buffer, t->vocab[tokens[i+1]]);
            int id = str_lookup(str_buffer, t->sorted_vocab, t->vocab_size);
            if (id != -1 && t->vocab_scores[id] > best_score) {
                best_score = t->vocab_scores[id];
                best_id = id;
                best_idx = i;
            }
        }
        if (best_idx == -1) break;
        tokens[best_idx] = best_id;
        for (int i = best_idx + 1; i < (*n_tokens - 1); i++) {
            tokens[i] = tokens[i+1];
        }
        (*n_tokens)--;
    }

    if (eos) tokens[(*n_tokens)++] = 2;
}

// ----------------------------------------------------------------------------
// Sampler (argmax only — deterministic, no RNG needed)

static int sample_argmax(float* probabilities, int n) {
    int max_i = 0;
    float max_p = probabilities[0];
    for (int i = 1; i < n; i++) {
        if (probabilities[i] > max_p) {
            max_i = i;
            max_p = probabilities[i];
        }
    }
    return max_i;
}

// ----------------------------------------------------------------------------
// Screen: the story is also written on the 64x64 screen, each token in a random colour.
// draw_char uses 6x7 cells, so the screen holds 9 lines of 10 characters. When it is full,
// the text scrolls up one line (only the cells that change are redrawn).

#define TERM_COLS 10
#define TERM_ROWS 9
#define RANDOM_MMIO (*(volatile uint32_t *)0x0FFE0200)

static char term_char[TERM_ROWS][TERM_COLS];
static uint32_t term_color[TERM_ROWS][TERM_COLS];
static int term_x, term_y;
static int term_word;   // column where the word being written starts on the current line

// random light colour (each channel in 128..255, readable on the black screen)
static uint32_t random_color(void) {
    uint32_t v = RANDOM_MMIO;
    return (((v & 0x7F) + 0x80) << 16) | ((((v >> 7) & 0x7F) + 0x80) << 8) | (((v >> 14) & 0x7F) + 0x80);
}

// replace what cell (row, col) shows by c in colour color
static void term_set(int row, int col, char c, uint32_t color) {
    int x = col * 6, y = row * 7;
    if (term_char[row][col] > ' ') {
        for (int dy = 0; dy < 5; dy++)
            for (int dx = 1; dx < 6; dx++)
                write_pixel(x + dx, y + dy, 255, 0, 0, 0);
    }
    term_char[row][col] = c;
    term_color[row][col] = color;
    if (c > ' ') draw_char(x, y, c, color >> 16, (color >> 8) & 0xFF, color & 0xFF);
}

static void term_newline(void) {
    term_x = 0;
    term_word = 0;
    if (term_y < TERM_ROWS - 1) { term_y++; return; }
    for (int row = 0; row < TERM_ROWS; row++)
        for (int col = 0; col < TERM_COLS; col++) {
            char c = row < TERM_ROWS - 1 ? term_char[row + 1][col] : 0;
            uint32_t color = row < TERM_ROWS - 1 ? term_color[row + 1][col] : 0;
            if (c != term_char[row][col] || (c > ' ' && color != term_color[row][col]))
                term_set(row, col, c, color);
        }
}

static void term_print(const char *piece) {
    uint32_t color = random_color();
    for (; *piece; piece++) {
        char c = *piece;
        if (c == '\n') { term_newline(); continue; }
        if (c < ' ' || c > '~') continue;
        if (term_x == TERM_COLS) {
            if (c == ' ') { term_newline(); continue; }
            // the line is full in the middle of a word: the word moves to the next line
            int start = term_word;
            char word[TERM_COLS];
            uint32_t word_color[TERM_COLS];
            for (int col = start; col < TERM_COLS; col++) {
                word[col - start] = term_char[term_y][col];
                word_color[col - start] = term_color[term_y][col];
                if (start > 0) term_set(term_y, col, 0, 0);
            }
            term_newline();
            if (start > 0)
                for (int i = 0; i < TERM_COLS - start; i++) term_set(term_y, term_x++, word[i], word_color[i]);
        }
        term_set(term_y, term_x++, c, color);
        if (c == ' ') term_word = term_x;
    }
}

// ----------------------------------------------------------------------------
// main

int main() {
    // Build transformer from embedded data
    Transformer transformer;
    build_transformer(&transformer);
    int steps = transformer.config.seq_len; // generate max tokens
    my_printf("[llama2] transformer loaded\n");

    // Build tokenizer from embedded data
    Tokenizer tokenizer;
    build_tokenizer(&tokenizer, transformer.config.vocab_size);
    my_printf("[llama2] tokenizer ready\n");

    // Encode empty prompt (just BOS token)
    int num_prompt_tokens = 0;
    int prompt_tokens[4];
    char *prompt = "";
    encode(&tokenizer, prompt, 1, 0, prompt_tokens, &num_prompt_tokens);

    // Generate tokens
    int token = prompt_tokens[0];
    my_printf("[llama2] starting forward\n");
    stopwatch_t token_time;
    stopwatch_start(&token_time);
    for (int pos = 0; pos < steps; pos++) {
        float* logits = forward(&transformer, token, pos);

        int next;
        if (pos < num_prompt_tokens - 1) {
            next = prompt_tokens[pos + 1];
        } else {
            // Greedy argmax (temperature = 0)
            next = sample_argmax(logits, transformer.config.vocab_size);
        }

        if (next == 1) break; // BOS = end of sequence

        char* piece = decode(&tokenizer, token, next);
        safe_print(piece);
        term_print(piece);
        token = next;

        my_printf("[llama2] Token %d took ~%d seconds\n", pos + 1, stopwatch_lap(&token_time));
    }
    my_printf("\n");

    return 0;
}

#!/usr/bin/env python3
"""Measure performance of datapack functions via the Sniffer jvmtimer count report.

Connects to the Sniffer DAP endpoint, runs `/jvmtimer profile report <namespace>`,
reads the `snifferProfilerCountReport` event, resets the timers, and outputs a
markdown report: a summary of the emulated CPU (instructions from `cycle stats`, time of the CPU loop,
µs per instruction, instructions per second), a collapsible tree grouped by namespace and path (like the tree
view of the Sniffer profiler panel), and a flat table sorted by average time descending.

Requirements:
    - No other DAP client (VS Code) attached: only one DAP session is accepted.
    - jvmtimer in count mode (`/jvmtimer mode count`).
    - If auth is enabled, accept the connection prompt in game.
    - For the CPU summary: run it right after the program, before anything resets `cycle stats`.

Usage:
    python3 measure_perf.py
    python3 measure_perf.py computer:instruction/add computer:instruction/sub   # keep only these functions
    NAMESPACE=other python3 measure_perf.py
"""

import asyncio
import json
import math
import os
import sys
import websockets

WS_URL = os.environ.get("SNIFFER_DAP_URL", "ws://localhost:25599/dap")
NAMESPACE = os.environ.get("NAMESPACE", "computer")
# Long enough for the player to accept the in-game connection prompt.
HANDSHAKE_TIMEOUT = 120
REQUEST_TIMEOUT = 30
# Loops that run the emulated CPU: their time is the CPU time of the summary.
CPU_LOOPS = ("cycle/do_n_cycles", "cycle/run_until_end")

NAN_RESULT = {
    "total_us": float("nan"),
    "count": 0,
    "avg_us": float("nan"),
    "max_us": float("nan"),
    "min_us": float("nan"),
}


class DapClient:
    """Minimal DAP client over WebSocket, using Content-Length framing like lsp4j."""

    def __init__(self, ws):
        self.ws = ws
        self.seq = 0
        self.buffer = b""
        self.pending = []  # messages already parsed but not consumed yet

    async def send_request(self, command, arguments=None):
        self.seq += 1
        msg = {"seq": self.seq, "type": "request", "command": command}
        if arguments is not None:
            msg["arguments"] = arguments
        body = json.dumps(msg).encode("utf-8")
        await self.ws.send(f"Content-Length: {len(body)}\r\n\r\n".encode("ascii") + body)
        return self.seq

    def _parse_buffer(self):
        while True:
            sep = self.buffer.find(b"\r\n\r\n")
            if sep == -1:
                return
            length = None
            for line in self.buffer[:sep].decode("ascii").split("\r\n"):
                name, _, value = line.partition(":")
                if name.strip().lower() == "content-length":
                    length = int(value.strip())
            if length is None:
                raise ValueError(f"DAP header without Content-Length: {self.buffer[:sep]!r}")
            start = sep + 4
            if len(self.buffer) < start + length:
                return
            self.pending.append(json.loads(self.buffer[start:start + length].decode("utf-8")))
            self.buffer = self.buffer[start + length:]

    async def next_message(self, timeout):
        while not self.pending:
            frame = await asyncio.wait_for(self.ws.recv(), timeout=timeout)
            self.buffer += frame.encode("utf-8") if isinstance(frame, str) else frame
            self._parse_buffer()
        return self.pending.pop(0)

    async def request(self, command, arguments=None, timeout=REQUEST_TIMEOUT, on_event=None):
        """Send a request and return its response; events received meanwhile go to on_event."""
        seq = await self.send_request(command, arguments)
        while True:
            msg = await self.next_message(timeout)
            if msg.get("type") == "response" and msg.get("request_seq") == seq:
                if not msg.get("success", False):
                    raise RuntimeError(f"DAP '{command}' failed: {msg.get('message')}")
                return msg.get("body")
            if msg.get("type") == "event" and on_event:
                on_event(msg)


def format_time(us):
    """Format microseconds to a human-readable string."""
    if math.isnan(us):
        return "NaN"
    if us >= 1000:
        return f"{us / 1000:.3f}ms"
    return f"{us:.3f}μs"


def entry_to_result(entry):
    count = entry["count"]
    total_us = entry["totalNs"] / 1000.0
    return {
        "count": count,
        "total_us": total_us,
        "avg_us": total_us / count if count else float("nan"),
        "min_us": entry["minNs"] / 1000.0,
        "max_us": entry["maxNs"] / 1000.0,
    }


async def measure(namespace):
    """Return (results by function, value of `cycle stats` or None)."""
    report = None
    cycles = None

    def on_event(msg):
        nonlocal report
        if msg.get("event") == "snifferProfilerCountReport":
            report = msg.get("body")
        elif msg.get("event") == "output":
            text = msg.get("body", {}).get("output", "").strip()
            if text:
                print(f"  [mc] {text}")

    async with websockets.connect(WS_URL, max_size=None) as ws:
        dap = DapClient(ws)

        print("Waiting for connection approval (accept the prompt in game if asked)...")
        await dap.request("initialize", {
            "clientID": "measure_perf",
            "adapterID": "sniffer",
            "linesStartAt1": True,
            "columnsStartAt1": True,
        }, timeout=HANDSHAKE_TIMEOUT, on_event=on_event)
        # No 'attach': it would start forwarding every game log line as output events.
        await dap.request("configurationDone", on_event=on_event)
        print("Connected.")

        body = await dap.request("evaluate", {
            "expression": f"/jvmtimer profile report {namespace}",
            "context": "repl",
        }, on_event=on_event)
        if body and body.get("result") == "0":
            print("Report command failed (no timer with count > 0, or not in count mode?).")

        # The event is emitted during the command, but don't rely on the ordering.
        deadline = asyncio.get_running_loop().time() + 5
        while report is None:
            remaining = deadline - asyncio.get_running_loop().time()
            if remaining <= 0:
                break
            try:
                msg = await dap.next_message(remaining)
            except asyncio.TimeoutError:
                break
            if msg.get("type") == "event":
                on_event(msg)

        body = await dap.request("evaluate", {
            "expression": "/scoreboard players get cycle stats",
            "context": "repl",
        }, on_event=on_event)
        try:
            cycles = int(body.get("result"))
        except (AttributeError, TypeError, ValueError):
            print(f"Could not read 'cycle stats' (got {body!r}): no CPU summary.")

        if report is not None:
            print("\nResetting timers...")
            await dap.request("evaluate", {
                "expression": f"/jvmtimer profile reset {namespace}",
                "context": "repl",
            }, on_event=on_event)
            print("Timers reset.")

        await dap.request("disconnect", {}, on_event=on_event)

    if report is None:
        return {}, cycles
    return {entry["function"]: entry_to_result(entry) for entry in report["timers"]}, cycles


def cpu_summary(results, namespace, cycles):
    """Markdown lines on the emulated CPU: instructions, CPU loop time, µs per instruction, instructions per second."""
    if cycles is None:
        return []
    loops = [(f"{namespace}:{loop}", results[f"{namespace}:{loop}"]) for loop in CPU_LOOPS
             if f"{namespace}:{loop}" in results and results[f"{namespace}:{loop}"]["count"]]
    count = f"{cycles:,}".replace(",", "\u202f")
    lines = ["## Emulated CPU", "", f"- Instructions executed (`cycle stats`): **{count}**"]
    if not loops:
        return lines + ["- No CPU loop timer (" + ", ".join(f"`{l}`" for l in CPU_LOOPS) + ") in the report.", ""]
    total_us = sum(r["total_us"] for _, r in loops)
    names = " + ".join(f"`{name.partition(':')[2]}`" for name, _ in loops)
    lines.append(f"- CPU time ({names}): **{format_time(total_us)}**")
    if cycles > 0 and total_us > 0:
        per_s = f"{cycles / total_us * 1e6:,.0f}".replace(",", "\u202f")
        lines += [f"- Per instruction: **{format_time(total_us / cycles)}**", f"- Throughput: **{per_s} instructions/s**"]
    return lines + ["", "`cycle stats` counts the instructions since the last start of the CPU: run this script right after the "
                    "program, before it is started again.", ""]


def format_row(name, r):
    count = r['count'] if r['count'] else "NaN"
    return (
        f"| {name} | {count} | {format_time(r['total_us'])} "
        f"| {format_time(r['avg_us'])} | {format_time(r['min_us'])} | {format_time(r['max_us'])} |"
    )


class TreeNode:
    def __init__(self, segment):
        self.segment = segment
        self.result = None  # set if this node is an actual timer
        self.children = {}
        self.count = 0
        self.total_us = 0.0
        self.min_us = math.inf
        self.max_us = 0.0


def split_function(name):
    """'computer:alu/float/add' -> ['computer:', 'alu', 'float', 'add']"""
    ns, colon, rest = name.partition(":")
    if colon:
        return [ns + ":"] + rest.split("/")
    return name.split("/")


def build_tree(results):
    root = TreeNode("")
    for name, r in results.items():
        node = root
        for seg in split_function(name):
            node = node.children.setdefault(seg, TreeNode(seg))
        node.result = r
    aggregate(root)
    return root


def aggregate(node):
    """Aggregate stats bottom-up; a node with its own timer keeps its own stats."""
    for child in node.children.values():
        aggregate(child)
    if node.result is not None:
        r = node.result
        node.count = r["count"]
        node.total_us = 0.0 if math.isnan(r["total_us"]) else r["total_us"]
        node.min_us = math.inf if math.isnan(r["min_us"]) else r["min_us"]
        node.max_us = 0.0 if math.isnan(r["max_us"]) else r["max_us"]
        return
    for child in node.children.values():
        node.count += child.count
        node.total_us += child.total_us
        node.min_us = min(node.min_us, child.min_us)
        node.max_us = max(node.max_us, child.max_us)


def weight(total_us, grand_total):
    return total_us / grand_total * 100 if grand_total > 0 else 0.0


def bar(pct, width=10):
    """Text version of the Sniffer profiler bar: filled cells proportional to pct."""
    eighths = max(0, min(width * 8, round(pct / 100 * width * 8)))
    full, part = divmod(eighths, 8)
    partial = " ▏▎▍▌▋▊▉"[part].strip()
    return "█" * full + partial + "░" * (width - full - len(partial))


def node_cells(node, grand_total):
    """Count, Total, Avg, Min, Max, Weight % like the Sniffer tree view: '—' for avg/min/max on group nodes."""
    count = f"{node.count:,}".replace(",", "\u202f") if node.count else "NaN"
    total = format_time(node.total_us) if node.count else "NaN"
    if node.result is not None:
        r = node.result
        avg, mn, mx = format_time(r["avg_us"]), format_time(r["min_us"]), format_time(r["max_us"])
    else:
        avg = mn = mx = "—"
    pct = weight(node.total_us, grand_total)
    return count, total, avg, mn, mx, f"{bar(pct)} {pct:.1f}%"


def tree_view(node, grand_total, depth=0):
    """Render the Sniffer profiler tree view: one collapsible <details> per folder, children sorted by total time
    descending; the leaf timers of a folder are listed in a table, its sub-folders nested below it."""
    out = []
    children = sorted(node.children.values(), key=lambda c: -c.total_us)
    leaves = [c for c in children if not c.children]
    if leaves:
        out += ["", "| Function | Count | Total | Avg | Min | Max | Weight % |", "|---|--:|--:|--:|--:|--:|---|"]
        out += ["| " + " | ".join((c.segment,) + node_cells(c, grand_total)) + " |" for c in leaves]
        out.append("")
    for c in children:
        if not c.children:
            continue
        count, total, avg, mn, mx, pct = node_cells(c, grand_total)
        own = f" · avg {avg} · min {mn} · max {mx}" if c.result is not None else ""
        out += [
            "<details open>",
            f"<summary><b>{c.segment}</b> — {pct} · {total} · {count} calls{own}</summary>",
            "<blockquote>",
        ]
        out += tree_view(c, grand_total, depth + 1)
        out += ["</blockquote>", "</details>", ""]
    return out


def generate_markdown(results, summary=()):
    """Generate markdown with the CPU summary, a collapsible tree (like the Sniffer profiler tree view) and a flat table sorted by average time."""
    if not results:
        return "# Performance Report\n\nNo data collected.\n"

    header = "| Instruction | Count | Total | Average | Min | Max |\n|---|---|---|---|---|---|"

    # Table 1: collapsible tree grouped by namespace then path, children sorted by total time descending
    root = build_tree(results)
    tree = "\n".join(tree_view(root, root.total_us))

    # Table 2: by average time descending (NaN at the bottom)
    by_avg = sorted(results.keys(), key=lambda n: -results[n]['avg_us'] if not math.isnan(results[n]['avg_us']) else float('inf'))
    avg_rows = [format_row(name, results[name]) for name in by_avg]

    md = "# Performance Report\n\n" + "".join(line + "\n" for line in summary) + f"""## Tree (by total time)

""" + tree + f"""

## By Average Time (descending)

{header}
""" + "\n".join(avg_rows) + "\n"

    return md


def main():
    only = sys.argv[1:]

    print(f"Requesting count report for namespace '{NAMESPACE}'...")
    results, cycles = asyncio.run(measure(NAMESPACE))
    summary = cpu_summary(results, NAMESPACE, cycles)

    if only:
        # Functions asked for but never called are absent from the report: show them as NaN.
        results = {name: results.get(name, NAN_RESULT) for name in only}

    for name in sorted(results):
        r = results[name]
        print(f"  {name}: avg={format_time(r['avg_us'])}, count={r['count']}")

    for line in summary:
        if line.startswith("- "):
            print("  " + line[2:].replace("**", "").replace("`", ""))

    md = generate_markdown(results, summary)

    out_path = "perf_report.md"
    with open(out_path, "w") as f:
        f.write(md)

    print(f"\nReport written to {out_path}")


if __name__ == "__main__":
    main()

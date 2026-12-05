#!/usr/bin/env python3
"""
Generate a .mcfunction restore script from the current Minecraft RISC-V emulator state.

Usage:
  python3 savestate.py save <name>  -- generate .mcfunction from current state
  python3 savestate.py list         -- list available saves

The generated .mcfunction is placed in:
  datapacks/Computer/data/computer/function/save_state/<name>.mcfunction

Load it in Minecraft with: /function computer:save_state/<name>

WARNING: Minecraft must be stopped when running this script.
"""

import gzip
import math
import os
import struct
import sys

SCRIPT_DIR = os.path.dirname(os.path.abspath(__file__))
WORLD_DIR  = os.path.join(SCRIPT_DIR, "..", "..")
SCOREBOARD = os.path.join(WORLD_DIR, "data", "minecraft", "scoreboard.dat")
STORAGE    = os.path.join(WORLD_DIR, "data", "computer", "command_storage.dat")
FUNC_DIR   = os.path.join(WORLD_DIR, "datapacks", "Computer", "data", "computer", "function", "save_state")

# --- NBT parser (no external deps) ---

TAG_END=0; TAG_BYTE=1; TAG_SHORT=2; TAG_INT=3; TAG_LONG=4
TAG_FLOAT=5; TAG_DOUBLE=6; TAG_BYTE_ARRAY=7; TAG_STRING=8
TAG_LIST=9; TAG_COMPOUND=10; TAG_INT_ARRAY=11; TAG_LONG_ARRAY=12

def _read_string(f):
    length = struct.unpack('>H', f.read(2))[0]
    return f.read(length).decode('utf-8')

def _read_payload(f, tag_type):
    if tag_type == TAG_BYTE:       return struct.unpack('>b', f.read(1))[0]
    if tag_type == TAG_SHORT:      return struct.unpack('>h', f.read(2))[0]
    if tag_type == TAG_INT:        return struct.unpack('>i', f.read(4))[0]
    if tag_type == TAG_LONG:       return struct.unpack('>q', f.read(8))[0]
    if tag_type == TAG_FLOAT:      return struct.unpack('>f', f.read(4))[0]
    if tag_type == TAG_DOUBLE:     return struct.unpack('>d', f.read(8))[0]
    if tag_type == TAG_STRING:     return _read_string(f)
    if tag_type == TAG_BYTE_ARRAY:
        n = struct.unpack('>i', f.read(4))[0]
        return f.read(n)
    if tag_type == TAG_INT_ARRAY:
        n = struct.unpack('>i', f.read(4))[0]
        return [struct.unpack('>i', f.read(4))[0] for _ in range(n)]
    if tag_type == TAG_LONG_ARRAY:
        n = struct.unpack('>i', f.read(4))[0]
        return [struct.unpack('>q', f.read(8))[0] for _ in range(n)]
    if tag_type == TAG_LIST:
        elem_type = struct.unpack('>b', f.read(1))[0]
        n = struct.unpack('>i', f.read(4))[0]
        return [_read_payload(f, elem_type) for _ in range(n)]
    if tag_type == TAG_COMPOUND:
        d = {}
        while True:
            t = struct.unpack('>b', f.read(1))[0]
            if t == TAG_END:
                break
            name = _read_string(f)
            d[name] = _read_payload(f, t)
        return d
    raise ValueError(f'Unknown tag type: {tag_type}')

def _read_nbt(path):
    with gzip.open(path, 'rb') as f:
        root_type = struct.unpack('>b', f.read(1))[0]
        _read_string(f)  # root name (unused)
        return _read_payload(f, root_type)

def _read_scoreboard(path):
    nbt = _read_nbt(path)
    result = {}
    for obj in nbt.get('data', {}).get('Objectives', []):
        result[obj['Name']] = {}
    for entry in nbt.get('data', {}).get('PlayerScores', []):
        obj = entry.get('Objective')
        player = entry.get('Name')
        score = entry.get('Score')
        if obj is None or player is None or score is None:
            continue
        result.setdefault(obj, {})[player] = score
    return result

def _fmt_float(v):
    if math.isnan(v) or math.isinf(v):
        return None
    s = repr(v)
    if '.' not in s and 'e' not in s:
        s = s + '.0'
    return s + 'f'

# --- Commands ---

def save(name):
    out_path = os.path.join(FUNC_DIR, f"{name}.mcfunction")
    if os.path.exists(out_path):
        print(f"Error: savestate '{name}' already exists.")
        sys.exit(1)

    print(f"Reading storage...")
    contents = _read_nbt(STORAGE)['data']['contents']

    print(f"Reading scoreboard...")
    scores = _read_scoreboard(SCOREBOARD)

    os.makedirs(FUNC_DIR, exist_ok=True)
    print(f"Generating {out_path}...")
    lines = []

    for obj, players in scores.items():
        for player, score in players.items():
            lines.append(f"scoreboard players set {player} {obj} {score}")

    cpu = contents.get('cpu', {})
    for reg, val in cpu.items():
        if isinstance(val, float):
            fval = _fmt_float(val)
            if fval:
                lines.append(f"data modify storage computer:cpu {reg} set value {fval}")
        elif isinstance(val, int):
            lines.append(f"data modify storage computer:cpu {reg} set value {val}")

    for key in (k for k in contents if k.startswith('ram_')):
        addr = key[4:]
        cell = contents[key]
        value = cell.get('value')
        float_value = cell.get('float_value')
        if value is not None:
            lines.append(f"data modify storage computer:ram_{addr} value set value {value}")
        if float_value is not None:
            fval = _fmt_float(float_value)
            if fval:
                lines.append(f"data modify storage computer:ram_{addr} float_value set value {fval}")

    with open(out_path, 'w') as f:
        f.write('\n'.join(lines) + '\n')

    print(f"Done: {len(lines)} commands → {out_path}")
    print(f"  scoreboard: {sum(len(v) for v in scores.values())} entries")
    print(f"  CPU: {len(cpu)} registers")
    print(f"  RAM: {sum(1 for k in contents if k.startswith('ram_'))} cells")


def list_saves():
    if not os.path.exists(FUNC_DIR):
        print("No savestates found.")
        return
    saves = sorted(f[:-len('.mcfunction')] for f in os.listdir(FUNC_DIR) if f.endswith('.mcfunction'))
    if not saves:
        print("No savestates found.")
    for s in saves:
        print(s)


if __name__ == "__main__":
    if len(sys.argv) < 2:
        print(__doc__)
        sys.exit(1)

    cmd = sys.argv[1]
    if cmd == "save":
        if len(sys.argv) < 3:
            print("Usage: savestate.py save <name>")
            sys.exit(1)
        save(sys.argv[2])
    elif cmd == "list":
        list_saves()
    else:
        print(f"Unknown command: {cmd}")
        print(__doc__)
        sys.exit(1)

#!/usr/bin/env python3
"""Generate the number providers of the bitwise operations (and, or, xor) in context_int_provider/alu/.

Bit i of x (0 <= i <= 30) is floor_mod(floor_div(x, 2^i), 2), and the sign bit is -floor_div(floor_div(x, 2^30), 2):
floor division gives the two's complement bits of negative values too.
    and = sum of 2^i * a_i * b_i, the sign bit weighing -2^31
    or  = (a - and) + b: a - (a & b) = a & ~b shares no bit with b, so nothing overflows
    xor = sum of 2^i * ((a_i + b_i) mod 2)

bitwise_<op>.json read computer:alu a / b (alu/int/bitwise_op), <op>_regs.json read computer:cpu rs1_val / rs2_val
(instruction/<op> and pre-decoded code).

Usage: python3 scripts/generate_bitwise_providers.py
"""

import json
import os

OUT = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "Computer", "data", "computer",
                   "context_int_provider", "alu")
MIN = -(1 << 31)


def storage(name, path):
    return {"type": "minecraft:storage", "storage": name, "path": path}


def bit(x, i):
    shifted = {"type": "minecraft:floor_div", "left": x, "right": 1 << i} if i else x
    return {"type": "minecraft:floor_mod", "left": shifted, "right": 2}


def minus_sign(x):
    """-1 if x < 0, else 0."""
    return {"type": "minecraft:floor_div", "left": {"type": "minecraft:floor_div", "left": x, "right": 1 << 30}, "right": 2}


def p_and(a, b):
    terms = [{"type": "minecraft:mul", "inputs": [bit(a, i), bit(b, i)] + ([1 << i] if i else [])} for i in range(31)]
    terms.append({"type": "minecraft:mul", "inputs": [minus_sign(a), minus_sign(b), MIN]})
    return {"type": "minecraft:add", "inputs": terms}


def p_or(a, b):
    return {"type": "minecraft:add", "inputs": [{"type": "minecraft:sub", "left": a, "right": p_and(a, b)}, b]}


def p_xor(a, b):
    terms = [{"type": "minecraft:mul", "inputs": [
        {"type": "minecraft:floor_mod", "left": {"type": "minecraft:add", "inputs": [bit(a, i), bit(b, i)]}, "right": 2},
        1 << i]} for i in range(31)]
    terms.append({"type": "minecraft:mul", "inputs": [
        {"type": "minecraft:floor_mod", "left": {"type": "minecraft:add", "inputs": [minus_sign(a), minus_sign(b)]},
         "right": 2}, MIN]})
    return {"type": "minecraft:add", "inputs": terms}


def main():
    operands = {"bitwise_{}": (storage("computer:alu", "a"), storage("computer:alu", "b")),
                "{}_regs": (storage("computer:cpu", "rs1_val"), storage("computer:cpu", "rs2_val"))}
    for pattern, (a, b) in operands.items():
        for op, build in (("and", p_and), ("or", p_or), ("xor", p_xor)):
            path = os.path.join(OUT, pattern.format(op) + ".json")
            with open(path, "w", encoding="utf-8") as f:
                json.dump(build(a, b), f, separators=(",", ":"))
                f.write("\n")
            print(f"{os.path.relpath(path)}: {os.path.getsize(path)} bytes")


if __name__ == "__main__":
    main()

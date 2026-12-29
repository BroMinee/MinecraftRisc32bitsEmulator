#!/usr/bin/env python3

### Massively vibe-coded file because I don't care about that part, I just want it to work 

"""Minecraft websocket bridge for running commands and tests.

Usage:
    python3 mc.py "command1" "command2" ...
    python3 mc.py testsuite              # run e2e testsuite
    python3 mc.py ut                     # run unit testsuite
    python3 mc.py test fmin.s            # run single e2e test
    python3 mc.py generate               # regenerate e2e tests
    python3 mc.py generate ut            # regenerate unit tests
    python3 mc.py generate testsuite     # regenerate e2e + run
    python3 mc.py generate ut testsuite  # regenerate ut + run
"""

import asyncio
import json
import sys
import time
import subprocess
import os
import websockets


WS_URL = "ws://localhost:25599/cli"

def extract_chat(msg_str):
    """Extract the chat text after '[CHAT] ' from a log message."""
    idx = msg_str.find("[CHAT] ")
    if idx == -1:
        return None
    return msg_str[idx + 7:].strip()


async def run_commands(commands):
    async with websockets.connect(WS_URL) as ws:
        # Always reload first
        await ws.send(json.dumps({"type": "command", "command": "/reload"}))

        found_hello = False
        while not found_hello:
            msg = await asyncio.wait_for(ws.recv(), timeout=10)
            if "Hello World" in str(json.loads(msg)):
                found_hello = True
                print("Reload complete")

        # Send all commands
        for cmd in commands:
            if not cmd.startswith("/"):
                cmd = "/" + cmd
            await ws.send(json.dumps({"type": "command", "command": cmd}))
            await asyncio.sleep(0.3)

        # Collect output
        last_msg_time = time.time()
        total = 0
        fail_count = 0
        current_failures = []  # register-level failures for current test
        failed_tests = []
        summary_seen = False
        while time.time() - last_msg_time < 7:
            try:
                msg = await asyncio.wait_for(ws.recv(), timeout=7)
                last_msg_time = time.time()
                data = json.loads(msg)
                raw = data.get("message", "") if isinstance(data, dict) else str(data)
                chat = extract_chat(raw)
                if not chat:
                    if "Error" in raw and "ChatComponent" in raw:
                        print(raw[:500])
                    continue

                if "SKIP" not in chat:
                    print(chat)

                if chat.startswith("[TEST] - "):
                    content = chat[9:]  # after "[TEST] - "
                    if content.startswith("Number of fail"):
                        # "Number of fails (X out of Y tests)"
                        summary_seen = True
                        import re
                        m = re.search(r'\((\d+) out of (\d+) tests\)', content)
                        if m:
                            fail_count = int(m.group(1))
                            total = int(m.group(2))
                    elif content.startswith("Test "):
                        # "Test <name> passed" or "Test <name> failed"
                        parts = content.split()
                        test_name = parts[1] if len(parts) >= 3 else "?"
                        if "failed" in content:
                            failed_tests.append((test_name, current_failures))
                            current_failures = []
                        elif "passed" in content:
                            if current_failures:
                                current_failures = []
                    else:
                        # Register-level detail: "pc: expected 24 got 0"
                        current_failures.append(content)
                elif chat.startswith(" - "):
                    # Failed test name from show_failed_tests
                    failed_tests.append(chat[3:].strip())
            except asyncio.TimeoutError:
                break

        # Print results
        if failed_tests:
            print()
            for item in failed_tests:
                if isinstance(item, tuple):
                    test_name, failures = item
                    print(f"\033[31m✗ {test_name}\033[0m")
                    for f in failures:
                        print(f"  {f}")
                else:
                    print(f"\033[31m✗ {item}\033[0m")

        if summary_seen:
            pass_count = total - fail_count
            print()
            if fail_count:
                print(f"\033[31mPassed: {pass_count}, Failed: {fail_count}, Total: {total}\033[0m")
            else:
                print(f"\033[32mPassed: {pass_count}, Failed: {fail_count}, Total: {total}\033[0m")


def generate_e2e():
    """Run generate_test_suite.py"""
    script = os.path.join(os.path.dirname(__file__), "generate_test_suite.py")
    subprocess.run([sys.executable, script], cwd=os.path.dirname(__file__))


def generate_ut():
    """Run generate_ut.py"""
    script = os.path.join(os.path.dirname(__file__), "generate_ut.py")
    subprocess.run([sys.executable, script], cwd=os.path.dirname(__file__))


def main():
    args = sys.argv[1:]
    if not args:
        print(__doc__)
        return

    if args[0] == "generate":
        args = args[1:]
        if not args:
            generate_e2e()
            return
        if args[0] == "ut":
            generate_ut()
            args = args[1:]
            if not args:
                return
        else:
            generate_e2e()

    if args[0] == "testsuite":
        commands = ["function computer:tests/e2e/testsuite"]
    elif args[0] == "ut":
        commands = ["function computer:tests/ut/testsuite"]
    elif args[0] == "test":
        name = args[1]
        commands = [
            f"function computer:tests/e2e/{name}",
        ]
    else:
        commands = args

    asyncio.run(run_commands(commands))


if __name__ == "__main__":
    main()

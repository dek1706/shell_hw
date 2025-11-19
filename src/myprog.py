#!/usr/bin/env python3

import sys

print("=== Python Program START ===")

print("입력된 인자 개수:", len(sys.argv) - 1)
print("입력된 인자 목록:")

for i, arg in enumerate(sys.argv[1:], start=1):
    print(f"  인자{i}: {arg}")

print("=== Python Program END ===")

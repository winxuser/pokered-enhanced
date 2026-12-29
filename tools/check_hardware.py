#!/usr/bin/env python3
"""Read-only cartridge checks for Kanto Refined's DMG/SGB MBC3 builds."""

import argparse
import re
import sys
from pathlib import Path


def check_rom(data):
    errors = []
    if len(data) < 0x150:
        return ["ROM is too short to contain a cartridge header"]

    def expect(offset, expected, description):
        if data[offset] != expected:
            errors.append(
                f"{description}: expected ${expected:02X}, got ${data[offset]:02X}"
            )

    expect(0x143, 0x00, "DMG cartridge flag")
    expect(0x146, 0x03, "SGB support flag")
    expect(0x147, 0x13, "MBC3 + RAM + battery cartridge type")
    expect(0x149, 0x03, "32 KiB external RAM size")
    expect(0x14B, 0x33, "new licensee code selector")

    size_code = data[0x148]
    if size_code > 6:
        errors.append(f"ROM size code ${size_code:02X} exceeds standard MBC3 capacity")
    else:
        expected_size = 32768 << size_code
        if len(data) != expected_size:
            errors.append(f"ROM length: expected {expected_size} bytes, got {len(data)}")

    header_checksum = (-sum(data[0x134:0x14D]) - 25) & 0xFF
    if data[0x14D] != header_checksum:
        errors.append("header checksum mismatch")

    global_checksum = (sum(data[:0x14E]) + sum(data[0x150:])) & 0xFFFF
    if int.from_bytes(data[0x14E:0x150], "big") != global_checksum:
        errors.append("global checksum mismatch")

    return errors


def rom0_usage(path):
    map_path = path.with_suffix(".map")
    try:
        text = map_path.read_text(encoding="utf-8", errors="replace")
    except OSError:
        return None
    match = re.search(r"^\s*ROM0:\s*(\d+) bytes? used\s*/\s*(\d+) free", text, re.M)
    if match:
        return tuple(map(int, match.groups()))
    return None


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("roms", nargs="+", type=Path)
    args = parser.parse_args()
    failed = False
    for path in args.roms:
        try:
            data = path.read_bytes()
        except OSError as error:
            print(f"FAIL {path}: {error}", file=sys.stderr)
            failed = True
            continue
        errors = check_rom(data)
        if errors:
            failed = True
            for error in errors:
                print(f"FAIL {path}: {error}", file=sys.stderr)
            continue
        print(f"PASS {path}: {len(data) // 1024} KiB, {len(data) // 16384} ROM banks, DMG/SGB, MBC3 + 32 KiB RAM + battery")
        usage = rom0_usage(path)
        if usage:
            print(f"  ROM0: {usage[0]} bytes used, {usage[1]} bytes free")
        else:
            print("  ROM0 usage unavailable (no recognised linker map summary)")
    if not failed:
        print("Header checks passed. Boot and timing still require emulator/hardware testing.")
    return int(failed)


if __name__ == "__main__":
    sys.exit(main())

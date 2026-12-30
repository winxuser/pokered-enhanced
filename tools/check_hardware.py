#!/usr/bin/env python3
"""Read-only cartridge checks for Kanto Refined's DMG/SGB MBC3 builds."""

import argparse
import re
import sys
from pathlib import Path


def check_rom(data, require_full_mbc3=False):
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
    if require_full_mbc3:
        expect(0x148, 0x06, "2 MiB MBC3 ROM size")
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


def read_symbols(path):
    symbols = {}
    for line in path.read_text(encoding="utf-8").splitlines():
        match = re.match(r"^([0-9a-fA-F]+):([0-9a-fA-F]{4})\s+(\S+)", line)
        if match:
            bank, address, name = match.groups()
            symbols[name] = (int(bank, 16), int(address, 16))
    return symbols


def symbol_span(symbols, start_name, end_name, rom_size):
    start_bank, start_address = symbols[start_name]
    end_bank, end_address = symbols[end_name]
    if not (1 <= start_bank <= 0x7F and start_bank == end_bank
            and 0x4000 <= start_address < end_address <= 0x8000):
        raise ValueError(f"{start_name}: span is not within one MBC3 ROMX bank")
    start = start_bank * 0x4000 + start_address - 0x4000
    end = end_bank * 0x4000 + end_address - 0x4000
    if end > rom_size:
        raise ValueError(f"{start_name}: span extends beyond ROM")
    return start, end


def check_sgb_layout(data, symbols):
    """Validate the actual linked PAL_TRN payload and byte-sized map IDs."""
    try:
        library_start, library_end = symbol_span(
            symbols, "SGBPaletteLibrary", "SGBPaletteLibraryEnd", len(data))
        location_start, location_end = symbol_span(
            symbols, "SGBMapLocationPalettes", "SGBMapLocationPalettesEnd", len(data))
        map_start, map_end = symbol_span(
            symbols, "MapSGBPaletteOverrides", "MapSGBPaletteOverridesEnd", len(data))
    except (KeyError, ValueError) as error:
        return [f"SGB linker layout: {error}"]

    errors = []
    if library_end - library_start != 512 * 8:
        errors.append("PAL_TRN library is not exactly 4096 bytes")
    if not library_start <= location_start < location_end <= library_end:
        errors.append("location palettes are outside the PAL_TRN library")
        return errors

    offset_start = location_start - library_start
    offset_end = location_end - library_start
    if offset_start % 8 or offset_end % 8:
        errors.append("location palettes are not aligned to 8-byte palette entries")
        return errors
    first, limit = offset_start // 8, offset_end // 8
    if first != 0xD1 or limit > 0xFF:
        errors.append("location palette IDs overlap normal/shiny palettes or the $FF sentinel")

    # A map ID and its palette cache both occupy a single byte.
    if not 1 <= map_end - map_start <= 255:
        errors.append("map palette lookup is not byte-indexable")
    for index, value in enumerate(data[map_start:map_end]):
        if not (value < 0x3A or first <= value < limit or value == 0xFF):
            errors.append(f"map ${index:02X}: invalid location palette ${value:02X}")

    # Every location uses the same zero colour and outline. BGR555 bit 15
    # must be clear in all four words, including the two location midtones.
    background = 31 | (30 << 5) | (28 << 10)
    outline = 3 | (4 << 5) | (5 << 10)
    for index in range(first, limit):
        start = library_start + index * 8
        colours = [int.from_bytes(data[start + i:start + i + 2], "little")
                   for i in range(0, 8, 2)]
        if colours[0] != background or colours[3] != outline:
            errors.append(f"location palette ${index:02X}: shared colours differ")
        if any(colour & 0x8000 for colour in colours):
            errors.append(f"location palette ${index:02X}: invalid BGR555 colour")
    return errors


def check_box_layout(data, symbols):
    """Check all sixteen mapped box records and their linked pointer table."""
    try:
        length = symbols["wBoxDataEnd"][1] - symbols["wBoxDataStart"][1]
        table_bank, table_address = symbols["BoxSRAMPointerTable"]
        table = table_bank * 0x4000 + table_address - 0x4000
        records = []
        for index in range(1, 17):
            bank, address = symbols[f"sBox{index}"]
            if index <= 12:
                checksum_bank, checksum = symbols[
                    f"sBank{bank}IndividualBoxChecksums"]
                checksum += (index - 1) % 6
            else:
                checksum_bank, checksum = symbols[f"sBox{index}Checksum"]
            records.append((bank, address, checksum))
            if checksum_bank != bank:
                raise ValueError(f"box {index}: checksum is in the wrong SRAM bank")
    except (KeyError, ValueError) as error:
        return [f"box linker layout: {error}"]

    errors = []
    if length != 0x462:
        errors.append("box record size changed from the legacy save format")
    if not (1 <= table_bank <= 0x7f and 0x4000 <= table_address
            and table_address + 16 * 5 <= 0x8000 and table + 16 * 5 <= len(data)):
        return errors + ["box pointer table is outside a single ROMX bank"]
    intervals = []
    for index, (bank, address, checksum) in enumerate(records, 1):
        if not (1 <= bank <= 3 and 0xa000 <= address
                and address + length <= 0xc000 and 0xa000 <= checksum < 0xc000):
            errors.append(f"box {index}: record or checksum outside cartridge RAM")
        if index <= 12 and (bank, address) != (
                2 + (index - 1) // 6, 0xa000 + ((index - 1) % 6) * length):
            errors.append(f"box {index}: legacy SRAM address changed")
        offset = table + (index - 1) * 5
        expected = bytes([bank]) + address.to_bytes(2, "little") + checksum.to_bytes(2, "little")
        if data[offset:offset + 5] != expected:
            errors.append(f"box {index}: ROM pointer table differs from linked SRAM symbols")
        intervals.extend(((bank, address, address + length, f"box {index}"),
                          (bank, checksum, checksum + 1, f"box {index} checksum")))

    # Protect the original main save and the two legacy aggregate checksums.
    try:
        bank, address = symbols["sGameData"]
        intervals.append((bank, address, symbols["sMainDataCheckSum"][1] + 1, "main save"))
        for bank in (2, 3):
            _, address = symbols[f"sBank{bank}AllBoxesChecksum"]
            intervals.append((bank, address, address + 1, "legacy box checksum"))
    except KeyError as error:
        return errors + [f"box linker layout: missing {error}"]
    intervals.sort()
    for left, right in zip(intervals, intervals[1:]):
        if left[0] == right[0] and left[2] > right[1]:
            errors.append(f"SRAM overlap: {left[3]} and {right[3]}")
    return errors


def check_bag_layout(data, symbols):
    """Check independent pocket capacities and the persistent SRAM allocation."""
    try:
        bank, address = symbols["PocketCapacities"]
        offset = bank * 0x4000 + address - 0x4000
        caps = data[offset:offset + 5]
        if caps != bytes((40, 40, 20, 55, 40)):
            return ["unexpected pocket capacities"]
        size = 2 + 2 * sum(caps)
        working = symbols["sBagWorking"][1]
        saved = working + size
        expected = {
            "sBagWorking": working,
            "sBagCount": working,
            "sBagItems": working + 1,
            "sBagSaved": saved,
            "sBagSavedChecksum": saved + size,
            "sBagSaveFormat": saved + size + 1,
        }
        if any(symbols[name] != (0, addr) for name, addr in expected.items()):
            return ["expanded bag working and saved records are not contiguous in SRAM bank 0"]
        hof_bank, hof_base = symbols["sHallOfFame"]
        if hof_bank != 0 or working < hof_base + 50 * 6 * 16 or saved + size + 2 > 0xc000:
            return ["expanded bag overlaps Hall of Fame or exceeds SRAM bank 0"]
        if symbols["wPocketBagAction"][1] - symbols["wPocketBagItems"][1] != 2 * max(caps) + 1:
            return ["pocket scratch list cannot fit the largest pocket"]
    except KeyError as error:
        return [f"bag linker layout: missing {error}"]
    return []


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
    parser.add_argument("--require-sgb-layout", action="store_true",
                        help="require linker symbols and validate the SGB palette layout")
    parser.add_argument("--require-full-mbc3", action="store_true",
                        help="require a full 2 MiB MBC3 image (128 ROM banks)")
    parser.add_argument("--require-box-layout", action="store_true",
                        help="validate all sixteen PC box records and pointers")
    parser.add_argument("--require-bag-layout", action="store_true",
                        help="validate expanded bag capacity and SRAM layout")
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
        errors = check_rom(data, args.require_full_mbc3)
        layout_checked = False
        sym_path = path.with_suffix(".sym")
        if not errors and (sym_path.exists() or args.require_sgb_layout or args.require_box_layout or args.require_bag_layout):
            try:
                symbols = read_symbols(sym_path)
                errors.extend(check_sgb_layout(data, symbols))
                layout_checked = True
                if args.require_box_layout:
                    errors.extend(check_box_layout(data, symbols))
                if args.require_bag_layout:
                    errors.extend(check_bag_layout(data, symbols))
            except (OSError, UnicodeError) as error:
                errors.append(f"SGB linker symbols: {error}")
        if errors:
            failed = True
            for error in errors:
                print(f"FAIL {path}: {error}", file=sys.stderr)
            continue
        print(f"PASS {path}: {len(data) // 1024} KiB, {len(data) // 16384} ROM banks, DMG/SGB, MBC3 + 32 KiB RAM + battery")
        if layout_checked:
            print("  SGB: 4096-byte palette payload and byte-sized location IDs verified")
        else:
            print("  SGB layout not checked (no linker symbols)")
        if args.require_box_layout:
            print("  PC: all 16 records, checksums and SRAM pointers verified")
        if args.require_bag_layout:
            print("  Bag: 195 independent pocket slots, working and saved SRAM records verified")
        usage = rom0_usage(path)
        if usage:
            print(f"  ROM0: {usage[0]} bytes used, {usage[1]} bytes free")
        else:
            print("  ROM0 usage unavailable (no recognised linker map summary)")
    if not failed:
        print("Cartridge checks passed. Boot, graphics and timing still require emulator/hardware testing.")
    return int(failed)


if __name__ == "__main__":
    sys.exit(main())

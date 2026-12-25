#!/usr/bin/env python3
"""Reproducible exact-integer bolt/fastener count model for Ölandsbron (Bro 8-200-1).

Computes the exact unrounded integers matching proof/OlandsbronBolts.lean bit-for-bit
under Vägverket's 583:2S-bx UNP 120 top-rail standard (5 bolts/post), plus reports the
unconditional photo-only sensitivity interval (4-6 bolts/post).

Primary sources:
- Vägverket Bro H200 (2004) / OTBbu 8-200-1 (2009) via LiU thesis diva2:373297
- RISE Rapport P119184 (2025/2026) via diva2:2051441 (pp. 58-59)
- KTH TRITA-BKN Rapport 127 (Carlsson & Karoumi, 2008) via diva2:431869 (App. G, p. 92)
- Vägverket 2009:126 via diva2:1363814 (Figur 1, pp. 6 & 9)
- FMK Manual-FMK-WB-12-FP-P-18-2015.pdf (Vägverket 583:2S-bx / 583:2S-bä)
- Layher/NCC 2025 Span 49 underside photos & 21-22 MP Wikimedia Commons photos (2015-2021)
"""

from __future__ import annotations

import sys
from dataclasses import dataclass

# Verified bridge geometry (Bro 8-200-1)
BRIDGE_LENGTH_M = 6072.0
RAILING_LENGTH_M = 2.0 * BRIDGE_LENGTH_M  # 12 144 m (two outer edges, no median)
LOW_BRIDGE_SPAN_M = 35.121                # Exact span length (KTH TRITA-BKN 127, App. G p. 92)
RAILING_BAYS_PER_SPAN = 20                # Measured on high (2013) & low (2026) bridge
POST_SPACING_M = LOW_BRIDGE_SPAN_M / RAILING_BAYS_PER_SPAN  # 1.75605 m
BOLTS_PER_POST_STD5 = 5                   # 4 visible (22 MP) + 1 M6S 20x110 inside UNP 120 (583:2S-bx)
SPLICE_BOLTS_EXACT = 14                   # 6 W-beam + 4 middle + 4 top (22 MP ob_05.jpg)
EXPANSION_JOINTS = 19                     # Replaced 2003-2005 with Maurer D180-D360


@dataclass(frozen=True)
class LineItem:
    code: str
    name: str
    low: int
    base: int
    high: int
    note: str = ""


def tray_bolts(length_m: float) -> int:
    """4-bolt transverse brackets every 2 posts (3.5121 m) + 4 splice bolts per 6 m section."""
    return round((length_m / (2.0 * POST_SPACING_M)) * 4.0 + (length_m / 6.0) * 4.0)


def build_model() -> list[LineItem]:
    posts_low, posts_base, posts_high = 6850, round(RAILING_LENGTH_M / POST_SPACING_M), 6980
    assert posts_base == 6916  # 12 144 / 1.75605 = 6 915.5 -> 6 916

    # A1. Railing post fasteners: 4 directly visible + 1 M6S 20x110 inside UNP 120 (583:2S-bx)
    a1 = LineItem(
        "A1",
        "Railing — post fasteners (5/post std)",
        posts_low * BOLTS_PER_POST_STD5,
        posts_base * BOLTS_PER_POST_STD5,
        posts_high * BOLTS_PER_POST_STD5,
        "~6 916 posts (1.756 m c/c) x 5 (photo-only 4-6: 27 400-41 880)",
    )

    # A2. Railing splices: 14 bolts exact per splice (22 MP ob_05); 18 continuous segments/side
    a2 = LineItem(
        "A2",
        "Railing — splices (14/splice exact)",
        1189 * SPLICE_BOLTS_EXACT,
        1225 * SPLICE_BOLTS_EXACT,
        1260 * SPLICE_BOLTS_EXACT,
        "1 189-1 260 splices x 14 exact (6+4+4)",
    )

    # A3. Footplates: cast-in confirmed (diva2:373297 Fig. 3); high allows 2 500 m (1 424 posts) 2003-05
    footplate_posts_hi = round(2500.0 / POST_SPACING_M)
    assert footplate_posts_hi == 1424
    a3 = LineItem(
        "A3",
        "Railing — footplates",
        0,
        0,
        footplate_posts_hi * 4,
        "Cast-in; high allows 2 500 m (1 424 posts x 4) 2003-05 edge beams",
    )

    # B. Lighting: 344-350 (base 348) one-piece L-bent poles (35 m c/c, 4-bolt flange + spigot/hatch)
    b = LineItem(
        "B",
        "Lighting (344-350 one-piece poles)",
        344 * 7,
        348 * 8,
        350 * 10,
        "4 flange bolts + 3-6 spigot clamp & hatch screws (no arm bracket)",
    )

    # C. Bearings: 310 (Vägverket 2004) to 340 (RISE 2025/26) x 8-12 anchor bolts
    c = LineItem(
        "C",
        "Bearings (310-340 units)",
        310 * 8,
        310 * 10,
        340 * 12,
        "258 movable bearings replaced 1-for-1 in 2003-2019",
    )

    # D. Expansion joints: 19 Maurer D180-D360 (13 m wide; excludes railing splices in A2)
    d = LineItem(
        "D",
        "Expansion joints (19 Maurer)",
        EXPANSION_JOINTS * 40,
        EXPANSION_JOINTS * 60,
        EXPANSION_JOINTS * 90,
        "All 19 replaced 2003-2005",
    )

    # E1. Stainless drainage downspouts: 330-360 (base 342) assemblies x 6-9 (base 8) bolts
    #     Includes 14 high-bridge Y-downspouts (7 piers x 2 sides) added in 2016-2019
    e1 = LineItem(
        "E1",
        "Drainage (330-360 downspouts, 8/unit)",
        330 * 6,
        342 * 8,
        360 * 9,
        "22 MP clamp count (2+2+4=8) + 2016-19 high-bridge Y-pipes",
    )

    # E2a. Under-deck cable trays: 9 600 m (CP only) to 12 144 m (full continuous both sides),
    #      base 12 000 m (full bridge minus joint loops); May 2015 vs Feb 2020 proves high-bridge tray
    e2a = LineItem(
        "E2a",
        "Under-deck cable trays (9.6-12.1 km)",
        tray_bolts(9600.0),
        tray_bolts(12000.0),
        tray_bolts(RAILING_LENGTH_M),
        "4-bolt brackets every 3.5121 m (2 posts) + 6 m splices",
    )

    # E2b. Cathode threaded rods (Ahlsell HGS A4 + M6M A4 nuts): strictly on 9 600 m CP edge beams
    e2b = LineItem(
        "E2b",
        "Cathode threaded rods (HGS A4, 9.6 km)",
        2540,  # floor(9400 / 3.7)
        round(9600.0 / 3.5),
        round(9600.0 / 3.0),
        "Welded to rebar on 7.8+1.8 km CP edge beams; visible in 22 MP ob_05",
    )

    # E3. Exact 6 VMS + 4 fixed 90 signs (diva2:1363814 Fig. 1), 6 CP rectifier cabinets (diva2:373297),
    #     weather mast (ob_2674), cameras/radar, and 910 m box-girder interior (klm_boxgirder_2)
    e3 = LineItem(
        "E3",
        "Signs (6 VMS), cabinets & box interior",
        900,
        1400,
        1900,
        "6 VMS + 4 fixed signs + 6 rectifiers + sensors + 910 m box interior",
    )

    return [a1, a2, a3, b, c, d, e1, e2a, e2b, e3]


def build_model_1995() -> list[LineItem]:
    """Historical model for 24 January 1995 (NileCity 105,6, Ep. 2 broadcast night).

    Before Jan 1995, the only major renovation since 1972 was casting concrete shells
    around 112 low-bridge piers (1990-1994; zero permanent bolts). All 12 144 m of railing
    posts sat in original 1972 cast-in pockets (A3 = 0), original electrical conduits ran
    inside the concrete edge beams (E2a = 0, E2b = 0, < M8 CP clips = 0), and the 7
    high-bridge piers had no exterior Y-downspouts (-14 assemblies vs. 2026).
    """
    posts_low, posts_base, posts_high = 6850, round(RAILING_LENGTH_M / POST_SPACING_M), 6980
    assert posts_base == 6916

    a1 = LineItem(
        "A1",
        "Railing — post fasteners (5/post std)",
        posts_low * BOLTS_PER_POST_STD5,
        posts_base * BOLTS_PER_POST_STD5,
        posts_high * BOLTS_PER_POST_STD5,
        "~6 916 posts (1.756 m c/c) x 5 (unchanged 1972-2026)",
    )
    a2 = LineItem(
        "A2",
        "Railing — splices (14/splice exact)",
        1189 * SPLICE_BOLTS_EXACT,
        1225 * SPLICE_BOLTS_EXACT,
        1260 * SPLICE_BOLTS_EXACT,
        "1 189-1 260 splices x 14 exact (6+4+4)",
    )
    a3 = LineItem(
        "A3",
        "Railing — footplates",
        0,
        0,
        0,
        "100% original 1972 cast-in pockets (pre-2003-05 replacement)",
    )
    b = LineItem(
        "B",
        "Lighting (344-350 one-piece poles)",
        344 * 7,
        348 * 8,
        350 * 10,
        "Original 1972 4-bolt flanges + spigot clamp & hatch (no arm bracket)",
    )
    c = LineItem(
        "C",
        "Bearings (310-340 units)",
        310 * 8,
        310 * 10,
        340 * 12,
        "Same Vägverket (310) vs RISE (340) definition range as 2026",
    )
    d = LineItem(
        "D",
        "Expansion joints (19 original 1972)",
        EXPANSION_JOINTS * 40,
        EXPANSION_JOINTS * 60,
        EXPANSION_JOINTS * 90,
        "Conservative 40-90 pending 1972 joint drawing (replaced 2003-05)",
    )
    e1 = LineItem(
        "E1",
        "Drainage (316-346 low-bridge units)",
        316 * 6,
        328 * 8,
        346 * 9,
        "Excludes 14 high-bridge Y-downspouts added in 2016-2019",
    )
    e2a = LineItem(
        "E2a",
        "Under-deck cable trays (CP)",
        0,
        0,
        0,
        "None in 1995 (cables cast in concrete; CP added 2009-2019)",
    )
    e2b = LineItem(
        "E2b",
        "Cathode threaded rods (HGS A4)",
        0,
        0,
        0,
        "None in 1995 (added with CP in 2009-2019)",
    )
    e3 = LineItem(
        "E3",
        "Static signs & 910 m box interior",
        600,
        900,
        1300,
        "No post-2003 VMS or 2009 CP rectifier cabinets",
    )

    return [a1, a2, a3, b, c, d, e1, e2a, e2b, e3]


def print_table(title: str, items: list[LineItem], extra_note: str) -> tuple[int, int, int]:
    tot_low = sum(i.low for i in items)
    tot_base = sum(i.base for i in items)
    tot_high = sum(i.high for i in items)

    print(f"\n=== {title} ===")
    print(f"{'Code':<4} {'Subsystem':<40} {'Low':>7} {'Base':>7} {'High':>7} {'Share':>6}")
    print("-" * 76)
    for it in items:
        share = 100.0 * it.base / tot_base
        print(f"{it.code:<4} {it.name:<40} {it.low:>7,d} {it.base:>7,d} {it.high:>7,d} {share:>5.1f}%")
    print("-" * 76)
    print(f"{'TOT':<4} {'Total (>= M8 structural & equipment)':<40} {tot_low:>7,d} {tot_base:>7,d} {tot_high:>7,d} {100.0:>5.1f}%")

    mid = (tot_low + tot_high) / 2.0
    half = (tot_high - tot_low) / 2.0
    print(f"Midpoint: {mid:,.1f} +/- {half:,.1f} (+/- {100.0 * half / mid:.1f}%)")
    print(extra_note)
    return tot_low, tot_base, tot_high


def run_tests() -> None:
    items_2026 = build_model()
    for it in items_2026:
        assert 0 <= it.low <= it.base <= it.high, f"Invalid ordering in {it}"
    tot_low = sum(i.low for i in items_2026)
    tot_base = sum(i.base for i in items_2026)
    tot_high = sum(i.high for i in items_2026)
    # Exact bit-for-bit parity with proof/OlandsbronBolts.lean!
    assert tot_low == 79_298, f"Expected 2026 low 79298, got {tot_low}"
    assert tot_base == 87_300, f"Expected 2026 base 87300, got {tot_base}"
    assert tot_high == 97_793, f"Expected 2026 high 97793, got {tot_high}"
    railing_base = sum(i.base for i in items_2026 if i.code.startswith("A"))
    assert railing_base == 51_730

    items_1995 = build_model_1995()
    for it in items_1995:
        assert 0 <= it.low <= it.base <= it.high, f"Invalid ordering in 1995 {it}"
    low95 = sum(i.low for i in items_1995)
    base95 = sum(i.base for i in items_1995)
    high95 = sum(i.high for i in items_1995)
    # Exact bit-for-bit parity with proof/OlandsbronBolts.lean!
    assert low95 == 59_040, f"Expected 1995 low 59040, got {low95}"
    assert base95 == 62_278, f"Expected 1995 base 62278, got {base95}"
    assert high95 == 66_244, f"Expected 1995 high 66244, got {high95}"
    assert tot_low - high95 == 13_054
    assert tot_base - base95 == 25_022
    assert high95 * 112 < 7_428_954
    assert tot_high * 75 < 7_428_954
    print("All exact model assertions passed (bit-for-bit parity with Lean 4).")


def main() -> None:
    if "--test" in sys.argv:
        run_tests()
        return

    _, base26, _ = print_table(
        "Ölandsbron 2026 (Current — Post-2003-2019 Renovations & CP, 5 bolts/post std)",
        build_model(),
        "Photo-only unconditional (4-6 bolts/post): 72,448 - 104,773 | Optional < M8 CP clips: ~7,000 (5,000 - 11,000)",
    )
    _, base95, _ = print_table(
        "Ölandsbron 24 Jan 1995 (NileCity 105,6 Ep. 2 Broadcast Night, 5 bolts/post std)",
        build_model_1995(),
        "Photo-only unconditional (4-6 bolts/post): 52,190 - 73,224 | Optional < M8 CP clips: 0",
    )
    print(f"\nExact Delta (1995 -> 2026, Base >= M8): +{base26 - base95:,d} fasteners (+~7,000 < M8 CP clips)")


if __name__ == "__main__":
    main()

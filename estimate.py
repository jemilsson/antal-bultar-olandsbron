#!/usr/bin/env python3
"""Reproducible bolt/fastener count model for Ölandsbron (Bro 8-200-1).

All baseline constants come from Vägverket Bro H200 / OTBbu 8-200-1 (via
diva2:373297), RISE 2025/2026 (diva2:2051441), Vägverket standard bridge-railing
drawings 583:2S-bx / 583:2S-bä (FMK Manual-FMK-WB-12-FP-P-18-2015.pdf), Layher
2025 Span 49 underside photos, and direct pixel counts on 22 MP photography.
"""

from __future__ import annotations

import sys
from dataclasses import dataclass

# Verified bridge geometry (Bro 8-200-1)
BRIDGE_LENGTH_M = 6072.0
RAILING_LENGTH_M = 2.0 * BRIDGE_LENGTH_M  # 12 144 m (two outer edges, no median)
LIGHT_POLE_SPACING_M = 35.0               # Vägverket exact (diva2:373297 p. 4)
RAILING_BAYS_PER_POLE = 20                # Measured on high (2013) & low (2026) bridge
POST_SPACING_M = LIGHT_POLE_SPACING_M / RAILING_BAYS_PER_POLE  # 1.75 m exact
BOLTS_PER_POST_EXACT = 5                  # 2 W-beam + 2 middle + 1 M20x110 inside UNP top rail (583:2S-bx)
SPLICE_BOLTS_EXACT = 14                   # 6 W-beam + 4 middle + 4 top (22 MP ob_05 & 583:2S-bä)
EXPANSION_JOINTS = 19                     # Maurer D180-D360 (exact)


@dataclass(frozen=True)
class LineItem:
    code: str
    name: str
    low: int
    base: int
    high: int
    note: str = ""


def round100(value: float) -> int:
    return int(round(value / 100.0) * 100)


def build_model() -> list[LineItem]:
    posts_low, posts_base, posts_high = 6750, round(RAILING_LENGTH_M / POST_SPACING_M), 7000
    assert posts_base == 6939  # 12 144 / 1.75 = 6 939.4 -> ~6 940

    # A1. Railing post fasteners: 2 W-beam + 2 middle + 1 M20x110 inside UNP top rail (583:2S-bx) = 5 exact
    a1 = LineItem(
        "A1",
        "Railing — post fasteners (5/post exact)",
        round100(posts_low * BOLTS_PER_POST_EXACT),
        round100(posts_base * BOLTS_PER_POST_EXACT),
        round100(posts_high * BOLTS_PER_POST_EXACT),
        "~6 940 posts x 5 exact (2 W + 2 mid + 1 M20x110 in UNP)",
    )

    # A2. Railing splices: 14 bolts exact per splice; 5.2-5.8 bays avg (10.8 m main + 7.2 m closure)
    a2 = LineItem(
        "A2",
        "Railing — splices (14/splice exact)",
        round100((posts_low / 5.8) * SPLICE_BOLTS_EXACT),
        round100((posts_base / 5.5) * SPLICE_BOLTS_EXACT),
        round100((posts_high / 5.2) * SPLICE_BOLTS_EXACT),
        "~1 262 splices x 14 exact (6+4+4)",
    )

    # A3. Footplates: cast-in confirmed (diva2:373297 Figur 3); high allows 2.5 km replaced 2003-05
    a3 = LineItem(
        "A3",
        "Railing — footplates",
        0,
        0,
        round100((2500.0 / POST_SPACING_M) * 4),
        "Cast-in; high allows 2.5 km 2003-05 edge beams",
    )

    # B. Lighting: 348 poles (35.0 m c/c, 4-bolt flange confirmed in 1972 archive) + arm/fixture/hatch
    poles = 348
    b = LineItem(
        "B",
        "Lighting (348 poles, 35 m c/c)",
        round100(poles * 8),
        round100(poles * 10),
        round100(poles * 12),
        "4 flange bolts + 4-8 arm/fixture/hatch screws",
    )

    # C. Bearings: 310 exact (260 movable + 50 fixed, Vägverket 2004) to 340 (RISE 2025/26)
    c = LineItem(
        "C",
        "Bearings (310-340 units)",
        round100(310 * 8),
        round100(310 * 10),
        round100(340 * 12),
        "258 movable bearings replaced 2003-2019",
    )

    # D. Expansion joints: 19 Maurer D180-D360 (13 m wide)
    d = LineItem(
        "D",
        "Expansion joints (19 Maurer)",
        round100(EXPANSION_JOINTS * 40),
        round100(EXPANSION_JOINTS * 60),
        round100(EXPANSION_JOINTS * 90),
        "All 19 replaced 2003-2005",
    )

    # E1. Stainless drainage downspouts & clamps at piers
    e1 = LineItem(
        "E1",
        "Drainage (stainless downspouts)",
        2100,
        2800,
        3600,
        "Twin downspouts + clamps at piers across 155 spans",
    )

    # E2a. Under-deck cable trays: 4 bolts/bracket confirmed on Layher 2025 Span 49 close-up
    #      every 3.5 m + 4 bolts per 6 m tray splice, across 7.8 / 9.6 / 12.144 km
    e2a = LineItem(
        "E2a",
        "Under-deck cable trays (7.8-12.1 km)",
        round100((7800 / 3.5) * 4.0 + (7800 / 6.0) * 4),
        round100((9600 / 3.5) * 4.0 + (9600 / 6.0) * 4),
        round100((RAILING_LENGTH_M / 3.5) * 4.0 + (RAILING_LENGTH_M / 6.0) * 4),
        "4-bolt transverse brackets every 3.5 m + 6 m splices",
    )

    # E2b. Cathode threaded rods (Ahlsell HGS A4 + M6M A4 nuts, every ~3.5 m along CP edge beams)
    e2b = LineItem(
        "E2b",
        "Cathode threaded rods (HGS A4)",
        round100(7800 / 3.5),
        round100(9600 / 3.5),
        round100(9600 / 3.0),
        "Welded to rebar; visible in 22 MP ob_05 & Layher Span 49",
    )

    # E3. Signs, VMS, cameras, weather sensors, 6 rectifier cabinets, 910 m box-girder interior
    e3 = LineItem(
        "E3",
        "Signs, sensors, cabinets & box interior",
        800,
        1500,
        2500,
        "Includes 6 CP rectifier cabinets & high-bridge interior",
    )

    return [a1, a2, a3, b, c, d, e1, e2a, e2b, e3]


def run_tests() -> None:
    items = build_model()
    for it in items:
        assert 0 <= it.low <= it.base <= it.high, f"Invalid ordering in {it}"
    tot_low = sum(i.low for i in items)
    tot_base = sum(i.base for i in items)
    tot_high = sum(i.high for i in items)
    assert 73_000 <= tot_low <= 77_000, f"Unexpected low total: {tot_low}"
    assert 82_000 <= tot_base <= 87_000, f"Unexpected base total: {tot_base}"
    assert 98_000 <= tot_high <= 103_000, f"Unexpected high total: {tot_high}"
    railing_base = sum(i.base for i in items if i.code.startswith("A"))
    assert 0.55 < railing_base / tot_base < 0.70, "Railing share out of expected range"
    print("All model assertions passed.")


def main() -> None:
    if "--test" in sys.argv:
        run_tests()
        return

    items = build_model()
    tot_low = sum(i.low for i in items)
    tot_base = sum(i.base for i in items)
    tot_high = sum(i.high for i in items)

    print(f"{'Code':<4} {'Subsystem':<40} {'Low':>7} {'Base':>7} {'High':>7} {'Share':>6}")
    print("-" * 76)
    for it in items:
        share = 100.0 * it.base / tot_base
        print(f"{it.code:<4} {it.name:<40} {it.low:>7,d} {it.base:>7,d} {it.high:>7,d} {share:>5.1f}%")
    print("-" * 76)
    print(f"{'TOT':<4} {'Total (>= M10 structural & equipment)':<40} {tot_low:>7,d} {tot_base:>7,d} {tot_high:>7,d} {100.0:>5.1f}%")

    mid = (tot_low + tot_high) / 2.0
    half = (tot_high - tot_low) / 2.0
    print(f"\nMidpoint: {mid:,.0f} +/- {half:,.0f} (+/- {100.0 * half / mid:.1f}%)")
    print("Optional < M8 CP conduit clips (7.8 km): ~7,000 (5,000 - 9,000)")


if __name__ == "__main__":
    main()

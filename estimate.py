#!/usr/bin/env python3
"""Reproducible bolt/fastener count model for Ölandsbron (Bro 8-200-1).

All baseline constants come from Vägverket Bro H200 / OTBbu 8-200-1 (via
diva2:373297), RISE 2025/2026 (diva2:2051441), DiVA structural load thesis
diva2:431869 (35.121 m exact span), Vägverket standard bridge-railing drawings
583:2S-bx / 583:2S-bä (FMK Manual-FMK-WB-12-FP-P-18-2015.pdf), Layher 2025 Span
49 underside photos, and direct pixel counts on 22 MP photography.
"""

from __future__ import annotations

import sys
from dataclasses import dataclass

# Verified bridge geometry (Bro 8-200-1)
BRIDGE_LENGTH_M = 6072.0
RAILING_LENGTH_M = 2.0 * BRIDGE_LENGTH_M  # 12 144 m (two outer edges, no median)
LOW_BRIDGE_SPAN_M = 35.121                # Exact span length (diva2:431869 L7049)
RAILING_BAYS_PER_SPAN = 20                # Measured on high (2013) & low (2026) bridge
POST_SPACING_M = LOW_BRIDGE_SPAN_M / RAILING_BAYS_PER_SPAN  # 1.75605 m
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
    posts_low, posts_base, posts_high = 6850, round(RAILING_LENGTH_M / POST_SPACING_M), 6980
    assert posts_base == 6916  # 12 144 / 1.75605 = 6 915.5 -> 6 916

    # A1. Railing post fasteners: 2 W-beam + 2 middle + 1 M20x110 inside UNP top rail (583:2S-bx) = 5 exact
    a1 = LineItem(
        "A1",
        "Railing — post fasteners (5/post exact)",
        round100(posts_low * BOLTS_PER_POST_EXACT),
        round100(posts_base * BOLTS_PER_POST_EXACT),
        round100(posts_high * BOLTS_PER_POST_EXACT),
        "~6 916 posts (1.756 m c/c) x 5 exact",
    )

    # A2. Railing splices: 14 bolts exact per splice; 6-bay main runs + 1-2 closures per continuous segment
    #     (18 segments/side between 19 joints -> 1 189 - 1 260 splices, base 1 225)
    a2 = LineItem(
        "A2",
        "Railing — splices (14/splice exact)",
        round100(1189 * SPLICE_BOLTS_EXACT),
        round100(1225 * SPLICE_BOLTS_EXACT),
        round100(1260 * SPLICE_BOLTS_EXACT),
        "1 189-1 260 splices x 14 exact (6+4+4)",
    )

    # A3. Footplates: cast-in confirmed (diva2:373297 Figur 3); high allows 2.5 km replaced 2003-05
    a3 = LineItem(
        "A3",
        "Railing — footplates",
        0,
        0,
        round100((2500.0 / 1.75) * 4),
        "Cast-in; high allows 2.5 km 2003-05 edge beams",
    )

    # B. Lighting: 348 one-piece L-bent poles (35.0 m c/c, 4-bolt flange proved in 1972 archive,
    #    zero bolted arm bracket proved in 2015/2020/2021 photos) + spigot clamp & hatch
    poles = 348
    b = LineItem(
        "B",
        "Lighting (348 one-piece poles, 35 m c/c)",
        round100(poles * 7),
        round100(poles * 8),
        round100(poles * 10),
        "4 flange bolts + 3-6 spigot clamp & hatch screws (no arm bracket)",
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

    # E1. Stainless drainage downspouts & clamps: 154 piers x 2 + ~34 joint pairs = ~342 assemblies
    #     (incl. 7 high-bridge Y-downspouts added 2016-2019, proved by May 2015 vs Feb 2020 photos);
    #     22 MP ob05_drain_clamps.jpg counts 2 hopper + 2 horizontal clamp + 4 vertical clamps = 8 bolts (6-9)
    e1 = LineItem(
        "E1",
        "Drainage (stainless downspouts, 8/unit)",
        round100(330 * 6),
        round100(342 * 8),
        round100(360 * 9),
        "330-360 assemblies x 6-9 bolts (22 MP clamp count + 2020 high-bridge Y-pipes)",
    )

    # E2a. Under-deck cable trays: May 2015 (ob_2674, pre-high-bridge CP) & Feb 2020 (ob_04, post-CP)
    #      + May 2021 north side (ob_06) prove exterior trays run continuously across the high bridge AND
    #      non-CP spans to carry the bridge-wide CP databus/power backbone (9.6-12.1 km; base 12.0 km).
    e2a = LineItem(
        "E2a",
        "Under-deck cable trays (9.6-12.1 km)",
        round100((9600 / (2 * POST_SPACING_M)) * 4.0 + (9600 / 6.0) * 4),
        round100((12000 / (2 * POST_SPACING_M)) * 4.0 + (12000 / 6.0) * 4),
        22000,
        "4-bolt brackets every 3.512 m (2 posts) + 6 m splices; continuous both sides",
    )

    # E2b. Cathode threaded rods (Ahlsell HGS A4 + M6M A4 nuts): ONLY on 9 600 m CP edge beams
    #      (diva2:373297 p. 5 proves 2003-05 2 500 m has NO CP until ~2035)
    e2b = LineItem(
        "E2b",
        "Cathode threaded rods (HGS A4, 9.6 km)",
        round100(9400 / 3.7),
        round100(9600 / 3.5),
        round100(9600 / 3.0),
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

    In Jan 1995, the only major renovation since 1972 had been recasting concrete shells
    around 112 low-bridge piers (1990-1994; zero permanent bolts). All 12 144 m of railing
    posts were original cast-in pockets (A3 = 0 exact), original electrical conduits ran
    inside the concrete edge beams (E2a = 0, E2b = 0, < M8 CP clips = 0 exact), and the
    bridge carried its exact 310 original bearings (260 movable + 50 fixed).
    """
    posts_low, posts_base, posts_high = 6850, round(RAILING_LENGTH_M / POST_SPACING_M), 6980
    assert posts_base == 6916

    a1 = LineItem(
        "A1",
        "Railing — post fasteners (5/post exact)",
        round100(posts_low * BOLTS_PER_POST_EXACT),
        round100(posts_base * BOLTS_PER_POST_EXACT),
        round100(posts_high * BOLTS_PER_POST_EXACT),
        "~6 916 posts (1.756 m c/c) x 5 exact (unchanged 1972-2026)",
    )
    a2 = LineItem(
        "A2",
        "Railing — splices (14/splice exact)",
        round100(1189 * SPLICE_BOLTS_EXACT),
        round100(1225 * SPLICE_BOLTS_EXACT),
        round100(1260 * SPLICE_BOLTS_EXACT),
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
    poles = 348
    b = LineItem(
        "B",
        "Lighting (348 one-piece poles, 35 m c/c)",
        round100(poles * 7),
        round100(poles * 8),
        round100(poles * 10),
        "Original 1972 4-bolt flanges + spigot clamp & hatch (no arm bracket)",
    )
    c = LineItem(
        "C",
        "Bearings (310 exact original units)",
        round100(310 * 8),
        round100(310 * 10),
        round100(310 * 12),
        "260 movable + 50 fixed (Vägverket Bro H200, 2004)",
    )
    d = LineItem(
        "D",
        "Expansion joints (19 original 1972)",
        round100(EXPANSION_JOINTS * 40),
        round100(EXPANSION_JOINTS * 60),
        round100(EXPANSION_JOINTS * 90),
        "All 19 original joints (replaced in 2003-2005)",
    )
    e1 = LineItem(
        "E1",
        "Drainage (low-bridge downspouts, 8/unit)",
        round100(310 * 6),
        round100(324 * 8),
        round100(340 * 9),
        "310-340 assemblies x 6-9 bolts (pre-2016-19 high-bridge Y-downspouts)",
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
        "No VMS (2008) or CP rectifier cabinets (2009)",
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
    print(f"{'TOT':<4} {'Total (>= M10 structural & equipment)':<40} {tot_low:>7,d} {tot_base:>7,d} {tot_high:>7,d} {100.0:>5.1f}%")

    mid = (tot_low + tot_high) / 2.0
    half = (tot_high - tot_low) / 2.0
    print(f"Midpoint: {mid:,.0f} +/- {half:,.0f} (+/- {100.0 * half / mid:.1f}%)")
    print(extra_note)
    return tot_low, tot_base, tot_high


def run_tests() -> None:
    items_2026 = build_model()
    for it in items_2026:
        assert 0 <= it.low <= it.base <= it.high, f"Invalid ordering in {it}"
    tot_low = sum(i.low for i in items_2026)
    tot_base = sum(i.base for i in items_2026)
    tot_high = sum(i.high for i in items_2026)
    assert 78_000 <= tot_low <= 81_000, f"Unexpected 2026 low total: {tot_low}"
    assert 86_000 <= tot_base <= 89_000, f"Unexpected 2026 base total: {tot_base}"
    assert 96_000 <= tot_high <= 99_000, f"Unexpected 2026 high total: {tot_high}"
    railing_base = sum(i.base for i in items_2026 if i.code.startswith("A"))
    assert 0.55 < railing_base / tot_base < 0.65, "2026 railing share out of expected range"

    items_1995 = build_model_1995()
    for it in items_1995:
        assert 0 <= it.low <= it.base <= it.high, f"Invalid ordering in 1995 {it}"
    low95 = sum(i.low for i in items_1995)
    base95 = sum(i.base for i in items_1995)
    high95 = sum(i.high for i in items_1995)
    assert low95 == 59_000, f"Unexpected 1995 low total: {low95}"
    assert base95 == 62_300, f"Unexpected 1995 base total: {base95}"
    assert high95 == 65_800, f"Unexpected 1995 high total: {high95}"
    railing_base95 = sum(i.base for i in items_1995 if i.code.startswith("A"))
    assert 0.80 < railing_base95 / base95 < 0.86, "1995 railing share out of expected range"
    assert high95 + 13_000 < tot_low, "2026 minimum must strictly exceed 1995 maximum by >13k"
    assert base95 * 118 < 7_428_954, "NileCity 1995 claim must be >118x base"
    print("All model assertions passed (2026 + 1995 NileCity era).")


def main() -> None:
    if "--test" in sys.argv:
        run_tests()
        return

    _, base26, _ = print_table(
        "Ölandsbron 2026 (Current — Post-2003-2019 Renovations & CP)",
        build_model(),
        "Optional < M8 CP conduit clips (7.8 km): ~7,000 (5,000 - 9,000)",
    )
    _, base95, _ = print_table(
        "Ölandsbron 24 Jan 1995 (NileCity 105,6 Ep. 2 Broadcast Night)",
        build_model_1995(),
        "Optional < M8 CP conduit clips: 0 (no cathodic protection until 2009)",
    )
    print(f"\nDelta (1995 -> 2026, Base >= M10): +{base26 - base95:,d} fasteners (+~7,000 < M8 CP clips)")


if __name__ == "__main__":
    main()

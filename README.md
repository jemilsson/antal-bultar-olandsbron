# How Many Bolts Are in Ölandsbron?

Humanity built frontier AI, automated theorem provers, and high-resolution digital archives to solve the hardest open problems in science: the Riemann Hypothesis, P vs. NP, quantum gravity, and protein folding.

Naturally, we used them to settle Sweden's most urgent 30-year-old pub question:

> **"Hur många bultar är det i Ölandsbron?"**  
> — *NileCity 105,6*, Episode 2 (24 January 1995, Rude Boy Stig & Bad Boy Rune), which confidently asserted **7 428 954**.

This repository combines **primary Swedish bridge-engineering reports**, **1972 archival construction photos**, **22-megapixel bolt-by-bolt photo forensics**, a **reproducible Python model**, and a **machine-checked Lean 4 formal proof** (zero `sorry`, zero custom axioms) to settle the question.

---

## The Answer

Ölandsbron (`Bro 8-200-1`, 6 072 m, opened 1972) is a reinforced- and prestressed-concrete beam bridge with **no structural steel spans**. Its mechanical fasteners live in the railings, lighting poles, bearings, expansion joints, stainless drainage pipes, and under-deck cathodic-protection hardware.

| Definition | Count | Verdict |
|---|---:|---|
| **2026 — All ≥ M10 structural & equipment fasteners** | **83 900** *(proved range: **76 163–95 615**, ±11.3%)* | Current bridge (post-2003–2019 renovations & cathodic protection) |
| **24 Jan 1995 — When *NileCity* aired (≥ M10)** | **63 400** *(proved range: **59 520–67 546**, **±6.3%**)* | Pre-CP bridge; **nearly twice as tight** as 2026 (`+20 500` bolts added since) |
| **2026 — Including < M8 conduit clips** (cathodic protection) | **~90 900** *(range: 81 200–104 600)* | Adds ~7 000 small clips along 7.8 km of edge beam (`0` in 1995) |
| **Strict Swedish workshop *bult*** (unthreaded pin) | **~0–500** | Nearly all fasteners on the bridge are threaded (*skruv* / *gängstång*) |
| **Swedish trivia blogs ("Trafikverket says ~20 000")** | *"~20 000"* | **Formally refuted (>3.8× too low today; >2.9× too low in 1995).** Trafikverket does not publish this number. |
| ***NileCity 105,6* (24 Jan 1995)** | *7 428 954* | **Formally refuted (>109× too high on broadcast night; >77× today).** Requires 1 223 bolts per meter of concrete. |

---

## Formal Verification in Lean 4

Because no serious investigation of a 1995 comedy sketch is complete without formal methods, [proof/OlandsbronBolts.lean](proof/OlandsbronBolts.lean) encodes every empirically verified bound from Vägverket (`Bro H200` / `OTBbu 8-200-1` / standard drawing `583:2S-bx`), RISE (2025/2026), Layher (2025), and our 22 MP photo counts as two structures (`BridgeModel` for 2026 and `BridgeModel1995` for 24 Jan 1995), proves both non-vacuous (`baseModel.totalBolts = 83864` and `baseModel1995.totalBolts = 63350`), and machine-checks the headline theorems with **zero `sorry` and zero custom axioms**:

**2026 (Current Bridge):**
- `post_spacing_exact_mm`: `35 121 mm / 20 bays = 1 756 mm` (`1.756 m` exact).
- `total_bolts_bounds`: Every admissible 2026 instantiation satisfies **`76 163 ≤ totalBolts ≤ 95 615`** (±11.3%).
- `total_bolts_if_all_cast_in`: If the 2003–2005 replaced edge beams kept cast-in posts (`footplateBolts = 0`), bounds narrow to **`76 163 ≤ totalBolts ≤ 89 901`** (**±8.3%**).
- `nilecity_refuted`: `totalBolts ≠ 7428954 ∧ totalBolts * 77 < 7428954` (>77× too high today).
- `blog_20k_refuted`: `19 * 20000 < 5 * totalBolts` (>3.8× too low; `post_bolts_alone_beat_20k` shows post-to-rail fasteners alone are ≥ 34 250).
- `railings_strict_majority`: `totalBolts < 2 * railingBolts` — railings hold a strict majority (>50%) even in the adversarial worst case.

**24 January 1995 (*NileCity 105,6*, Ep. 2 Broadcast Night):**
- `total_bolts_1995_bounds`: Every admissible 1995 instantiation satisfies **`59 520 ≤ totalBolts ≤ 67 546`** (**±6.3%** single-digit precision).
- `nilecity_1995_refuted`: `totalBolts ≠ 7428954 ∧ totalBolts * 109 < 7428954` — *NileCity* was off by **strictly more than 109×** on broadcast night.
- `blog_20k_1995_refuted`: `29 * 20000 < 10 * totalBolts` — even before cathodic protection, "~20 000" was >2.9× too low.
- `railings_1995_three_quarters`: `3 * totalBolts < 4 * railingBolts` — in 1995, bridge railings were **strictly more than 75%** of all bolts on Ölandsbron even in the adversarial worst case (81.7% in base).
- `bridge_gained_bolts_1995_to_2026`: `m95.totalBolts + 8617 ≤ m26.totalBolts` — even comparing the maximum possible 1995 bridge to the minimum possible 2026 bridge, Ölandsbron strictly *gained* at least `8 617` bolts (`+20 514` in base) during the 2003–2019 renovations.

### Verify It Yourself

```bash
nix flake check
```

Or run the proof and Python model directly:

```bash
nix develop -c lean proof/OlandsbronBolts.lean
nix develop -c python3 estimate.py --test
nix develop -c python3 estimate.py
```

---

## Visual Evidence (CC-Licensed 22 MP Crops)

| 14-bolt rail splice (6 W-beam + 4 middle + 4 top) | Cast-in posts, cable tray & `HGS A4` cathode studs |
|---|---|
| ![14-bolt splice on Ölandsbron](evidence/ob05_ultra_splice1.jpg) | ![Posts, cable tray, and cathode studs](evidence/ob05_ultra_posts.jpg) |

*Crops from `File:Ölandsbron 05.jpg` (22 MP, 2020) by Bernt Fransson, Lindås ([CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/)). See [evidence/](evidence/) and [SOURCES.md](SOURCES.md) for all 9 measurement crops and full attributions.*

---

## Subsystem Breakdown (≥ M10)

| Code | Subsystem | Low | Base | High | Share (Base) |
|---|---|---:|---:|---:|---:|
| A1 | Railing — post fasteners (~6 916 posts × **5** exact) | 34 200 | 34 600 | 34 900 | 41.2% |
| A2 | Railing — longitudinal splices (~1 225 × **14** exact) | 16 600 | 17 200 | 17 600 | 20.5% |
| A3 | Railing — footplates (cast-in; high allows 2.5 km 2003–05) | 0 | 0 | 5 700 | 0.0% |
| B | Lighting (`348` poles at `35.0 m` exact, 4-bolt flange) | 2 800 | 3 500 | 4 200 | 4.2% |
| C | Bearings (`310–340` units, 2 per low-bridge pier) | 2 500 | 3 100 | 4 100 | 3.7% |
| D | Expansion joints (`19` Maurer `D180–D360`) | 800 | 1 100 | 1 700 | 1.3% |
| E1 | Drainage (stainless downspouts & clamps) | 2 100 | 2 800 | 3 600 | 3.3% |
| E2a | Under-deck cable trays (`7.8–10.0 km`, 4-bolt brackets) | 14 100 | 17 400 | 18 100 | 20.7% |
| E2b | Cathode threaded rods (`Ahlsell HGS A4` + `M6M A4` nuts) | 2 200 | 2 700 | 3 200 | 3.2% |
| E3 | Signs, sensors, 6 rectifier cabinets & 910 m box interior | 800 | 1 500 | 2 500 | 1.8% |
| **TOT** | **Total (≥ M10 structural & equipment)** | **76 100** | **83 900** | **95 600** | **100.0%** |

*(Table figures rounded to the nearest 100; unrounded exact bounds in [proof/OlandsbronBolts.lean](proof/OlandsbronBolts.lean) are `76 163–95 615`, base `83 864`.)*

---

## When *NileCity 105,6* Aired (24 January 1995): **63 400** *(±6.3%)*

When Rude Boy Stig & Bad Boy Rune dropped `7 428 954` on SVT1 on **24 January 1995**, Ölandsbron had far fewer bolts — and **half as much uncertainty** — because none of the major 2003–2019 deck-edge renovations had happened yet (RISE `diva2:2051441` p. 59; `diva2:1480023` L873):

- **1990–1994 pier repairs** cast 500 mm reinforced-concrete shells around 112 low-bridge piers (pure concrete and rebar; `0` permanent bolts); the 1995 conversion to 4 lanes was paint-only striping.
- **No 2003–2005 edge-beam replacement:** 100% of railing posts sat in original 1972 cast-in pockets (`A3 = 0` exact).
- **No 2009–2019 cathodic protection:** Original 1972 electrical conduits ran inside the concrete edge beams (`E2a = 0`, `E2b = 0`, and `< M8` conduit clips = `0` exact).
- **Exact `310` original bearings** (`260` movable + `50` fixed per Vägverket *Bro H200*, 2004) and **no 2008 VMS speed signs or 2009 CP rectifier cabinets**.

| Code | Subsystem | 24 Jan 1995 (Base) | 1995 Range | 2026 (Base) | Change (`1995 → 2026`) |
|---|---|---:|---:|---:|---:|
| A1–A2 | Bridge railings (`5`/post, `14`/splice) | 51 800 | 50 800–52 500 | 51 800 | 0 *(unchanged 1972–2026)* |
| A3 | Railing footplates | **0** | 0–0 | 0 *(0–5 700)* | 0 *(high +5 700)* |
| B | Lighting (`348` poles) | 3 500 | 2 800–4 200 | 3 500 | 0 |
| C | Bearings (`310` → `310–340`) | 3 100 | 2 500–3 700 | 3 100 | 0 *(high +400)* |
| D | Expansion joints (`19` joints) | 1 100 | 800–1 700 | 1 100 | 0 |
| E1 | Drainage downspouts & clamps | 2 800 | 2 100–3 600 | 2 800 | 0 |
| E2a | Under-deck CP cable trays | **0** | 0–0 | 17 400 | **+17 400** *(2009–2019)* |
| E2b | Cathode threaded rods (`HGS A4`) | **0** | 0–0 | 2 700 | **+2 700** *(2009–2019)* |
| E3 | Signs, cabinets & box interior | 1 100 | 500–1 800 | 1 500 | **+400** *(VMS & rectifiers)* |
| **TOT** | **Total (≥ M10)** | **63 400** | **59 500–67 500** *(±6.3%)* | **83 900** | **+20 500** *(+~7 000 `< M8` clips)* |

*(Unrounded exact Lean 4 bounds for 24 Jan 1995: `59 520–67 546`, base `63 350`, midpoint `63 533 ± 4 013` = **±6.3%**.)*

---

## How the Estimate Evolved

1. **Blind Fermi guess:** `73 800` (±53%) — assumed bolted footplates, 2 horizontal rails, and 6 m rail sections.
2. **4 Wikimedia Commons photos (2006–2018):** `68 200` (±33%) — proved posts are cast directly into concrete (`-24k`), railings actually have **3** horizontal rails (`+23k`), `20` bays per light-pole span, and `6`-bay splice runs.
3. **2022–2026 Flickr underside & deck photos:** `76 200` (±30%) — confirmed identical 3-rail geometry on the low bridge as of October 2026, `2` bearings per low-bridge pier, and a continuous under-overhang cable tray.
4. **22 MP photo forensics + 5 DiVA engineering reports + 1972 Kalmar läns museum archive:** `83 100` (±23.8%) — counted **exact 14 bolts/splice** (`6` W-beam + `4` middle + `4` top), locked **35.0 m** pole spacing (`1.75 m` post spacing exact), **310–340** bearings, **7 800 m** of cathodic protection (proving under-deck cable trays run on *both* sides), identified the hanging stainless studs as `Ahlsell HGS A4` cathode rods, and verified 4-bolt light-pole flanges on 1972 Skånska Cementgjuteriet installation photos.
5. **Vägverket `583:2S-bx` railing manual (FMK) + Layher 2025 Span 49 underside photos:** `84 500` (±14.5%) — proved the hidden `UNP 120` top-rail post attachment is **1 × `M20x110` bolt** (`A1` spread ±7 500 → ±625), and 1-meter-away photos under Span 49 confirmed **4-bolt transverse brackets** on the cable tray.
6. **CP schedule lock + exact `35.121 m` span & segment-closure math:** **`83 900`** (**±11.3%**, `76 163–95 615`) — Vägverket (`diva2:373297` p. 5) proves the `2 500 m` edge beams replaced in 2003–2005 receive **no cathodic protection until ~2035**, capping total CP cable-tray length at `7 800 + 1 800 = 9 600 m` (eliminating `12.1 km`); exact `35.121 m / 20 = 1.756 m` post spacing and 18 continuous deck segments/side tighten `A1` and `A2` further.

---

## Closing the Final ±11.3% (Pull Requests Welcome)

Two unknowns now drive **50%** of the remaining spread:
1. Whether the `2 500 m` of edge beam replaced in 2003–2005 reused cast-in pockets or switched to 4-bolt footplates (**±2 850**; confirming cast-in drops total uncertainty to **±8.3%**).
2. Whether the high bridge's `1 800 m` of 2016–2019 cathodic-protection cables use exterior under-overhang cable trays (`9 600 m`) or route inside the existing `910 m` hollow box girder (`7 800 m`, **±2 000**).

If you happen to live near Kalmar with a camera — or want to file a Swedish *offentlighetsprincipen* request with Trafikverket (`ritningsbestallning@trafikverket.se`, referencing **Bro 8-200-1**; template below) — PRs that narrow the Lean 4 bounds are very welcome.

<details>
<summary>Ready-to-send Trafikverket public-records request (Swedish)</summary>

> **Till:** `ritningsbestallning@trafikverket.se`  
> **Ämne:** Begäran om allmän handling – ritningar och relationshandlingar för Ölandsbron (Bro 8-200-1)
>
> Hej,
>
> Med stöd av offentlighetsprincipen begär jag ut följande handlingar i digitalt format avseende **Ölandsbron (Bro 8-200-1)**:
> 1. Detaljritning / standardritning för broräcket (infästning av toppföljare, mellanföljare och W-navföljare mot ståndare samt skarvförband).
> 2. Relationsritning för kantbalksutbytet 2003–2005 (2 500 m) avseende räckesståndarnas infästning (ingjutna eller fotplatta).
> 3. Relationshandling/mängdförteckning för kabelstegar och katodiskt skydd under brobanan från entreprenaderna 2009–2011 och 2016–2019.
>
> Tack på förhand!

</details>

---

## Repository Contents

- **[CASE.md](CASE.md)** — Full subsystem-by-subsystem engineering proof, uncertainty budget, and refutation of the `7.4M` and `20k` claims.
- **[proof/OlandsbronBolts.lean](proof/OlandsbronBolts.lean)** — Machine-checked Lean 4 formal proof (zero `sorry`, zero custom axioms).
- **[estimate.py](estimate.py)** — Reproducible Python calculation script with built-in assertions.
- **[evidence/](evidence/)** — 9 CC-licensed measurement grids and 22 MP bolt/splice crops with full attribution.
- **[SOURCES.md](SOURCES.md)** — Complete provenance manifest with upstream URLs and licenses for every DiVA PDF, Wikimedia Commons photo, Flickr image, and 1972 Kalmar läns museum archival print (large/non-CC binaries stay gitignored under `sources/`).
- **[flake.nix](flake.nix)** — Hermetic Nix flake verifying both the Lean 4 proof and Python model.

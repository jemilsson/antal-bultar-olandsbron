# The *Antal Bultar i Ölandsbron* Problem

**English** | **[Svenska (README.sv.md)](README.sv.md)**

---

Humanity built frontier AI, interactive theorem provers, and high-resolution digital archives to settle the Millennium Prize Problems: the Riemann Hypothesis, P vs. NP, Yang–Mills existence and mass gap, and Navier–Stokes smoothness.

We have instead resolved an older, more culturally urgent Scandinavian open problem:

> **The *Antal Bultar i Ölandsbron* Problem** (*"Hur många bultar finns det i Ölandsbron?"*)  
> Determine the total number $`B(t)`$ of structural and equipment fasteners (≥ M8) installed on Ölandsbron (`Bro 8-200-1`, `6 072 m`, opened 30 September 1972) at epoch $`t`$, and decide the two historic conjectures in the Swedish literature.

This repository combines **primary Swedish bridge-engineering reports** (Vägverket, RISE, KTH, LiU), **1972 construction archives**, **22-megapixel bolt-by-bolt photo forensics** (2006–2026), an **exact-integer Python model**, and a **machine-checked Lean 4 formal proof** (24 axiom-checked theorems, zero `sorry`, strict standard-axiom allowlist) to settle the problem for both **24 January 1995** and **2026**.

---

## 1. Formal Statement & Historic Conjectures

Let $`B(t) \in \mathbb{N}`$ denote the total count of permanent mechanical fasteners (≥ M8 bolts, screws, anchor bolts, and structural threaded rods) installed on `Bro 8-200-1` at year $`t`$ (excluding concrete rebar, prestressing wedges, temporary scaffolding, and internal electronics screws). Two historic claims dominate the literature:

**Conjecture I (*The NileCity Conjecture*, 24 January 1995):** Broadcast on SVT1 in *NileCity 105,6*, Episode 2 (Killinggänget — Rude Boy Stig from Glömminge & Bad Boy Rune from Byxelkrok):

```math
B(1995) = 7\,428\,954
```

**Conjecture II (*The Folklore 20k Conjecture*, c. 2000s–2022):** Widely circulated across Swedish trivia blogs and 50th-anniversary listicles (`mittoland.se`, `husbilsresa.se`, `hur.se`, `swedishnomad.com`, `kopingsvik.info`), variably attributed without citation to *Vägverket* or *Trafikverket*:

```math
B(t) \approx 20\,000
```

*(Remark on official terminology & hermeneutics: When asked around Ölandsbron's 50th anniversary in 2022, Trafikverket press officer Felicia Danielsson sidestepped the counting problem via strict Swedish mechanical taxonomy (SIS) — noting that the bridge contains zero unthreaded **bultar**, because its fasteners are threaded **skruvar**. While technically valid in workshop standards, it is philologically implausible that Rude Boy Stig of Glömminge meant unthreaded clevis pins; in everyday Swedish, wrench-turned hex fasteners ≥ M8 are universally called **bultar**. We therefore count all structural and equipment fasteners ≥ M8 and report the strict unthreaded pin count separately.)*

---

## 2. Main Results (Machine-Checked in Lean 4)

Under the explicit empirical hypotheses documented in [CASE.md](CASE.md) and [SOURCES.md](SOURCES.md), [proof/OlandsbronBolts.lean](proof/OlandsbronBolts.lean) machine-checks four headline theorems — both **unconditionally** from directly visible photo counts ($`4 \le \text{bolts/post} \le 6`$) and under Vägverket's `583:2S-bx` `UNP 120` top-rail standard ($`\text{bolts/post} = 5`$):

**Theorem I (Epoch 1995 — *NileCity* Broadcast Night, ±5.8% under `583:2S-bx`):**

```math
59\,040 \le B(1995) \le 66\,244 \qquad (\text{Base: } 62\,278,\;\text{midpoint } 62\,642 \pm 3\,602)
```

Unconditionally (photo-only $`4 \le \text{bolts/post} \le 6`$, making zero assumption on the hidden top-rail bolt): $`52\,190 \le B(1995) \le 73\,224`$.

**Theorem II (Epoch 2026 — Current Bridge, ±10.4% under `583:2S-bx`):**

```math
79\,298 \le B(2026) \le 97\,793 \qquad (\text{Base: } 87\,300,\;\text{midpoint } 88\,545.5 \pm 9\,247.5)
```

Unconditionally (photo-only $`4 \le \text{bolts/post} \le 6`$): $`72\,448 \le B(2026) \le 104\,773`$. Under `bolts/post = 5` and cast-in posts in the 2003–2005 replaced edge beams (`footplateBolts = 0`), $`79\,298 \le B(2026) \le 92\,097`$ (**±7.5%**); conditioned also on a full-bridge cable tray (`cableTrayBolts ≥ 21 600`, ~12.0 km), $`83\,564 \le B(2026) \le 92\,097`$ (**±4.9%**).

**Theorem III (Disproof of Conjectures I & II — Both Unconditional and Under `583:2S-bx`):**

```math
\begin{aligned}
112 \cdot B(1995) &< 7\,428\,954, & 75 \cdot B(2026) &< 7\,428\,954 \qquad (\text{std } 5/\text{post}) \\
101 \cdot B(1995) &< 7\,428\,954, & 70 \cdot B(2026) &< 7\,428\,954 \qquad (\text{photo-only } 4\text{--}6/\text{post}) \\
2.95 \cdot 20\,000 &< B(1995), & 3.95 \cdot 20\,000 &< B(2026) \qquad (\text{std } 5/\text{post})
\end{aligned}
```

Even without assuming anything about the hidden top-rail bolt, *NileCity* was off by **>101×** on broadcast night (**>112×** under `583:2S-bx`) and **>70×** today (**>75×** under `583:2S-bx`). The Folklore 20k Conjecture is off by **>2.6×** unconditionally in 1995 (**>2.95×** at 5/post) and **>3.6×** unconditionally today (**>3.95×** at 5/post).

**Theorem IV (Monotonic Bolt Growth, 1995 → 2026):**

```math
B(2026) - B(1995) \ge 13\,054 \qquad (\text{Base: } +25\,022\;\text{fasteners } \ge \text{M8})
```

Even without assuming whether `boltsPerPost` is 4, 5, or 6 (assuming only that the 1972 railing kept the same post design between 1995 and 2026), $`B(2026) - B(1995) \ge 12\,924`$.

### Summary Verdict Table

| Definition / Claim | Count | Status |
|---|---:|---|
| **Epoch 2026 — All ≥ M8 structural & equipment fasteners** | **87 300** *(model: **79 298–97 793**, ±10.4%)* | Current bridge (`5`/post std; photo-only `4–6`/post: `72 448–104 773`) |
| **Epoch 1995 (24 Jan 1995) — When *NileCity* aired (≥ M8)** | **62 278** *(model: **59 040–66 244**, **±5.8%**)* | Pre-CP bridge (`5`/post std; photo-only `4–6`/post: `52 190–73 224`) |
| **Epoch 2026 — Including < M8 CP conduit clips** | **~94 300** *(range: 84 300–108 800)* | Adds ~7 000 (`5 000–11 000`) small clips along `7.8–9.6 km` of CP edge beam (`0` in 1995) |
| **Strict Swedish workshop *bult*** (unthreaded pin/clevis) | **~0–500** | Matches Felicia Danielsson's 2022 taxonomy note (*skruv* vs. *bult*) |
| **Conjecture II — Folklore *"~20 000"*** (unsourced blogs) | *"~20 000"* | **Disproved (>3.6× too low today even unconditionally; >2.6× in 1995).** Not published by Trafikverket. |
| **Conjecture I — *NileCity 105,6* (24 Jan 1995)** | *7 428 954* | **Disproved (>101× too high unconditionally on broadcast night; >112× at 5/post).** Requires `1 223` bolts/m. |

---

## 3. Pedagogical Walkthrough: How Do You Count Bolts on a 6 km Bridge?

You do not need to walk six kilometers with a clicker. Ölandsbron is a repeating concrete structure governed by a handful of engineering drawings. Every bolt count follows from five clean steps:

### Step 1 — Why concrete bridges still have tens of thousands of bolts
Ölandsbron (`Bro 8-200-1`) has **zero structural steel spans**: its `6 072 m` length consists of `801 m` west low bridge (23 spans), `910 m` central hollow-box high bridge (8 spans), and `4 361 m` east low bridge (124 spans) — **155 spans** and **156 supports** in monolithic reinforced and prestressed concrete (`diva2:373297`, p. 3).

Because the bridge carries 4 lanes with **no median guardrail**, its fasteners live on the steel attachments bolted onto the concrete: **two outer bridge railings** ($`L_{\text{rail}} = 2 \times 6\,072\text{ m} = 12\,144\text{ m}`$), **lighting poles**, **bearings**, **expansion joints**, **stainless drainage pipes**, and **under-deck cathodic-protection hardware**.

### Step 2 — Locking the railing post count from first principles
Three independent measurements lock the railing post spacing $`s`$:

1. KTH's technical report `TRITA-BKN Rapport 127` (Carlsson & Karoumi, 2008; `diva2:431869`, Appendix G, p. 92) gives the exact low-bridge span length $`L_{\text{span}} = 35.121\text{ m}`$, matching Vägverket's `35 m` lighting-pole spacing (`diva2:373297`, p. 4).
2. Direct pixel counts on both the high bridge ([underifran_grid.jpg](evidence/underifran_grid.jpg), 2013) and the low bridge (Oct 2026) show **exact 20 railing bays between consecutive lighting poles**:

```math
s = \frac{35.121\text{ m}}{20} = 1.756\text{ m}, \qquad N_{\text{posts}} = \frac{12\,144\text{ m}}{1.756\text{ m}} \approx 6\,916 \quad (6\,850 \le N_{\text{posts}} \le 6\,980)
```

How many bolts sit on each post? On 22 MP photos ([ob05_ultra_posts.jpg](evidence/ob05_ultra_posts.jpg)), **4 bolts/post are directly visible**: **2 bolts** on the lower W-beam and **2 bolts** on the middle flat bar. The downward-facing `UNP 120` top channel hides its connection from the outside. In Swedish standard bridge railings using the same `UNP 120` top profile (Vägverket `583:2S-bx`, shown in FMK's 2015 2-rail manual `Manual-FMK-WB-12-FP-P-18-2015.pdf`, Figur 2 & Section A-A), the channel attaches via **1 × `M6S 20×110` bolt** through an internal welded lug (*fästöra*). Because FMK's manual depicts a 2015 2-rail square-post railing rather than Ölandsbron's 1972 3-rail round-post railing, our Lean proof treats **5 bolts/post** as the standard-drawing hypothesis and also proves unconditional photo-only bounds for **$4 \le \text{bolts/post} \le 6$**:

```math
A_1 = 5 \cdot N_{\text{posts}} \in [34\,250,\; 34\,900] \quad (\text{Base: } 34\,580;\quad \text{photo-only } 4\text{--}6/\text{post: } [27\,400,\; 41\,880])
```

*Note:* Even the 4 directly photographed bolts/post alone (`≥ 27 400`) beat the Folklore 20k Conjecture by more than 1.37× before counting a single splice, pole, bearing, or cable tray.

### Step 3 — Counting splices pixel-by-pixel (14 bolts exact)
The horizontal rails come in `10.8 m` (6-bay) main lengths with `7.2 m` (4-bay) closures near the 19 expansion joints. On 22 MP [ob05_ultra_splice1.jpg](evidence/ob05_ultra_splice1.jpg) and [ultra_splice.jpg](evidence/ultra_splice.jpg), every longitudinal splice shows **6 W-beam bolts + 4 middle-rail bolts + 4 top-rail bolts = 14 bolts exact** (the 4-bolt `UNP 120` top-rail splice plate is also corroborated by `583:2S-bä`, Figur 3):

```math
A_2 = 14 \cdot N_{\text{splices}} \in [16\,646,\; 17\,640] \qquad (1\,189 \le N_{\text{splices}} \le 1\,260,\;\text{Base: } 17\,150)
```

Meanwhile, Vägverket's cross-section (`diva2:373297`, Figur 3, p. 4) and photos from 1972 through 2026 confirm the original posts are **cast directly into the concrete edge beams** (0 footplate bolts), leaving a high-bound allowance $`A_3 \le 5\,696`$ (`2 500 m / 1.756 m ≈ 1 424 posts × 4`) for the `2 500 m` of edge beams replaced in 2003–2005.

### Step 4 — Lighting, bearings, joints, drainage, and the 2009–2019 cathodic-protection surge
- **Lighting ($`B`$):** 344–350 (base 348) one-piece L-bent steel poles at `35 m` c/c (zero bolted arm brackets, confirmed on [ob04_high_2020.jpg](evidence/ob04_high_2020.jpg)), mounted on 4-bolt circular flanges (1972 Kalmar läns museum photos) plus spigot clamp & hatch (`7–10` bolts/pole → `2 408–3 500`, base `2 784`).
- **Bearings ($`C`$) & Expansion Joints ($`D`$):** `310–340` bearings (260 movable + 50 fixed per Vägverket 2004; 340 *upplagsanordningar* per RISE Rapport `P119184` p. 58 — a counting-definition difference applied symmetrically to both 1995 and 2026) × `8–12` anchor bolts (`2 480–4 080`), plus 19 Maurer `D180–D360` expansion joints × `40–90` bolts (`760–1 710`, excluding railing splices already counted in $`A_2`$).
- **Drainage ($`E_1`$):** 22 MP [ob05_drain_clamps.jpg](evidence/ob05_drain_clamps.jpg) resolves exact **8 bolts per downspout assembly** (2 hopper + 2 horizontal clamp + 4 twin vertical clamps; range `6–9`) across 330–360 assemblies (base 342 → `1 980–3 240`, base `2 736`), including 14 Y-shaped high-bridge downspouts (7 piers × 2 sides) added in 2016–2019.
- **Under-deck cable trays ($`E_{2a}`$) & cathode rods ($`E_{2b}`$):** To stop seawater-chloride rebar corrosion, `7 800 m` (2009–2011) and `1 800 m` (2016–2019) of edge beams received impressed-current cathodic protection (CP). Photos from both sides ([Ölandsbron 05.jpg](https://commons.wikimedia.org/wiki/File:%C3%96landsbron_05.jpg), [Ölandsbron 06.jpg](https://commons.wikimedia.org/wiki/File:%C3%96landsbron_06.jpg)) and 1 m away under Span 49 (Layher 2025) show **4-bolt transverse brackets every 2 railing posts ($`2s = 3.5121\text{ m}`$)** plus **4 splice bolts every `6 m` tray section**:

```math
E_{2a}(L_{\text{tray}}) = 4 \cdot \frac{L_{\text{tray}}}{3.5121\text{ m}} + 4 \cdot \frac{L_{\text{tray}}}{6.0\text{ m}} \approx 1.8056 \cdot L_{\text{tray}}
```

Crucially, our **May 2015 vs. Feb 2020 control comparison** ([ob2674_high_2015.jpg](evidence/ob2674_high_2015.jpg) vs. [ob04_high_2020.jpg](evidence/ob04_high_2020.jpg)) proves the exterior tray already crossed the `910 m` high bridge in May 2015 *before* high-bridge CP existed (carrying the bridge-wide databus/power backbone), giving $`L_{\text{tray}} \in [9\,600,\; 12\,144]\text{ m}`$ (`17 334–21 927` bolts, base `21 667` at `12 000 m`), while `Ahlsell HGS A4` stainless cathode rods ($`E_{2b}`$) live strictly on the `9 600 m` of CP edge beams (`2 540–3 200`).

### Step 5 — Rewinding the clock to 24 January 1995
Why is our **1995** bound (**±5.8%** at 5/post) nearly twice as tight as **2026** (**±10.4%**)? Because RISE's renovation log (`diva2:2051441`, p. 58) proves that before 24 January 1995, the only major work since 1972 was casting concrete shells around 112 low-bridge piers (1990–1994, zero permanent bolts) and restriping the lanes (1995, paint only). Rewinding to broadcast night sets the two largest modern uncertainties identically to zero:

```math
A_3(1995) = 0, \qquad E_{2a}(1995) = 0, \qquad E_{2b}(1995) = 0
```

and removes the 14 high-bridge Y-downspouts added in 2016–2019 (`316–346` low-bridge assemblies, base `328` → `1 896–3 114`), post-2003 VMS signs, and 2009 rectifier cabinets — leaving **bridge railings strictly >75% of all bolts on the bridge in 1995** even unconditionally (83.1% in base).

---

## 4. Visual Evidence (CC-Licensed High-Resolution Crops)

| 14-bolt rail splice (6 W-beam + 4 middle + 4 top) | Cast-in posts, cable tray & `HGS A4` cathode studs |
|---|---|
| ![14-bolt splice on Ölandsbron](evidence/ob05_ultra_splice1.jpg) | ![Posts, cable tray, and cathode studs](evidence/ob05_ultra_posts.jpg) |
| High bridge May 2015 (exterior tray *before* high-bridge CP; no Y-drains) | High bridge Feb 2020 (exterior tray + newly added Y-shaped stainless drains) |
| ![High bridge May 2015](evidence/ob2674_high_2015.jpg) | ![High bridge Feb 2020](evidence/ob04_high_2020.jpg) |

*Crops from [File:Ölandsbron 05.jpg](https://commons.wikimedia.org/wiki/File:%C3%96landsbron_05.jpg) & [File:Ölandsbron 04.jpg](https://commons.wikimedia.org/wiki/File:%C3%96landsbron_04.jpg) (21–22 MP, Feb 2020, Bernt Fransson, Lindås, [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/)) and [File:00 2674 Öland bridge - Schweden.jpg](https://commons.wikimedia.org/wiki/File:00_2674_%C3%96land_bridge_-_Schweden.jpg) (May 2015, W. Bulach, [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/)). See [evidence/](evidence/) and [SOURCES.md](SOURCES.md) for all 12 measurement crops (including [ob05_drain_clamps.jpg](evidence/ob05_drain_clamps.jpg)) and full attributions.*

---

## 5. Complete Subsystem Breakdown (≥ M8, Exact Model Integers)

### Epoch 2026 (Current Bridge — Under `583:2S-bx` 5 Bolts/Post Standard)

| Code | Subsystem | Low | Base | High | Share (Base) |
|---|---|---:|---:|---:|---:|
| A1 | Railing — post fasteners (~6 916 posts × **5** std) | 34 250 | 34 580 | 34 900 | 39.6% |
| A2 | Railing — longitudinal splices (~1 225 × **14** exact) | 16 646 | 17 150 | 17 640 | 19.6% |
| A3 | Railing — footplates (cast-in; high allows `2 500 m` 2003–05) | 0 | 0 | 5 696 | 0.0% |
| B | Lighting (`344–350` one-piece bent poles, 4-bolt flange) | 2 408 | 2 784 | 3 500 | 3.2% |
| C | Bearings (`310–340` units, 2 per low-bridge pier) | 2 480 | 3 100 | 4 080 | 3.6% |
| D | Expansion joints (`19` Maurer `D180–D360`) | 760 | 1 140 | 1 710 | 1.3% |
| E1 | Drainage (`330–360` stainless downspouts × `8` bolts) | 1 980 | 2 736 | 3 240 | 3.1% |
| E2a | Under-deck cable trays (`9.6–12.1 km`, 4-bolt brackets) | 17 334 | 21 667 | 21 927 | 24.8% |
| E2b | Cathode threaded rods (`Ahlsell HGS A4`, `9.6 km` CP) | 2 540 | 2 743 | 3 200 | 3.1% |
| E3 | Signs (`6` VMS + `4` fixed), `6` rectifiers & box interior | 900 | 1 400 | 1 900 | 1.6% |
| **TOT** | **Total (≥ M8 structural & equipment)** | **79 298** | **87 300** | **97 793** | **100.0%** |

*(Exact unrounded integers matching [proof/OlandsbronBolts.lean](proof/OlandsbronBolts.lean) and [estimate.py](estimate.py) bit-for-bit; midpoint `88 545.5 ± 9 247.5` = **±10.4%**. Photo-only unconditional `4–6` bolts/post: `72 448–104 773`.)*

### Epoch 1995 (24 January 1995 — *NileCity 105,6* Broadcast Night) vs. 2026

| Code | Subsystem | 1995 Base | 1995 Range | 2026 Base | Added (`1995 → 2026`) |
|---|---|---:|---:|---:|---:|
| A1–A2 | Bridge railings (`5`/post std, `14`/splice) | 51 730 | 50 896–52 540 | 51 730 | 0 *(unchanged 1972–2026)* |
| A3 | Railing footplates | **0** | 0–0 | 0 *(0–5 696)* | 0 *(high +5 696)* |
| B | Lighting (`344–350` one-piece bent poles) | 2 784 | 2 408–3 500 | 2 784 | 0 |
| C | Bearings (`310–340` Vägverket/RISE span) | 3 100 | 2 480–4 080 | 3 100 | 0 *(258 replaced 1-for-1)* |
| D | Expansion joints (`19` joints) | 1 140 | 760–1 710 | 1 140 | 0 *(replaced 2003–05)* |
| E1 | Drainage downspouts & clamps | 2 624 | 1 896–3 114 | 2 736 | **+112** *(+14 high-bridge Y-drains)* |
| E2a | Under-deck CP cable trays | **0** | 0–0 | 21 667 | **+21 667** *(2009–2019)* |
| E2b | Cathode threaded rods (`HGS A4`) | **0** | 0–0 | 2 743 | **+2 743** *(2009–2019)* |
| E3 | Signs, cabinets & box interior | 900 | 600–1 300 | 1 400 | **+500** *(6 VMS & 6 rectifiers)* |
| **TOT** | **Total (≥ M8)** | **62 278** | **59 040–66 244** *(±5.8%)* | **87 300** | **+25 022** *(+~7 000 < M8 clips)* |

*(Exact unrounded integers matching [proof/OlandsbronBolts.lean](proof/OlandsbronBolts.lean) and [estimate.py](estimate.py); 1995 midpoint `62 642 ± 3 602` = **±5.8%**. Photo-only unconditional `4–6` bolts/post: `52 190–73 224`.)*

---

## 6. Formal Verification in Lean 4

Because no serious resolution of a 1995 radio-comedy conjecture is complete without formal methods, [proof/OlandsbronBolts.lean](proof/OlandsbronBolts.lean) encodes every empirical bound as two dependent structures (`BridgeModel` for 2026 and `BridgeModel1995` for 24 Jan 1995), exhibits concrete non-vacuity witnesses (`baseModel.totalBolts = 87300` and `baseModel1995.totalBolts = 62278`), and verifies 24 theorems in [flake.nix](flake.nix) against a **strict standard-axiom allowlist** (zero `sorry`, zero warnings, zero custom axioms):

| Theorem | Formal Statement | Meaning |
|---|---|---|
| `post_spacing_floor_mm` | `35121 / 20 = 1756` | `1 756 mm` (floor of `1 756.05 mm`) |
| `total_bolts_1995_bounds_unconditional` | `52190 ≤ m.totalBolts ≤ 73224` | Photo-only (`4–6`/post) 1995 bounds |
| `total_bolts_1995_bounds` | `boltsPerPost = 5 → 59040 ≤ m.totalBolts ≤ 66244` | **±5.8%** bounds for 24 Jan 1995 |
| `nilecity_1995_refuted_unconditional` | `m.totalBolts * 101 < 7428954` | Conjecture I **>101×** too high unconditionally (`>112×` at 5/post) |
| `blog_20k_1995_refuted_unconditional` | `13 * 20000 < 5 * m.totalBolts` | Conjecture II **>2.6×** too low unconditionally (`>2.95×` at 5/post) |
| `railings_1995_three_quarters` | `3 * m.totalBolts < 4 * m.railingBolts` | Railings strictly **>75%** of all bolts in 1995 unconditionally |
| `total_bolts_bounds_unconditional` | `72448 ≤ m.totalBolts ≤ 104773` | Photo-only (`4–6`/post) 2026 bounds |
| `total_bolts_bounds` | `boltsPerPost = 5 → 79298 ≤ m.totalBolts ≤ 97793` | **±10.4%** bounds for 2026 under `583:2S-bx` |
| `total_bolts_if_all_cast_in` | `bpp = 5 ∧ foot = 0 → totalBolts ∈ [79298, 92097]` | **±7.5%** if 2003–05 edge beams are cast-in |
| `total_bolts_if_cast_in_and_full_tray` | `... ∧ 21600 ≤ tray → totalBolts ∈ [83564, 92097]` | **±4.9%** if cast-in + full-bridge cable tray (~12.0 km) |
| `nilecity_refuted_unconditional` | `m.totalBolts * 70 < 7428954` | Conjecture I **>70×** too high unconditionally (`>75×` at 5/post) |
| `blog_20k_refuted_unconditional` | `18 * 20000 < 5 * m.totalBolts` | Conjecture II **>3.6×** too low unconditionally (`>3.95×` at 5/post) |
| `post_bolts_alone_beat_20k` | `27400 ≤ m.postBolts ∧ 20000 < m.postBolts` | 4 visible bolts/post alone beat 20 000 |
| `railings_strict_majority` | `m.totalBolts < 2 * m.railingBolts` | Railings strictly **>50%** unconditionally |
| `bridge_gained_bolts_1995_to_2026_same_bpp` | `m95.bpp = m26.bpp → m95.totalBolts + 12924 ≤ m26.totalBolts` | Strict net bolt growth 1995 → 2026 (`≥ 13 054` at 5/post) |

### Independent Verification

```bash
nix flake check
```

Or run the proof checker and Python model directly:

```bash
nix develop -c lean proof/OlandsbronBolts.lean
nix develop -c python3 estimate.py --test
nix develop -c python3 estimate.py
```

---

## 7. Historical Provenance of the Two Disproved Conjectures

1. **Conjecture I (`7 428 954`) — *NileCity 105,6* (SVT1, 24 January 1995):** Introduced by Killinggänget in Episode 2 as the tie-breaker question in Rude Boy Stig & Bad Boy Rune's *Rub A Dub* radio quiz. Spread across `6 072 m`, it requires `1 223` bolts per linear meter of monolithic concrete — more than 101× (and >112× at 5/post) the actual 1995 bridge.
2. **Conjecture II (`~20 000`) — Folklore Citogenesis (c. 2000s–2022):** Our provenance audit shows **no primary publication on `trafikverket.se`**, no DiVA engineering report, and no named Vägverket/Trafikverket bridge engineer has ever published `20 000`. The number circulates exclusively across secondary Swedish trivia blogs, forums, and 50th-anniversary listicles (`mittoland.se`, `husbilsresa.se`, `hur.se`, `swedishnomad.com`, `kopingsvik.info`, `fragbite.se`) — some attributing it retroactively to *Vägverket*, others to *Trafikverket*, without a source or calculation. When Trafikverket press officer **Felicia Danielsson** was actually asked around the bridge's 50th anniversary in 2022, she did not cite `20 000`; she replied that the bridge has *zero* unthreaded *bultar* because it is assembled with threaded *skruvar*.

---

## 8. Convergence History (7 Iterations)

| Iteration | Primary Evidence Added | 2026 Base | 2026 Half-Width | Key Discovery / Correction |
|---|---|---:|---:|---|
| 1 | Blind Fermi guess | 73 800 | ±53% | Assumed bolted footplates, 2 rails, 6 m rail lengths |
| 2 | 4 Wikimedia photos (2006–2018) | 68 200 | ±33% | Proved cast-in posts (`-24k`), 3 rails (`+23k`), 20 bays/pole, 6-bay splices |
| 3 | 2022–2026 Flickr deck & underside | 76 200 | ±30% | Confirmed low-bridge 20 bays/span, 2 bearings/pier, under-deck tray |
| 4 | 22 MP `ob_05` + 5 DiVA PDFs + 1972 archive | 83 100 | ±23.8% | Locked **14** bolts/splice, **35 m** poles, **310–340** bearings, `HGS A4` rods, 4-bolt pole flanges |
| 5 | Vägverket `583:2S-bx` (FMK) + Layher 2025 | 84 500 | ±14.5% | Identified **1 × `M20×110`** internal-lug top-rail standard & **4-bolt** tray brackets |
| 6 | CP schedule (`diva2:373297` p. 5) + KTH `35.121 m` span | 83 900 | ±11.3% | Confirmed no CP on 2003–05 2.5 km until ~2035; locked `1.756 m` c/c & 18-segment/side splice math |
| 7 | May 2015 vs. Feb 2020 high-bridge control + 22 MP drain clamps + VMS Fig. 1 + adversarial audit | **87 300** *(1995: **62 278**)* | **±10.4%** *(1995: **±5.8%**)* | **Self-corrections:** May 2015 photo proved exterior tray crosses non-CP spans (`E2a` → `9.6–12.1 km`); locked one-piece bent poles (`7–10`/pole), `8`-bolt drains + 14 high-bridge Y-drains (2016–19), exact `6` VMS + `4` fixed signs; added unconditional `4–6`/post photo-only Lean theorems & symmetric `310–340` bearings across both epochs |

---

## 9. Open Sub-Conjectures & Status of Official Records

*(Epoch 1995 is already at **±5.8%** under `583:2S-bx`.)* Two binary open problems drive **55%** of the remaining 2026 uncertainty under `5` bolts/post, alongside confirming the 1972 hidden top-rail attachment:

- **Open Problem A (`A3`, ±2 848):** Did the `2 500 m` of edge beams replaced in 2003–2005 reuse cast-in pockets (0) or adopt 4-bolt footplates (`+5 696`)? Confirming cast-in drops 2026 uncertainty to **±7.5%**.
- **Open Problem B (`E2a`, ±2 297):** Does the continuous under-deck cable tray run across both sides of those `2 500 m` (`12.1 km`) or break (`9.6 km`)? Confirming both A and B brings 2026 uncertainty to **±4.9%**.

**Public-records status:** A formal *offentlighetsprincipen* request for Ölandsbron (`Bro 8-200-1`) as-built drawings, bearing/joint records, and cathodic-protection bills of quantities has **already been filed with Trafikverket** — please **do not send duplicate requests** to Trafikverket. Once the official records arrive, we will update the model and Lean 4 bounds here. Local on-site photography PRs from Kalmar/Öland remain very welcome.

---

## Repository Contents

- **[README.sv.md](README.sv.md)** — Full Swedish edition (*Antal Bultar i Ölandsbron-problemet*).
- **[CASE.md](CASE.md)** — Full subsystem-by-subsystem engineering proof, 1995 vs. 2026 comparison, and uncertainty budget.
- **[proof/OlandsbronBolts.lean](proof/OlandsbronBolts.lean)** — Machine-checked Lean 4 formal proof (24 axiom-checked theorems, zero `sorry`, zero custom axioms).
- **[estimate.py](estimate.py)** — Reproducible exact-integer Python model (2026 & 1995) with bit-for-bit Lean parity tests.
- **[evidence/](evidence/)** — 12 CC-licensed measurement grids and 22 MP bolt, splice, drain-clamp, and 2015-vs-2020 high-bridge crops with full attribution.
- **[SOURCES.md](SOURCES.md)** — Complete provenance manifest with clickable upstream URLs and licenses for every DiVA PDF, Wikimedia Commons photo, Flickr image, and 1972 Kalmar läns museum print.
- **[flake.nix](flake.nix)** — Hermetic Nix flake verifying both the Lean 4 proof (with strict standard-axiom allowlist) and Python model.

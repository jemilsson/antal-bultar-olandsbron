# The *Antal Bultar i Ölandsbron* Problem

**English** | **[Svenska (README.sv.md)](README.sv.md)**

---

Humanity built frontier AI, interactive theorem provers, and high-resolution digital archives to settle the Millennium Prize Problems: the Riemann Hypothesis, P vs. NP, Yang–Mills existence and mass gap, and Navier–Stokes smoothness.

We have instead resolved an older, more culturally urgent Scandinavian open problem:

> **The *Antal Bultar i Ölandsbron* Problem** (*"Hur många bultar är det i Ölandsbron?"*)  
> Determine the total number $B(t)$ of structural and equipment fasteners ($\ge \text{M8}$) installed on Ölandsbron (`Bro 8-200-1`, 6 072 m, opened 30 September 1972) at epoch $t$, and decide the two historic conjectures in the Swedish literature.

This repository combines **primary Swedish bridge-engineering reports** (Vägverket, RISE, KTH, LiU), **1972 construction archives**, **22-megapixel bolt-by-bolt photo forensics** (2006–2026), a **reproducible Python model**, and a **machine-checked Lean 4 formal proof** (zero `sorry`, zero custom axioms) to settle the problem for both **24 January 1995** and **2026**.

---

## 1. Formal Statement & Historic Conjectures

Let $B(t) \in \mathbb{N}$ denote the total count of permanent mechanical fasteners ($\ge \text{M8}$ bolts, screws, anchor bolts, and structural threaded rods) installed on `Bro 8-200-1` at year $t$ (excluding concrete rebar, prestressing wedges, temporary scaffolding, and internal electronics screws). Two historic claims dominate the literature:

1. **Conjecture I (*The NileCity Conjecture*, 24 January 1995):** Broadcast on SVT1 in *NileCity 105,6*, Episode 2 (Killinggänget — Rude Boy Stig from Glömminge & Bad Boy Rune from Byxelkrok):
   $$B(1995) = 7\,428\,954$$
2. **Conjecture II (*The Folklore 20k Conjecture*, c. 2000s–2022):** Widely circulated across Swedish trivia blogs and 50th-anniversary listicles (`mittoland.se`, `husbilsresa.se`, `hur.se`, `swedishnomad.com`, `kopingsvik.info`), variably attributed without citation to *Vägverket* or *Trafikverket*:
   $$B(t) \approx 20\,000$$

*(Remark on official terminology & hermeneutics: When asked around Ölandsbron's 50th anniversary in 2022, Trafikverket press officer Felicia Danielsson sidestepped the counting problem via strict Swedish mechanical taxonomy (SIS) — noting that the bridge contains zero unthreaded **bultar**, because its fasteners are threaded **skruvar**. While technically valid in workshop standards, it is philologically implausible that Rude Boy Stig of Glömminge meant unthreaded clevis pins; in everyday Swedish, wrench-turned hex fasteners $\ge \text{M8}$ are universally called **bultar**. We therefore count all structural and equipment fasteners $\ge \text{M8}$ and report the strict unthreaded pin count separately.)*

---

## 2. Main Results (Machine-Checked in Lean 4)

Under all empirically verified engineering constraints documented in [CASE.md](CASE.md) and [SOURCES.md](SOURCES.md), we prove four main theorems in [proof/OlandsbronBolts.lean](proof/OlandsbronBolts.lean):

- **Theorem I (Epoch 1995 — *NileCity* Broadcast Night, ±5.4%):**
  $$59\,032 \le B(1995) \le 65\,810 \qquad (\text{Base: } 62\,246,\;\text{midpoint } 62\,421 \pm 3\,389)$$
- **Theorem II (Epoch 2026 — Current Bridge, ±10.5%):**
  $$79\,326 \le B(2026) \le 97\,864 \qquad (\text{Base: } 87\,300,\;\text{midpoint } 88\,595 \pm 9\,269)$$
  Conditioned on cast-in posts in the 2003–2005 replaced edge beams, $79\,326 \le B(2026) \le 92\,150$ (**±7.5%**); conditioned also on a continuous full-bridge cable tray, $83\,592 \le B(2026) \le 92\,150$ (**±4.9%**).
- **Theorem III (Disproof of Conjectures I & II):**
  $$112 \cdot B(1995) < 7\,428\,954, \qquad 75 \cdot B(2026) < 7\,428\,954$$
  $$2.95 \cdot 20\,000 < B(1995), \qquad 3.95 \cdot 20\,000 < B(2026)$$
  *NileCity* was off by **more than 112×** on broadcast night (and **>75×** today). The Folklore 20k Conjecture is off by **more than 2.95×** in 1995 and **more than 3.95×** today.
- **Theorem IV (Monotonic Bolt Growth, 1995 → 2026):**
  $$B(2026) - B(1995) \ge 13\,516 \qquad (\text{Base: } +25\,054\;\text{fasteners } \ge \text{M8})$$

### Summary Verdict Table

| Definition / Claim | Count | Status |
|---|---:|---|
| **Epoch 2026 — All $\ge \text{M8}$ structural & equipment fasteners** | **87 300** *(proved: **79 326–97 864**, ±10.5%)* | Current bridge (post-2003–2019 renovations & cathodic protection) |
| **Epoch 1995 (24 Jan 1995) — When *NileCity* aired ($\ge \text{M8}$)** | **62 300** *(proved: **59 032–65 810**, **±5.4%**)* | Pre-CP bridge; nearly twice as tight as 2026 |
| **Epoch 2026 — Including $<\text{M8}$ CP conduit clips** | **~94 300** *(range: 84 200–106 800)* | Adds ~7 000 small clips along 7.8 km of edge beam (`0` in 1995) |
| **Strict Swedish workshop *bult*** (unthreaded pin/clevis) | **~0–500** | Matches Felicia Danielsson's 2022 taxonomy note (*skruv* vs. *bult*) |
| **Conjecture II — Folklore *"~20 000"*** (unsourced blogs) | *"~20 000"* | **Disproved (>3.95× too low today; >2.95× too low in 1995).** Not published by Trafikverket. |
| **Conjecture I — *NileCity 105,6* (24 Jan 1995)** | *7 428 954* | **Disproved (>112× too high on broadcast night; >75× today).** Requires $1\,223\text{ bolts/m}$. |

---

## 3. Pedagogical Walkthrough: How Do You Count Bolts on a 6 km Bridge?

You do not need to walk six kilometers with a clicker. Ölandsbron is a repeating concrete structure governed by a handful of exact engineering drawings. Every bolt count follows from five clean steps:

### Step 1 — Why concrete bridges still have tens of thousands of bolts
Ölandsbron (`Bro 8-200-1`) has **zero structural steel spans**: its $6\,072\text{ m}$ length consists of $801\text{ m}$ west low bridge ($23$ spans), $910\text{ m}$ central hollow-box high bridge ($8$ spans), and $4\,361\text{ m}$ east low bridge ($124$ spans) — **$155$ spans** and **$156$ supports** in monolithic reinforced and prestressed concrete.

Because the bridge carries 4 lanes with **no median guardrail**, its fasteners live on the steel attachments bolted onto the concrete: **two outer bridge railings** ($L_{\text{rail}} = 2 \times 6\,072\text{ m} = 12\,144\text{ m}$), **lighting poles**, **bearings**, **expansion joints**, **stainless drainage pipes**, and **under-deck cathodic-protection hardware**.

### Step 2 — Locking the railing post count from first principles
Three independent measurements lock the railing post spacing $s$:
1. KTH's structural load thesis (`diva2:431869`, L7049) gives the exact low-bridge span length $L_{\text{span}} = 35.121\text{ m}$, matching Vägverket's $35\text{ m}$ lighting-pole spacing (`diva2:373297`, p. 4).
2. Direct pixel counts on both the high bridge ([underifran_grid.jpg](evidence/underifran_grid.jpg), 2013) and the low bridge (Oct 2026) show **exact $20$ railing bays between consecutive lighting poles**:
   $$s = \frac{35.121\text{ m}}{20} = 1.756\text{ m}, \qquad N_{\text{posts}} = \frac{12\,144\text{ m}}{1.756\text{ m}} \approx 6\,916 \quad (\text{proved } 6\,850 \le N_{\text{posts}} \le 6\,980)$$
3. How many bolts sit on each post? On 22 MP photos ([ob05_ultra_posts.jpg](evidence/ob05_ultra_posts.jpg)), you can count **2 bolts** on the lower W-beam and **2 bolts** on the middle flat bar, while the downward-facing `UNP 120` top channel hides its connection from the outside. Vägverket standard drawing `583:2S-bx` (published in FMK's `Manual-FMK-WB-12-FP-P-18-2015.pdf`, Figur 2 & Section A-A) reveals the hidden fastener: **1 × `M6S 20×110` bolt** passing through an internal welded lug (*fästöra*). Thus every post has **exactly $5$ bolts**:
   $$A_1 = 5 \cdot N_{\text{posts}} \in [34\,250,\; 34\,900] \qquad (\text{Base: } 34\,580)$$
   *Note:* Post-to-rail fasteners alone already exceed the Folklore 20k Conjecture by more than $1.7\times$!

### Step 3 — Counting splices pixel-by-pixel (14 bolts exact)
The horizontal rails come in $10.8\text{ m}$ (6-bay) main lengths with $7.2\text{ m}$ (4-bay) closures near the $19$ expansion joints. On 22 MP [ob05_ultra_splice1.jpg](evidence/ob05_ultra_splice1.jpg) and drawing `583:2S-bä`, every longitudinal splice shows **6 W-beam bolts + 4 middle-rail bolts + 4 top-rail bolts = 14 bolts exact**:
$$A_2 = 14 \cdot N_{\text{splices}} \in [16\,646,\; 17\,640] \qquad (1\,189 \le N_{\text{splices}} \le 1\,260,\;\text{Base: } 17\,150)$$
Meanwhile, Vägverket's cross-section (`diva2:373297` Figur 3) and photos from 1972 through 2026 prove the original posts are **cast directly into the concrete edge beams** ($0$ footplate bolts), leaving only a high-bound allowance $A_3 \le 5\,714$ for the $2\,500\text{ m}$ of edge beams replaced in 2003–2005.

### Step 4 — Lighting, bearings, joints, drainage, and the 2009–2019 cathodic-protection surge
- **Lighting ($B$):** $348$ one-piece L-bent steel poles at $35\text{ m}$ c/c (zero bolted arm brackets, confirmed on [ob04_high_2020.jpg](evidence/ob04_high_2020.jpg)), mounted on 4-bolt circular flanges (1972 Kalmar läns museum photos) plus spigot clamp & hatch ($7\text{–}10$ bolts/pole → $2\,436\text{–}3\,480$).
- **Bearings ($C$) & Expansion Joints ($D$):** $310\text{–}340$ bearings ($260$ movable + $50$ fixed per Vägverket 2004; $340$ support assemblies per RISE 2025/2026) $\times\ 8\text{–}12$ anchor bolts ($2\,480\text{–}4\,080$), plus $19$ Maurer `D180–D360` expansion joints $\times\ 40\text{–}90$ bolts ($760\text{–}1\,710$).
- **Drainage ($E_1$):** 22 MP [ob05_drain_clamps.jpg](evidence/ob05_drain_clamps.jpg) resolves exact **$8$ bolts per downspout assembly** ($2$ hopper + $2$ horizontal clamp + $4$ twin vertical clamps; range $6\text{–}9$) across $\sim 342$ assemblies ($1\,980\text{–}3\,240$).
- **Under-deck cable trays ($E_{2a}$) & cathode rods ($E_{2b}$):** To stop seawater-chloride rebar corrosion, $7\,800\text{ m}$ (2009–2011) and $1\,800\text{ m}$ (2016–2019) of edge beams received impressed-current cathodic protection (CP). Photos from both sides (`ob_05.jpg`, `ob_06.jpg`) and 1 m away under Span 49 (Layher 2025) show **4-bolt transverse brackets every 2 railing posts ($2s = 3.512\text{ m}$)** plus **4 splice bolts every $6\text{ m}$ tray section**:
  $$E_{2a}(L_{\text{tray}}) = 4 \cdot \frac{L_{\text{tray}}}{3.512\text{ m}} + 4 \cdot \frac{L_{\text{tray}}}{6.0\text{ m}} \approx 1.806 \cdot L_{\text{tray}}$$
  Crucially, our **May 2015 vs. Feb 2020 control comparison** ([ob2674_high_2015.jpg](evidence/ob2674_high_2015.jpg) vs. [ob04_high_2020.jpg](evidence/ob04_high_2020.jpg)) proves the exterior tray already crossed the $910\text{ m}$ high bridge in May 2015 *before* high-bridge CP existed (carrying the bridge-wide databus/power backbone), giving $L_{\text{tray}} \in [9\,600,\; 12\,144]\text{ m}$ ($17\,334\text{–}22\,000$ bolts), while `Ahlsell HGS A4` stainless cathode rods ($E_{2b}$) live strictly on the $9\,600\text{ m}$ of CP edge beams ($2\,540\text{–}3\,200$).

### Step 5 — Rewinding the clock to 24 January 1995
Why is our **1995** bound (**±5.4%**) nearly twice as tight as **2026** (**±10.5%**)? Because RISE's renovation log (`diva2:2051441` p. 59) proves that before 24 January 1995, the only major work since 1972 was casting concrete shells around 112 low-bridge piers (1990–1994, zero permanent bolts) and restriping the lanes (1995, paint only). Rewinding to broadcast night sets the two largest modern uncertainties identically to zero:
$$A_3(1995) = 0, \qquad E_{2a}(1995) = 0, \qquad E_{2b}(1995) = 0$$
and removes the 2016–2019 high-bridge Y-downspouts, 2008 VMS signs, and 2009 rectifier cabinets — leaving **bridge railings as >75% of all bolts on the bridge** (83.1% in base)!

---

## 4. Visual Evidence (CC-Licensed High-Resolution Crops)

| 14-bolt rail splice (6 W-beam + 4 middle + 4 top) | Cast-in posts, cable tray & `HGS A4` cathode studs |
|---|---|
| ![14-bolt splice on Ölandsbron](evidence/ob05_ultra_splice1.jpg) | ![Posts, cable tray, and cathode studs](evidence/ob05_ultra_posts.jpg) |
| High bridge May 2015 (exterior tray *before* high-bridge CP; no Y-drains) | High bridge Feb 2020 (exterior tray + newly added Y-shaped stainless drains) |
| ![High bridge May 2015](evidence/ob2674_high_2015.jpg) | ![High bridge Feb 2020](evidence/ob04_high_2020.jpg) |

*Crops from `File:Ölandsbron 05.jpg` & `File:Ölandsbron 04.jpg` (21–22 MP, Feb 2020, Bernt Fransson, Lindås, [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/)) and `File:00 2674 Öland bridge - Schweden.jpg` (May 2015, W. Bulach, [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/)). See [evidence/](evidence/) and [SOURCES.md](SOURCES.md) for all 12 measurement crops (including [ob05_drain_clamps.jpg](evidence/ob05_drain_clamps.jpg)) and full attributions.*

---

## 5. Complete Subsystem Breakdown ($\ge \text{M8}$)

### Epoch 2026 (Current Bridge)

| Code | Subsystem | Low | Base | High | Share (Base) |
|---|---|---:|---:|---:|---:|
| A1 | Railing — post fasteners ($\sim 6\,916$ posts $\times$ **5** exact) | 34 200 | 34 600 | 34 900 | 39.6% |
| A2 | Railing — longitudinal splices ($\sim 1\,225 \times$ **14** exact) | 16 600 | 17 200 | 17 600 | 19.7% |
| A3 | Railing — footplates (cast-in; high allows 2.5 km 2003–05) | 0 | 0 | 5 700 | 0.0% |
| B | Lighting (`348` one-piece bent poles, 4-bolt flange) | 2 400 | 2 800 | 3 500 | 3.2% |
| C | Bearings (`310–340` units, 2 per low-bridge pier) | 2 500 | 3 100 | 4 100 | 3.6% |
| D | Expansion joints (`19` Maurer `D180–D360`) | 800 | 1 100 | 1 700 | 1.3% |
| E1 | Drainage ($\sim 342$ stainless downspouts $\times\ 8$ bolts) | 2 000 | 2 700 | 3 200 | 3.1% |
| E2a | Under-deck cable trays (`9.6–12.1 km`, 4-bolt brackets) | 17 300 | 21 700 | 22 000 | 24.9% |
| E2b | Cathode threaded rods (`Ahlsell HGS A4`, `9.6 km` CP) | 2 500 | 2 700 | 3 200 | 3.1% |
| E3 | Signs (`6` VMS + `4` fixed), `6` rectifiers & box interior | 900 | 1 400 | 1 900 | 1.6% |
| **TOT** | **Total ($\ge \text{M8}$ structural & equipment)** | **79 200** | **87 300** | **97 800** | **100.0%** |

*(Rounded to the nearest 100; unrounded Lean 4 bounds in [proof/OlandsbronBolts.lean](proof/OlandsbronBolts.lean): `79 326–97 864`, base `87 300`.)*

### Epoch 1995 (24 January 1995 — *NileCity 105,6* Broadcast Night) vs. 2026

| Code | Subsystem | 1995 Base | 1995 Range | 2026 Base | Added (`1995 → 2026`) |
|---|---|---:|---:|---:|---:|
| A1–A2 | Bridge railings (`5`/post, `14`/splice) | 51 800 | 50 800–52 500 | 51 800 | 0 *(unchanged 1972–2026)* |
| A3 | Railing footplates | **0** | 0–0 | 0 *(0–5 700)* | 0 *(high +5 700)* |
| B | Lighting (`348` one-piece bent poles) | 2 800 | 2 400–3 500 | 2 800 | 0 |
| C | Bearings (`310` exact → `310–340`) | 3 100 | 2 500–3 700 | 3 100 | 0 *(high +400)* |
| D | Expansion joints (`19` joints) | 1 100 | 800–1 700 | 1 100 | 0 |
| E1 | Drainage downspouts & clamps | 2 600 | 1 900–3 100 | 2 700 | **+100** *(high-bridge Y-drains)* |
| E2a | Under-deck CP cable trays | **0** | 0–0 | 21 700 | **+21 700** *(2009–2019)* |
| E2b | Cathode threaded rods (`HGS A4`) | **0** | 0–0 | 2 700 | **+2 700** *(2009–2019)* |
| E3 | Signs, cabinets & box interior | 900 | 600–1 300 | 1 400 | **+500** *(6 VMS & 6 rectifiers)* |
| **TOT** | **Total ($\ge \text{M8}$)** | **62 300** | **59 000–65 800** *(±5.4%)* | **87 300** | **+25 000** *(+~7 000 $<\text{M8}$ clips)* |

*(Unrounded Lean 4 bounds for 24 Jan 1995: `59 032–65 810`, base `62 246`, midpoint `62 421 ± 3 389` = **±5.4%**.)*

---

## 6. Formal Verification in Lean 4

Because no serious resolution of a 1995 radio-comedy conjecture is complete without formal methods, [proof/OlandsbronBolts.lean](proof/OlandsbronBolts.lean) encodes every empirical bound as two dependent structures (`BridgeModel` for 2026 and `BridgeModel1995` for 24 Jan 1995), exhibits concrete non-vacuity witnesses (`baseModel.totalBolts = 87300` and `baseModel1995.totalBolts = 62246`), and verifies every theorem with **zero `sorry` and zero custom axioms**:

| Theorem | Formal Statement | Meaning |
|---|---|---|
| `post_spacing_exact_mm` | `35121 / 20 = 1756` | Exact $1.756\text{ m}$ post spacing |
| `total_bolts_1995_bounds` | `59032 ≤ m.totalBolts ∧ m.totalBolts ≤ 65810` | **±5.4%** bounds for 24 Jan 1995 |
| `nilecity_1995_refuted` | `m.totalBolts * 112 < 7428954` | Conjecture I off by **>112×** on broadcast night |
| `blog_20k_1995_refuted` | `59 * 20000 < 20 * m.totalBolts` | Conjecture II off by **>2.95×** even in 1995 |
| `railings_1995_three_quarters` | `3 * m.totalBolts < 4 * m.railingBolts` | Railings strictly **>75%** of all bolts in 1995 |
| `total_bolts_bounds` | `79326 ≤ m.totalBolts ∧ m.totalBolts ≤ 97864` | **±10.5%** unconditional bounds for 2026 |
| `total_bolts_if_all_cast_in` | `footplateBolts = 0 → totalBolts ∈ [79326, 92150]` | **±7.5%** if 2003–05 edge beams are cast-in |
| `total_bolts_if_cast_in_and_full_tray` | `... → totalBolts ∈ [83592, 92150]` | **±4.9%** if cast-in + full-bridge cable tray |
| `nilecity_refuted` | `m.totalBolts * 75 < 7428954` | Conjecture I off by **>75×** in 2026 |
| `blog_20k_refuted` | `79 * 20000 < 20 * m.totalBolts` | Conjecture II off by **>3.95×** in 2026 |
| `railings_strict_majority` | `m.totalBolts < 2 * m.railingBolts` | Railings strictly **>50%** even in worst case |
| `bridge_gained_bolts_1995_to_2026` | `m95.totalBolts + 13516 ≤ m26.totalBolts` | Strict net bolt growth 1995 → 2026 |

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

1. **Conjecture I (`7 428 954`) — *NileCity 105,6* (SVT1, 24 January 1995):** Introduced by Killinggänget in Episode 2 as the tie-breaker question in Rude Boy Stig & Bad Boy Rune's *Rub A Dub* radio quiz. Spread across $6\,072\text{ m}$, it requires $1\,223$ bolts per linear meter of monolithic concrete — more than $112\times$ the actual 1995 bridge.
2. **Conjecture II (`~20 000`) — Folklore Citogenesis (c. 2000s–2022):** Our provenance audit shows **no primary publication on `trafikverket.se`**, no DiVA engineering report, and no named Vägverket/Trafikverket bridge engineer has ever published `20 000`. The number circulates exclusively across secondary Swedish trivia blogs, forums, and 50th-anniversary listicles (`mittoland.se`, `husbilsresa.se`, `hur.se`, `swedishnomad.com`, `kopingsvik.info`, `fragbite.se`) — some attributing it retroactively to *Vägverket*, others to *Trafikverket*, without a source or calculation. When Trafikverket press officer **Felicia Danielsson** was actually asked around the bridge's 50th anniversary in 2022, she did not cite `20 000`; she replied that the bridge has *zero* unthreaded *bultar* because it is assembled with threaded *skruvar*.

---

## 8. Convergence History (7 Iterations)

| Iteration | Primary Evidence Added | 2026 Base | 2026 Half-Width | Key Discovery / Correction |
|---|---|---:|---:|---|
| 1 | Blind Fermi guess | 73 800 | ±53% | Assumed bolted footplates, 2 rails, 6 m rail lengths |
| 2 | 4 Wikimedia photos (2006–2018) | 68 200 | ±33% | Proved cast-in posts (`-24k`), 3 rails (`+23k`), 20 bays/pole, 6-bay splices |
| 3 | 2022–2026 Flickr deck & underside | 76 200 | ±30% | Confirmed low-bridge 20 bays/span, 2 bearings/pier, under-deck tray |
| 4 | 22 MP `ob_05` + 5 DiVA PDFs + 1972 archive | 83 100 | ±23.8% | Locked **14** bolts/splice, **35 m** poles, **310–340** bearings, `HGS A4` rods, 4-bolt pole flanges |
| 5 | Vägverket `583:2S-bx` (FMK) + Layher 2025 | 84 500 | ±14.5% | Proved **1 × `M20×110`** inside UNP top rail (`5`/post exact) & **4-bolt** tray brackets |
| 6 | CP schedule (`diva2:373297` p. 5) + `35.121 m` span | 83 900 | ±11.3% | Proved no CP on 2003–05 2.5 km until ~2035; locked `1.756 m` c/c & 18-segment splices |
| 7 | May 2015 vs. Feb 2020 high-bridge control + 22 MP drain clamps + VMS Fig. 1 | **87 300** *(1995: **62 300**)* | **±10.5%** *(1995: **±5.4%**)* | **Self-correction:** May 2015 photo proved exterior tray crosses non-CP spans (`E2a` → `9.6–12.1 km`); locked one-piece bent poles (`7–10`/pole), `8`-bolt drains + 2016–19 high-bridge Y-drains, and exact `6` VMS + `4` fixed signs |

---

## 9. Open Sub-Conjectures (Closing the Final ±5% — PRs Welcome)

*(Epoch 1995 is already at **±5.4%**.)* Two binary open problems drive **56%** of the remaining 2026 uncertainty:

- **Open Problem A (`A3`, ±2 857):** Did the $2\,500\text{ m}$ of edge beams replaced in 2003–2005 reuse cast-in pockets ($0$) or adopt 4-bolt footplates ($+5\,714$)? Resolving cast-in drops 2026 uncertainty to **±7.5%**.
- **Open Problem B (`E2a`, ±2 333):** Does the continuous under-deck cable tray run across both sides of those $2\,500\text{ m}$ ($12.1\text{ km}$) or break ($9.6\text{ km}$)? Resolving both A and B brings 2026 uncertainty to **±4.9%**.

If you live near Kalmar with a camera — or want to file a Swedish *offentlighetsprincipen* request with Trafikverket (`trafikverket@trafikverket.se`, referencing **Bro 8-200-1**) — Pull Requests that narrow the Lean 4 bounds are very welcome.

<details>
<summary>Ready-to-send Trafikverket public-records request (Swedish)</summary>

> **Till:** `trafikverket@trafikverket.se`  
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

- **[README.sv.md](README.sv.md)** — Full Swedish edition (*Antal Bultar i Ölandsbron-problemet*).
- **[CASE.md](CASE.md)** — Full subsystem-by-subsystem engineering proof, 1995 vs. 2026 comparison, and uncertainty budget.
- **[proof/OlandsbronBolts.lean](proof/OlandsbronBolts.lean)** — Machine-checked Lean 4 formal proof (zero `sorry`, zero custom axioms).
- **[estimate.py](estimate.py)** — Reproducible Python calculation script (2026 & 1995) with built-in assertions.
- **[evidence/](evidence/)** — 12 CC-licensed measurement grids and 22 MP bolt, splice, drain-clamp, and 2015-vs-2020 high-bridge crops with full attribution.
- **[SOURCES.md](SOURCES.md)** — Complete provenance manifest with upstream URLs and licenses for every DiVA PDF, Wikimedia Commons photo, Flickr image, and 1972 Kalmar läns museum print.
- **[flake.nix](flake.nix)** — Hermetic Nix flake verifying both the Lean 4 proof and Python model.

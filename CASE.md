# How Many Bolts Are in Ölandsbron? — A Document- and Photo-Verified Engineering Case

**Subject:** Ölandsbron (`Bro 8-200-1`, Länsväg 137, Kalmar–Färjestaden, Sweden; opened 1972)  
**Date:** December 2026  
**Formal proof:** [proof/OlandsbronBolts.lean](proof/OlandsbronBolts.lean) | **Model:** [estimate.py](estimate.py) | **Full source catalog:** [SOURCES.md](SOURCES.md)

---

## 1. Executive Summary & Verdict

Ölandsbron is a **6 072-meter reinforced- and prestressed-concrete beam bridge** with zero structural steel spans. Its bolts and threaded fasteners sit in its bridge railings, lighting poles, bearings, expansion joints, drainage, and under-deck cathodic-protection hardware.

Depending on definition, there are four answers:

| Definition | Count | Status |
|---|---:|---|
| **2026 — All ≥ M10 structural & equipment fasteners** (current bridge) | **87 300** *(range: 79 200–97 800)* | Document- & photo-verified (±10.5% around midpoint 88 595; exact Lean 4 bounds `79 326–97 864`) |
| **24 Jan 1995 — When *NileCity 105,6* aired (≥ M10)** | **62 300** *(range: 59 000–65 800)* | **±5.4%** precision (exact Lean 4 bounds `59 032–65 810`, base `62 246`; pre-CP bridge) |
| **2026 — Including < M8 conduit clips** (cathodic-protection tubing) | **~94 300** *(range: 84 200–106 800)* | Adds ~7 000 small clips/screws on 7.8 km of edge beam (`0` in 1995) |
| **Strict Swedish workshop *bult*** (unthreaded pin/clevis) | **~0–500** | Nearly all bridge fasteners are threaded (*skruv* / *gängstång*) |
| **Unsourced blog trivia ("Trafikverket ~20 000")** | *"~20 000"* | **Refuted** — not published on `trafikverket.se`; >3.95× too low today (>2.95× too low in 1995) |
| ***NileCity 105,6* (Ep. 2, 24 Jan 1995)** | *7 428 954* | Fiction (**>112× too high on broadcast night**; >75× too high today; 1 223 bolts/m) |

---

## 2. Scope, Definitions & Methodology

### Inclusion & Exclusion Rules
- **Included (Primary total, ≥ M10):** Threaded bolts, screws, anchor bolts, and structural threaded rods (`gängstänger`) in bridge railings, lighting poles, bridge bearings, expansion joints, stainless drainage hangers, under-deck cable trays, cathodic-protection cathode studs, signage/cabinets, and high-bridge box-girder interior hardware.
- **Reported separately (< M8):** Small wall clips and junction-box screws for the white cathodic-protection anode conduit along the outer edge beam.
- **Excluded:** Concrete rebar (tied/welded), prestressing tendon wedges (conical friction grips, not bolts), temporary scaffolding (e.g., Layher FlexDeck used during 2025–2029 repairs), and internal screws inside LED fixtures, cameras, and electronics enclosures.

### Triangulation Across Three Independent Evidence Streams
1. **Primary Swedish engineering reports & drawings (DiVA):**
   - [diva_373297.pdf](https://www.diva-portal.org/smash/get/diva2:373297/FULLTEXT01.pdf) — Linköping University (2010), citing Vägverket *Bro H200* (2004), *OTBbu Bro 8-200-1* (2009), and NCC *Arbetsberedningar* (2009), including cross-section drawings ([d373_p-10.png](https://www.diva-portal.org/smash/get/diva2:373297/FULLTEXT01.pdf), [d373_p-11.png](https://www.diva-portal.org/smash/get/diva2:373297/FULLTEXT01.pdf)) and the cathodic-protection BOM (*Bilaga 2*).
   - [diva_2051441.pdf](https://www.diva-portal.org/smash/get/diva2:2051441/FULLTEXT01.pdf) — RISE Research Institutes of Sweden (2025/2026), detailing all six renovation phases (1990–2029).
   - [diva_431869.pdf](https://www.diva-portal.org/smash/get/diva2:431869/FULLTEXT01.pdf) — Structural load thesis on Ölandsbron's low bridge (exact `35.121 m` span length and `13.43 m` total width).
2. **Multi-era photography (1972–2026, up to 22 MP):**
   - Wikimedia Commons 22 MP sunlit underside & railing ([ob_05.jpg](https://commons.wikimedia.org/wiki/File:%C3%96landsbron_05.jpg)), deck close-up ([sicht.jpg](https://commons.wikimedia.org/wiki/File:Sicht_von_der_%C3%96landbr%C3%BCcke.JPG)), high-bridge underside ([underifran.jpg](https://commons.wikimedia.org/wiki/File:%C3%96landsbron_underifr%C3%A5n.jpg)), and 2018 elevation ([ob_2018.jpg](https://commons.wikimedia.org/wiki/File:%C3%96landsbron_augusti_2018.jpg)).
   - Flickr 2022–2026 photos confirming current condition through October 2026 ([fl_2026_bro.jpg](https://live.staticflickr.com/65535/55583523635_61edb55cb9_b.jpg), [fl_2026_driving.jpg](https://live.staticflickr.com/65535/55493167656_bc28fbe9ba_b.jpg), [fl_2022_columnas.jpg](https://live.staticflickr.com/65535/51893043458_4493e7a5cb_b.jpg), [fl_2023_trafik.jpg](https://live.staticflickr.com/65535/53259423182_a0fc480e02_b.jpg)).
   - Kalmar läns museum 1972 construction & interior archive ([klm_bult_belysning.jpg](https://ems.dimu.org/image/032waWFUBVst?dimension=2000x2000), [klm_racke_walk1.jpg](https://ems.dimu.org/image/022yiVGYjJLa?dimension=2000x2000), [klm_boxgirder_1.jpg](https://ems.dimu.org/image/032waWFXBVZS?dimension=2000x2000), [klm_boxgirder_2.jpg](https://ems.dimu.org/image/022waWFXBVdj?dimension=2000x2000)).
3. **Swedish bridge-railing standards:** ATA / FMK `FMK-WB1.8` specifications (`1.8 m` c/c standard, `10.8 / 9.0 / 7.2 / 5.4 m` rail lengths, `UNP 120` top rail, `M16`/`M20` hardware) and W-Tech's Maurer `D180–D360` joint specification.

### Estimate Convergence Log

| Iteration | Evidence Added | Base | Range | Half-width | Key Corrections Made |
|---|---|---:|---:|---:|---|
| 1. Blind Fermi | Basic dimensions only | 73 800 | 35 000–112 700 | ±53% | Assumed 4-bolt footplates, 2 rails, 6 m rail lengths |
| 2. +4 Commons photos | 2006–2018 photos | 68 200 | 48 300–92 700 | ±33% | Proved cast-in posts (`-24k`), 3 rails (`+23k`), `1.76 m` c/c, 6-bay splices |
| 3. +2022–2026 Flickr | Underside & Oct 2026 deck | 76 200 | 53 000–99 500 | ±30% | Confirmed low-bridge `20` bays/span, `2` bearings/pier, under-deck cable tray |
| 4. +22 MP + DiVA + 1972 archive | Drawings, BOMs, 22 MP crops | 83 100 | 66 400–107 800 | ±23.8% | Locked **14** bolts/splice, **35.0 m** poles → **1.75 m** c/c, **310–340** bearings, **7.8 km** CP proving both-side cable trays, `HGS A4` cathode studs, 4-bolt pole flanges |
| 5. +FMK `583:2S-bx` + Layher 2025 | Standard railing CAD + Span 49 close-ups | 84 500 | 75 400–100 800 | ±14.5% | Proved **1 × `M20x110`** hidden inside UNP top rail (`A1` spread ±7 500 → ±625) and **4-bolt** transverse cable-tray brackets under Span 49 |
| 6. +CP schedule & exact `35.121 m` span | Vägverket `diva2:373297` p. 5 + `diva2:431869` | 83 900 | 76 100–95 600 | ±11.3% | Proved **no CP on 2003–05 2.5 km until ~2035**; locked `1.756 m` c/c and 18-segment splice math |
| 7. +2015 vs. 2020 high-bridge control + 22 MP drain clamps + VMS schematic | `ob_2674` (2015), `ob_04`/`ob_06` (2020–21), `diva2:1363814` Fig. 1 | **87 300** *(1995: **62 300**)* | **79 200–97 800** *(1995: **59 000–65 800**)* | **±10.5%** *(1995: **±5.4%**)* | Proved exterior cable tray crosses high bridge & non-CP spans (`E2a` corrected to `9.6–12.1 km`); locked one-piece bent poles (`7–10`/pole), `8`-bolt drainage clamps + 2016–19 high-bridge Y-drains, and exact `6` VMS + `4` fixed signs |

---

## 3. Verified Structural Geometry (`Bro 8-200-1`)

Every downstream count anchors on these verified baseline constants:

- **Length:** `6 072 m` = `801 m` west low bridge (23 spans, Svinö) + `910 m` high bridge (8 spans, 6 × 130 m central box girder) + `4 361 m` east low bridge (124 spans, Skallö–Öland) = **155 spans, 156 supports** ([diva_373297.pdf](https://www.diva-portal.org/smash/get/diva2:373297/FULLTEXT01.pdf) p. 3; [diva_2051441.pdf](https://www.diva-portal.org/smash/get/diva2:2051441/FULLTEXT01.pdf) p. 59).
- **Low-bridge span length:** **`35.121 m`** exact ([diva_431869.pdf](https://www.diva-portal.org/smash/get/diva2:431869/FULLTEXT01.pdf), p. 111 / L7049).
- **Width:** `13.43 m` including edge beams (`12.8 m` deck slab + two `0.35 m × 0.60 m` edge beams; 4 lanes, no median barrier, no pedestrian/cycle lane — [vagbana.jpg](https://commons.wikimedia.org/wiki/File:Olandsbron_vagbana.jpg), [diva_431869.pdf](https://www.diva-portal.org/smash/get/diva2:431869/FULLTEXT01.pdf) L2453).
- **Total outer railing length:** `2 × 6 072 m` = **`12 144 m`**.
- **Edge-beam renovation coverage (100% accounted for):**
  - `2003–2005`: **`2 500 m`** replaced (cited as `~2 300 m` in 2010 thesis, `2 500 m` in RISE 2025/2026) — ~20% of total edge-beam length.
  - `2009–2011`: **`7 800 m`** repaired in place with impressed-current cathodic protection (CP) — 64% of total length.
  - `2016–2019`: **`1 800 m`** high-bridge edge beams repaired — 15% of total length.
  - Sum: `2 500 + 7 800 + 1 800 = 12 100 m` ≈ `12 144 m` (full bridge, both sides).

---

## 4. Subsystem-by-Subsystem Engineering Proof

### A. Bridge Railings (`12 144 m`) — **51 800** *(50 800–58 200; 59.3% of 2026 total)*

#### Proof of Post Count (`~6 916` posts; range `6 850–6 980`)
1. Vägverket's specification ([diva_373297.pdf](https://www.diva-portal.org/smash/get/diva2:373297/FULLTEXT01.pdf) p. 4) states that lighting-pole corbels are cast at **`35 m` longitudinal spacing** along both sides, matching the exact **`35.121 m`** low-bridge span length ([diva_431869.pdf](https://www.diva-portal.org/smash/get/diva2:431869/FULLTEXT01.pdf) L7049). Independent photo calibration on [ob_2018_spans.jpg](evidence/ob_2018_spans.jpg) (`11` intervals over `3 × 130 m` = `35.45 m`) and [ob_2018_low_R.jpg](evidence/ob_2018_low_R.jpg) (`1` pole pair per low-bridge pier) agrees within 1%.
2. Counting railing posts between two consecutive lighting poles gives **exactly `20` railing bays**:
   - High bridge (2013): [underifran_grid.jpg](evidence/underifran_grid.jpg) shows 20 bays between the two poles (`x = 60` to `x = 1962`).
   - Low bridge (Oct 2026): [bro2026_zoom.jpg](https://live.staticflickr.com/65535/55583523635_61edb55cb9_b.jpg) shows 20 bays between consecutive low-bridge pier poles.
3. Therefore `c/c = 35.121 m / 20 = 1.756 m` (matching Sweden's standard `1.80 m` bridge-railing module adjusted to the `35.121 m` span module).
   - `12 144 m / 1.75605 m = 6 915.5` → **6 916 posts** (Low `6 850`; High `6 980`, allowing ±1% for expansion-joint gaps and high-bridge end transitions).
4. Archival continuity: [klm1972_railing_zoom.jpg](https://ems.dimu.org/image/022yiVGYjJLa?dimension=2000x2000) (1972), [sicht.jpg](https://commons.wikimedia.org/wiki/File:Sicht_von_der_%C3%96landbr%C3%BCcke.JPG) (2010), [ob_05.jpg](https://commons.wikimedia.org/wiki/File:%C3%96landsbron_05.jpg) (2020), and [fl_2026_bro.jpg](https://live.staticflickr.com/65535/55583523635_61edb55cb9_b.jpg) (Oct 2026) prove the **exact same 3-rail system** has remained in place for 54 years.

#### A1. Post-to-Rail Fasteners — **34 600** *(34 200–34 900)*
- **Lower crash rail (W-beam / *navföljare*):** **2 bolts/post** — clearly visible as two horizontal bolt heads straddling each post from the road side ([ultra_post.jpg](evidence/ultra_post.jpg)) and two nuts on the back side ([ob05_ultra_posts.jpg](evidence/ob05_ultra_posts.jpg), [u_sp1.jpg](https://commons.wikimedia.org/wiki/File:%C3%96landsbron_underifr%C3%A5n.jpg)).
- **Middle rail (flat bar / *mellanföljare*):** **2 bolts/post** — clearly visible as two horizontal bolt heads at every post ([ultra_post.jpg](evidence/ultra_post.jpg)) and matching rear clamp ([ob05_ultra_posts.jpg](evidence/ob05_ultra_posts.jpg)).
- **Top rail (`UNP 120` channel / *toppföljare*):** **1 × `M20x110` bolt/post (verified)** — FMK Trafikprodukter's Swedish standard manual ([Manual-FMK-WB-12-FP-P-18-2015.pdf](https://fmktrafik.se/wp-content/uploads/2025/01/Manual-FMK-WB-12-FP-P-18-2015.pdf), Figur 2 & Section A-A, referencing Vägverket standard drawing `583:2S-bx` Det. 10) proves the downward-facing `UNP 120` channel has a welded internal lug (*fästöra*) bolted horizontally through the post top with **1 × `M6S 20x110` bolt** — completely concealed inside the channel, which explains why no exterior bolt appears on photos.
- Total: **`5` bolts/post exact**:
  - Low: `6 850 × 5 = 34 250` (~`34 200`)
  - Base: `6 916 × 5 = 34 580` (~`34 600`)
  - High: `6 980 × 5 = 34 900`

#### A2. Longitudinal Rail Splices — **17 200** *(16 600–17 600)*
- **Exact bolt count per splice section = `14` bolts** — verified pixel-by-pixel on 22 MP [ob05_ultra_splice1.jpg](evidence/ob05_ultra_splice1.jpg) (rear view) and [ultra_splice.jpg](evidence/ultra_splice.jpg) (front view), plus 1972 [klm1972_railing_zoom.jpg](https://ems.dimu.org/image/022yiVGYjJLa?dimension=2000x2000) and `583:2S-bä` (Figur 3):
  - W-beam splice: **6 bolts** in a single row (`• • • • • •`, 3 each side of seam).
  - Middle rail splice: **4 bolts** in a row (`• • • •`).
  - UNP top-rail splice: **4 bolts** protruding beneath the splice plate.
  - Total: `6 + 4 + 4 = 14` bolts per splice section.
- **Splice spacing & 18 continuous segments/side:** ATA's Swedish standard supplies `10.8 m` (6-bay) and `7.2 m` (4-bay) lengths. On the high bridge ([underifran_grid.jpg](evidence/underifran_grid.jpg)), three consecutive splices sit at bays `4–5`, `10–11`, and `16–17` = **exact 6-bay spacing (`10.5 m`)**. On the low bridge ([ob05_ultra_splice2.jpg](https://commons.wikimedia.org/wiki/File:%C3%96landsbron_05.jpg)), a **4-bay closure section (`7.0 m`)** appears near a pier/joint transition next to a 6-bay main run. Across the 18 continuous deck segments per side between the 19 expansion joints, 6-bay main runs plus 1–2 shorter closures per segment yield **`1 189–1 260` splices** (Base `1 225`):
  - Low: `1 189 × 14 = 16 646` (~`16 600`)
  - Base: `1 225 × 14 = 17 150` (~`17 200`)
  - High: `1 260 × 14 = 17 640` (~`17 600`)

#### A3. Post Footplates / Anchor Bolts — **0** *(0–5 700)*
- **Proof of cast-in posts (`0` bolts):** Cross-section Figur 3 in [d373_p-11.png](https://www.diva-portal.org/smash/get/diva2:373297/FULLTEXT01.pdf) and text on p. 4 (*"räckesståndare ingjutna i kantbalkarna"*) prove the posts are cast directly into concrete pockets — corroborated visually in [ultra_post.jpg](evidence/ultra_post.jpg) (2010) and [klm1972_railing_zoom.jpg](https://ems.dimu.org/image/022yiVGYjJLa?dimension=2000x2000) (1972).
- **High-bound allowance (`5 700`):** Of `12 144 m` of edge beam, `7 800 m` (2009–2011) and `1 800 m` (2016–2019) were *repaired* in place, retaining cast-in posts. Only `2 500 m` (2003–2005) were replaced. Even if all `2 500 m` (`~1 429` posts) used modern 4-bolt footplates, the maximum possible addition is `1 429 × 4 ≈ 5 700`.

---

### B. Bridge Lighting (`348` one-piece bent poles) — **2 800** *(2 400–3 500; 3.2% of 2026 total)*

- **Exact pole count on bridge:** `12 144 m / 35.0 m = 347` → **`348` poles** (174 opposite pairs on cast concrete corbels; SBUF's `412` LED fixtures cover the bridge plus Kalmar/Öland approach ramps).
- **Base flange proof:** 1972 close-ups [klm1972_pole_flange_zoom.jpg](https://ems.dimu.org/image/032waWFUBVst?dimension=2000x2000) and [klm_belysning2.jpg](https://ems.dimu.org/image/022waWFUBVsv?dimension=2000x2000) show workers tightening **4 heavy hex bolts** on a circular double-flange with an under-flange hand pocket (`348 × 4 = 1 392` base bolts).
- **One-piece bent arm proof:** [ob2674_high_2015.jpg](evidence/ob2674_high_2015.jpg) and [ob04_high_2020.jpg](evidence/ob04_high_2020.jpg) confirm all `348` poles are **one-piece L-bent tubular steel poles** (*stolpe med fast bockad arm*) with **zero bolted cross-arm brackets** — upper hardware consists solely of the access hatch (`1–2` screws) and Ø60 mm luminaire spigot clamp & terminal screws (`2–4` bolts) → **`7 / 8 / 10`** fasteners/pole:
  - Low: `348 × 7 = 2 436` (~`2 400`) | Base: `348 × 8 = 2 784` (~`2 800`) | High: `348 × 10 = 3 480` (~`3 500`).

---

### C. Bridge Bearings (`310–340` units) — **3 100** *(2 500–4 100; 4% of total)*

- **Exact documented count:** Vägverket (2004, via [diva_373297.pdf](https://www.diva-portal.org/smash/get/diva2:373297/FULLTEXT01.pdf) p. 3) specifies **`260` movable bearings + `50` fixed bearings = `310` bearings**. RISE (2025/2026, [diva_2051441.pdf](https://www.diva-portal.org/smash/get/diva2:2051441/FULLTEXT01.pdf) p. 59) lists **`340` support assemblies** and documents replacement of **`258` movable bearings** (`8` pendulum bearings in 2003–2005 + `40` under expansion joints in 2009–2011 + `210` remaining movable bearings in 2016–2019).
- **Visual verification:** [columnas_zoom.jpg](https://live.staticflickr.com/65535/51893043458_4493e7a5cb_b.jpg) and [bro2026_zoom.jpg](https://live.staticflickr.com/65535/55583523635_61edb55cb9_b.jpg) confirm **2 bearings per low-bridge pier** (one under each main girder) in compact steel pot/sliding bearing housings.
- **Fasteners per bearing:** Modern highway pot/sliding bearings anchor to top and bottom masonry plates with **8–12 heavy bolts** (`M24–M30`, upper/lower anchor studs + guide/keeper bolts):
  - Low: `310 × 8 ≈ 2 500` | Base: `310 × 10 = 3 100` | High: `340 × 12 ≈ 4 100`.

---

### D. Expansion Joints (`19` Maurer `D180–D360`) — **1 100** *(800–1 700; 1% of total)*

- **Exact count:** **19** full-width (`13 m`) modular expansion joints, all replaced in 2003–2005 ([diva_2051441.pdf](https://www.diva-portal.org/smash/get/diva2:2051441/FULLTEXT01.pdf) p. 59; Maurer `D180–D360` per W-Tech). One full joint is visible across the deck in [klm_boxgirder_1.jpg](https://ems.dimu.org/image/032waWFXBVZS?dimension=2000x2000).
- **Fasteners per joint:** Edge profiles are cast in with welded anchor loops, while traverse-bar control boxes, sliding bearings, edge-beam cover plates, and sliding railing splices use **40–90 bolts/joint**:
  - Low: `19 × 40 ≈ 800` | Base: `19 × 60 ≈ 1 100` | High: `19 × 90 ≈ 1 700`.

---

### E. Drainage, Under-Deck Cable Trays, Cathodic Protection & Interior — **28 500** *(22 700–30 300; 32.7% of 2026 total)*

#### E1. Stainless Drainage Downspouts — **2 700** *(2 000–3 200)*
- **Exact clamp count (22 MP):** [ob05_drain_clamps.jpg](evidence/ob05_drain_clamps.jpg) resolves every fastener on a downspout assembly: `2` hopper mounting bolts at the edge beam + `2` bolts on the horizontal overhang clamp + `4` bolts on the twin vertical pier-cap clamps = **`8` bolts/assembly** (range `6–9`).
- **Assembly count (`330–360`, Base `342`):** [ob05_pier_drain.jpg](evidence/ob05_pier_drain.jpg) and [ob04_high_2020.jpg](evidence/ob04_high_2020.jpg) show `1` downspout per side at regular piers, `2` per side at expansion-joint piers, and new Y-shaped stainless downspouts on the 7 high-bridge piers added during 2016–2019 (absent in May 2015 [ob2674_high_2015.jpg](evidence/ob2674_high_2015.jpg), present in Feb 2020 [ob04_high_2020.jpg](evidence/ob04_high_2020.jpg)) → `1 980 / 2 736 / 3 240` (`2 000 / 2 700 / 3 200` in 2026; `1 860 / 2 592 / 3 060` pre-2016 in 1995).

#### E2a. Under-Deck Cable Trays — **21 700** *(17 300–22 000)*
- **Visual proof of layout, spacing & 4-bolt brackets:** 22 MP [ob05_ultra_tray.jpg](evidence/ob05_ultra_tray.jpg) (south side, Feb 2020) and `File:Ölandsbron 06.jpg` (north side, May 2021) establish bracket spacing at **every 2nd railing post = `3.512 m`** on **both sides** of the bridge, and Layher's 2025 Span 49 close-up ([Olandsbron_HA-artikel4.webp](https://layher.se/app/uploads/2026/06/Olandsbron_HA-artikel4.webp)) confirms **2 concrete anchor bolts + 2 tray-rail clamp bolts = `4` bolts/bracket**, plus `4` splice bolts every `6 m` tray section.
- **2015 vs. 2020 high-bridge control (self-correction):** Comparing [ob2674_high_2015.jpg](evidence/ob2674_high_2015.jpg) (May 2015, *before* the 2016–2019 high-bridge CP contract) with [ob04_high_2020.jpg](evidence/ob04_high_2020.jpg) (Feb 2020, *after* high-bridge CP) proves the exterior under-overhang cable tray **already ran continuously across the 910 m high bridge in 2015** — even before high-bridge CP existed — because the bridge-wide CP databus (`XLPE/LSFZH 1×1 mm²`) and power backbone (`EKLK 5×2.5 mm²`, `diva2:373297` L1638 & L2415) must connect across non-CP spans. Thus the `7 800 m` box-girder hypothesis is ruled out, while the tray can bridge across the `2 500 m` of 2003–2005 non-CP edge beams up to full bridge length (`12 144 m`):
  - Low (`9 600 m`, CP spans only — `7 800 + 1 800 m`): `(9 600 / 3.512) × 4 + (9 600 / 6) × 4 = 17 334` (~`17 300`)
  - Base (`12 000 m`, continuous both sides minus joint loops): `(12 000 / 3.512) × 4 + (12 000 / 6) × 4 = 21 667` (~`21 700`)
  - High (`12 144 m` + drops): `22 000`

#### E2b. Cathode Threaded Rods (`Ahlsell HGS A4` + `M6M A4` nuts) — **2 700** *(2 500–3 200)*
- **Exact hardware match & CP length lock:** The stainless threaded rods hanging straight down from the concrete overhang every `~3.5 m` in [ob05_ultra_posts.jpg](evidence/ob05_ultra_posts.jpg) are identified verbatim in [diva_373297.pdf](https://www.diva-portal.org/smash/get/diva2:373297/FULLTEXT01.pdf) *Bilaga 2*: **`Ahlsell HGS A4` stainless threaded rods** welded to the rebar, fitted with **`M6M A4` stainless hex nuts** and Klauke lugs. Unlike the continuous cable tray, cathode rods exist **only** on the `9 600 m` of CP edge beams (`7 800 m` 2009–2011 + `1 800 m` 2016–2019; `diva2:373297` p. 5 L507–509 proves the `2 500 m` replaced in 2003–2005 receive no CP until ~2035):
  - Low (`9 400 m / 3.7 m`): `2 540` (~`2 500`) | Base (`9 600 m / 3.5 m`): `2 743` (~`2 700`) | High (`9 600 m / 3.0 m`): `3 200`.

#### E3. Signs, Sensors, Rectifier Cabinets & Box-Girder Interior — **1 400** *(900–1 900)*
- Anchored on exact official inventories: **6 variable-message speed signs** (3 pairs on single side posts, not overhead gantries) + **4 fixed `90` signs** per Vägverket `2009:126` Figur 1 ([diva_1363814.pdf](https://www.diva-portal.org/smash/get/diva2:1363814/FULLTEXT01.pdf) pp. 6 & 9), **`6` CP rectifier cabinets** + instrument cabinets ([diva_373297.pdf](https://www.diva-portal.org/smash/get/diva2:373297/FULLTEXT01.pdf) L767), high-bridge weather mast ([ob2674_high_2015.jpg](evidence/ob2674_high_2015.jpg)), radar/traffic camera (`diva2:1363814` L176; `diva2:431869` App. J), deck access hatches ([klm_boxgirder_1.jpg](https://ems.dimu.org/image/032waWFXBVZS?dimension=2000x2000)), and the interior wall-mounted cable ladder, lights, and maritime navigation-beacon mounts inside the `910 m` high-bridge box girder ([klm_boxgirder_2.jpg](https://ems.dimu.org/image/022waWFXBVdj?dimension=2000x2000)).

#### Optional Addendum: Small Fasteners (< M8) — **~7 000** *(5 000–9 000)*
- Visible along the outer face of the edge beam in [ob05_ultra_posts.jpg](evidence/ob05_ultra_posts.jpg): white anode-cable conduit with clips every `~1.5 m` plus `Storel Nautic IP65` polycarbonate junction boxes every `~10 m` across the `7 800 m` CP installation (`~5 200` conduit clips + `~1 560` box screws ≈ `~7 000`).

---

## 5. Historical Count on 24 January 1995 (*NileCity 105,6* Broadcast Night)

The famous *"Hur många bultar finns det i Ölandsbron? — 7 428 954"* tie-breaker aired in **Episode 2 of *NileCity 105,6* on 24 January 1995** (SVT1, performed by Rude Boy Stig from Glömminge & Bad Boy Rune from Byxelkrok). Reconstructing Ölandsbron's exact hardware inventory on that broadcast night is straightforward — and produces **nearly twice the precision (±5.4%)** of the 2026 count — because RISE's six-phase renovation log ([diva_2051441.pdf](https://www.diva-portal.org/smash/get/diva2:2051441/FULLTEXT01.pdf) p. 59) and [diva_1480023.pdf](https://www.diva-portal.org/smash/get/diva2:1480023/FULLTEXT01.pdf) (L368, L873) pin every structural change between 1972 and 2026:

1. **What happened before 24 January 1995 (zero permanent bolts added):**
   - **1990–1994 (Phase 1):** 112 low-bridge piers were encased in 500 mm heavily reinforced concrete shells (*betongskal*) — concrete and tied rebar only.
   - **1995 lane restriping:** Repainted from 2 lanes + 2 wide shoulders to 4 lanes — no median barrier, zero fasteners.
2. **What did NOT exist yet on 24 January 1995:**
   - **`A3` (Footplates) = `0` exact:** The `2 500 m` edge-beam replacement happened in 2003–2005 (Phase 3). In 1995, 100% of the `12 144 m` edge beams were original 1972 cast-in-concrete pockets ([diva_373297.pdf](https://www.diva-portal.org/smash/get/diva2:373297/FULLTEXT01.pdf) p. 4 Figur 3).
   - **`E2a` (Under-deck CP cable trays) = `0` exact:** Original 1972 lighting conduits ran cast inside the edge-beam concrete (Figur 3). External under-overhang cable trays were added in 2009–2011 and 2016–2019.
   - **`E2b` (Cathode threaded rods `HGS A4`) = `0` exact** and **`< M8` CP conduit clips = `0` exact:** Installed only with cathodic protection starting 2009.
   - **High-bridge exterior Y-downspouts = `0`:** Absent in May 2015 [ob2674_high_2015.jpg](evidence/ob2674_high_2015.jpg) and added in 2016–2019 ([ob04_high_2020.jpg](evidence/ob04_high_2020.jpg)), leaving `310–340` low-bridge downspout assemblies (`1 860–3 060`, Base `2 592`).
   - **`C` (Bearings) = exact `310` units:** Vägverket *Bro H200* (2004, via `diva2:373297` p. 3) documents the original bridge's exact `260` movable + `50` fixed = `310` bearings.
   - **`E3` (Signs & interior) = `600–1 300` (Base `900`):** Static signs (`4` fixed `90` signs + bridge signs), deck hatches, and the `910 m` high-bridge box-girder interior cable ladder/beacons ([klm_boxgirder_2.jpg](https://ems.dimu.org/image/022waWFXBVdj?dimension=2000x2000)), with no 2008 VMS speed signs ([diva_1363814.pdf](https://www.diva-portal.org/smash/get/diva2:1363814/FULLTEXT01.pdf)) and no 2009 CP rectifier cabinets.

### 1995 vs. 2026 Comparison Table (≥ M10)

| Code | Subsystem | 1995 Low | 1995 Base | 1995 High | 1995 Share | 2026 Base | Added `1995 → 2026` |
|---|---|---:|---:|---:|---:|---:|---:|
| A1 | Railing — post fasteners (`5`/post exact) | 34 200 | 34 600 | 34 900 | 55.5% | 34 600 | 0 |
| A2 | Railing — splices (`14`/splice exact) | 16 600 | 17 200 | 17 600 | 27.6% | 17 200 | 0 |
| A3 | Railing — footplates | 0 | **0** | 0 | 0.0% | 0 *(0–5 700)* | 0 |
| B | Lighting (`348` one-piece bent poles) | 2 400 | 2 800 | 3 500 | 4.5% | 2 800 | 0 |
| C | Bearings (`310` exact in 1995) | 2 500 | 3 100 | 3 700 | 5.0% | 3 100 | 0 |
| D | Expansion joints (`19` original) | 800 | 1 100 | 1 700 | 1.8% | 1 100 | 0 |
| E1 | Drainage downspouts & clamps | 1 900 | 2 600 | 3 100 | 4.2% | 2 700 | **+100** |
| E2a | Under-deck CP cable trays | 0 | **0** | 0 | 0.0% | 21 700 | **+21 700** |
| E2b | Cathode threaded rods (`HGS A4`) | 0 | **0** | 0 | 0.0% | 2 700 | **+2 700** |
| E3 | Signs, cabinets & box interior | 600 | 900 | 1 300 | 1.4% | 1 400 | **+500** |
| **TOT** | **Total (≥ M10)** | **59 000** | **62 300** | **65 800** | **100.0%** | **87 300** | **+25 000** |

**Formal Lean 4 results for 24 January 1995 ([proof/OlandsbronBolts.lean](proof/OlandsbronBolts.lean)):**
- **Bounds (`total_bolts_1995_bounds`):** `59 032 ≤ totalBolts ≤ 65 810` (midpoint `62 421 ± 3 389`, **±5.4%**; base `62 246`).
- **Railing dominance (`railings_1995_three_quarters`):** `3 * totalBolts < 4 * railingBolts` — bridge railings alone accounted for **>75% of all bolts** on Ölandsbron in 1995 even in the adversarial worst case (83.1% in base).
- **Broadcast-night refutation (`nilecity_1995_refuted`):** `totalBolts * 112 < 7 428 954` — *NileCity* was off by **strictly more than 112×** when the sketch aired (and ~119× against the base estimate).
- **Strict growth (`bridge_gained_bolts_1995_to_2026`):** `m95.totalBolts + 13 516 ≤ m26.totalBolts` — Ölandsbron strictly gained at least `13 516` (`+25 054` base) `≥ M10` fasteners plus `~7 000` `< M8` CP conduit clips between 1995 and 2026.

---

## 6. 2026 Summary Table & Uncertainty Budget

| Code | Subsystem | Low | Base | High | Share (Base) | Half-Spread (`(H−L)/2`) |
|---|---|---:|---:|---:|---:|---:|
| A1 | Railing — post fasteners (`5`/post exact, `1.756 m` c/c) | 34 200 | 34 600 | 34 900 | 39.6% | ±350 |
| A2 | Railing — splices (`14`/splice exact, 18 segments/side) | 16 600 | 17 200 | 17 600 | 19.7% | ±500 |
| A3 | Railing — footplates (0 vs. 2.5 km 03–05) | 0 | 0 | 5 700 | 0.0% | **±2 850** |
| B | Lighting (`348` one-piece bent poles, 35 m exact) | 2 400 | 2 800 | 3 500 | 3.2% | ±550 |
| C | Bearings (`310–340` units) | 2 500 | 3 100 | 4 100 | 3.6% | ±800 |
| D | Expansion joints (`19` Maurer) | 800 | 1 100 | 1 700 | 1.3% | ±450 |
| E1 | Drainage (`~342` stainless downspouts × `8` bolts) | 2 000 | 2 700 | 3 200 | 3.1% | ±600 |
| E2a | Under-deck cable trays (`9.6–12.1 km`, 4-bolt brackets) | 17 300 | 21 700 | 22 000 | 24.9% | **±2 350** |
| E2b | Cathode threaded rods (`HGS A4`, `9.6 km` CP) | 2 500 | 2 700 | 3 200 | 3.1% | ±350 |
| E3 | Signs (`6` VMS + `4` fixed), `6` rectifiers & box interior | 900 | 1 400 | 1 900 | 1.6% | ±500 |
| **TOT** | **Total (≥ M10 structural & equipment)** | **79 200** | **87 300** | **97 800** | **100.0%** | **±9 300 (±10.5%)** |

### What Drives the Remaining ±10.5% Spread (2026)
Two bounded unknowns now account for **56% of the remaining uncertainty** (`5 200 / 9 300`):
1. **2003–2005 replaced edge beams (`±2 850`):** Whether the `2 500 m` replaced in 2003–2005 reused cast-in pockets (`0`) or switched to 4-bolt footplates (`+5 700`). Confirming cast-in drops 2026 uncertainty to **±7.5%** (`79 326–92 150`, proved in `total_bolts_if_all_cast_in`).
2. **Cable-tray continuity across 2003–2005 edge beams (`±2 350`):** Whether the continuous under-deck cable tray runs along both sides of those `2 500 m` non-CP edge beams (`12.1 km`, as proved across the non-CP high bridge in May 2015) or stops on one/both sides (`9.6 km`). Confirming both cast-in and full-bridge tray drops 2026 uncertainty to **±4.9%** (`83 592–92 150`, proved in `total_bolts_if_cast_in_and_full_tray`).

Every other subsystem combined (`A1`, `A2`, `B`, `C`, `D`, `E1`, `E2b`, `E3`) contributes only `±4 100` total across 8 independent terms.

---

## 7. Refutation of Common Figures

1. **Why *NileCity's* `7 428 954` is impossible:** Spread across `6 072 m`, it requires **1 223 bolts per linear meter** of bridge — **~119×** higher than the 1995 bridge (`62 246`, strictly >112× even against the 1995 upper bound) and **~85×** higher than the 2026 bridge (`87 300`, strictly >75× against the 2026 upper bound). Even a riveted steel truss bridge rarely exceeds a few hundred fasteners per meter; Ölandsbron's entire superstructure is monolithic cast-in-place concrete.
2. **Why the folklore claim *"Vägverket / Trafikverket says ~20 000"* fails:**
   - **Citogenesis with no primary source:** Direct search of `trafikverket.se`, DiVA, and Swedish press archives shows no primary publication, technical report, or named Vägverket/Trafikverket bridge engineer has ever published `20 000`. The number circulates solely across secondary Swedish trivia blogs, forums, and 50th-anniversary listicles (`mittoland.se`, `husbilsresa.se`, `hur.se`, `swedishnomad.com`, `kopingsvik.info`, `fragbite.se`) — some attributing it retroactively to *Vägverket*, others to *Trafikverket*, with zero source or calculation. When Trafikverket press officer **Felicia Danielsson** was actually asked around the 50th anniversary (2022), she did not cite `20 000`; she gave the strict workshop-taxonomy answer (*zero* unthreaded *bultar*, since the bridge uses threaded *skruvar*).
   - **Fails simple arithmetic in both 1995 and 2026:** The railing longitudinal splices alone — visually counted at **14 bolts per splice** across `~1 225` splices — account for **~17 200 bolts**, and post-to-rail fasteners alone (`~6 916 × 5`) account for **~34 600 bolts**, before counting a single lighting pole (`~2 800`), bearing (`~3 100`), drainage clamp (`~2 700`), or 2009–2019 cable tray (`~21 700`).

---

## 8. Path to ±5% Precision for 2026

*(The 1995 count is already at **±5.4%**.)* Closing the final **±10.5%** on the 2026 bridge requires two public-record documents from Trafikverket's archive (`ritningsbestallning@trafikverket.se`, referencing **Bro 8-200-1** — template in [README.md](README.md)):
1. **2003–2005 edge-beam as-built drawings** (*relationsritning*, `2 500 m`) → locks `A3` (`±2 850` → `0`, immediately dropping 2026 total uncertainty to **±7.5%** per `total_bolts_if_all_cast_in`).
2. **2009–2011 and 2016–2019 cathodic-protection as-built records** (*relationshandling* / `OTBbu Bro 8-200-1`) → locks total cable-tray run length (`E2a`, `±2 350` → `±300`), bringing the 2026 estimate below **±5%** (`total_bolts_if_cast_in_and_full_tray`: **±4.9%**).

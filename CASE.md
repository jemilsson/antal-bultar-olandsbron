# How Many Bolts Are in Ölandsbron? — A Document- and Photo-Verified Engineering Case

**Subject:** Ölandsbron (`Bro 8-200-1`, Länsväg 137, Kalmar–Färjestaden, Sweden; opened 30 September 1972)  
**Date:** December 2026  
**Formal proof:** [proof/OlandsbronBolts.lean](proof/OlandsbronBolts.lean) | **Model:** [estimate.py](estimate.py) | **Full source catalog:** [SOURCES.md](SOURCES.md)

---

## 1. Executive Summary & Verdict

Ölandsbron is a **6 072-meter reinforced- and prestressed-concrete beam bridge** with zero structural steel spans. Its bolts and threaded fasteners sit in its bridge railings, lighting poles, bearings, expansion joints, drainage, and under-deck cathodic-protection hardware.

Depending on definition, there are four valid answers (plus two refuted pop-culture/folklore claims):

| Definition / Claim | Count | Status |
|---|---:|---|
| **2026 — All ≥ M8 structural & equipment fasteners** (current bridge) | **87 300** *(model: 79 298–97 793)* | ±10.4% around midpoint `88 545.5` under `583:2S-bx` `5`/post std (photo-only `4–6`/post: `72 448–104 773`) |
| **24 Jan 1995 — When *NileCity 105,6* aired (≥ M8)** | **62 278** *(model: 59 040–66 244)* | **±5.8%** around midpoint `62 642` under `5`/post std (photo-only `4–6`/post: `52 190–73 224`) |
| **2026 — Including < M8 conduit clips** (cathodic-protection tubing) | **~94 300** *(range: 84 300–108 800)* | Adds ~7 000 (`5 000–11 000`) small `M4–M6` clips/screws along `7.8–9.6 km` of CP edge beam (`0` in 1995) |
| **Strict Swedish workshop *bult*** (unthreaded pin/clevis) | **~0–500** | Nearly all bridge fasteners are threaded (*skruv* / *gängstång*) |
| **Unsourced folklore ("Vägverket / Trafikverket ~20 000")** | *"~20 000"* | **Refuted** — not published on `trafikverket.se`; >3.6× too low unconditionally today (>2.6× in 1995) |
| ***NileCity 105,6* (Ep. 2, 24 Jan 1995)** | *7 428 954* | Fiction (**>101× too high unconditionally on broadcast night**; >112× at `5`/post; `1 223` bolts/m) |

---

## 2. Scope, Definitions & Methodology

### Inclusion & Exclusion Rules
- **Included (Primary total, ≥ M8):** Threaded bolts, screws, anchor bolts, and structural threaded rods (`gängstänger`) in bridge railings, lighting poles, bridge bearings, expansion joints, stainless drainage hangers, under-deck cable trays, cathodic-protection cathode studs, signage/cabinets, and high-bridge box-girder interior hardware.
- **Reported separately (< M8):** Small `M4–M6` wall clips and polycarbonate junction-box screws for the white cathodic-protection anode conduit along the outer edge beam.
- **Excluded:** Concrete rebar (tied/welded), prestressing tendon wedges (conical friction grips, not bolts), temporary scaffolding (e.g., Layher FlexDeck used during 2025–2029 repairs), and internal screws inside LED fixtures, cameras, and electronics enclosures.

### Triangulation Across Three Independent Evidence Streams
1. **Primary Swedish engineering reports & drawings (DiVA):**
   - [LiU report `diva2:373297`](https://www.diva-portal.org/smash/get/diva2:373297/FULLTEXT01.pdf) — Ted Svensson, Linköping University (2010), citing Vägverket *Bro H200* (2004), *OTBbu Bro 8-200-1* (2009), and NCC *Arbetsberedningar* (2009), including edge-beam cross-section drawings (pp. 4–5, Figur 3) and the cathodic-protection BOM (*Bilaga 2*).
   - [RISE Rapport `P119184` (`diva2:2051441`)](https://www.diva-portal.org/smash/get/diva2:2051441/FULLTEXT01.pdf) — RISE Research Institutes of Sweden (2025/2026), detailing all six renovation phases (1990–2029, pp. 58–59).
   - [KTH `TRITA-BKN Rapport 127` (`diva2:431869`)](https://www.diva-portal.org/smash/get/diva2:431869/FULLTEXT01.pdf) — Fredrik Carlsson (LTH) & Raid Karoumi (KTH), Nov 2008, commissioned by Vägverket (exact `35.121 m` low-bridge span in Appendix G, p. 92, and `13.43 m` total width).
   - [Vägverket `2009:126` (`diva2:1363814`)](https://www.diva-portal.org/smash/get/diva2:1363814/FULLTEXT01.pdf) — Ramböll evaluation of Ölandsbron's post-2003 variable speed-limit system (Figur 1, pp. 6 & 9).
2. **Multi-era photography (1972–2026, up to 22 MP):**
   - Wikimedia Commons 21–22 MP sunlit underside & railing ([Ölandsbron 05.jpg](https://commons.wikimedia.org/wiki/File:%C3%96landsbron_05.jpg), [Ölandsbron 04.jpg](https://commons.wikimedia.org/wiki/File:%C3%96landsbron_04.jpg), [Ölandsbron 06.jpg](https://commons.wikimedia.org/wiki/File:%C3%96landsbron_06.jpg)), pre-2016 high-bridge control ([00 2674 Öland bridge - Schweden.jpg](https://commons.wikimedia.org/wiki/File:00_2674_%C3%96land_bridge_-_Schweden.jpg)), deck close-up ([Sicht von der Ölandbrücke.JPG](https://commons.wikimedia.org/wiki/File:Sicht_von_der_%C3%96landbr%C3%BCcke.JPG)), high-bridge underside ([Ölandsbron underifrån.jpg](https://commons.wikimedia.org/wiki/File:%C3%96landsbron_underifr%C3%A5n.jpg)), 2018 elevation ([Ölandsbron augusti 2018.jpg](https://commons.wikimedia.org/wiki/File:%C3%96landsbron_augusti_2018.jpg)), and deck overview ([Olandsbron vagbana.jpg](https://commons.wikimedia.org/wiki/File:Olandsbron_vagbana.jpg)).
   - Flickr 2022–2026 photos confirming current condition through October 2026 ([Öland-side low bridge, Oct 2026](https://live.staticflickr.com/65535/55583523635_61edb55cb9_b.jpg), [Öland abutment, Aug 2026](https://live.staticflickr.com/65535/55493167656_bc28fbe9ba_b.jpg), [low-bridge underside, Feb 2022](https://live.staticflickr.com/65535/51893043458_4493e7a5cb_b.jpg), [high bridge, Oct 2023](https://live.staticflickr.com/65535/53259423182_a0fc480e02_b.jpg)).
   - Kalmar läns museum 1972 construction & interior archive ([light-pole bolting 1](https://ems.dimu.org/image/032waWFUBVst?dimension=2000x2000), [light-pole bolting 2](https://ems.dimu.org/image/022waWFUBVsv?dimension=2000x2000), [1972 railing deck walk](https://ems.dimu.org/image/022yiVGYjJLa?dimension=2000x2000), [expansion joint & deck hatch](https://ems.dimu.org/image/032waWFXBVZS?dimension=2000x2000), [high-bridge box-girder interior](https://ems.dimu.org/image/022waWFXBVdj?dimension=2000x2000)).
3. **Swedish bridge-railing standards:** FMK Trafikprodukter [Manual-FMK-WB-12-FP-P-18-2015.pdf](https://fmktrafik.se/wp-content/uploads/2025/01/Manual-FMK-WB-12-FP-P-18-2015.pdf) (`FMK-WB1.8`, referencing Vägverket `583:2S-bx` / `583:2S-bä` for the `UNP 120` top-rail internal lug and 4-bolt top splice) and W-Tech's Maurer `D180–D360` joint specification.

### Estimate Convergence Log

| Iteration | Evidence Added | 2026 Base | 2026 Range | Half-width | Key Corrections Made |
|---|---|---:|---:|---:|---|
| 1. Blind Fermi | Basic dimensions only | 73 800 | 35 000–112 700 | ±53% | Assumed 4-bolt footplates, 2 rails, 6 m rail lengths |
| 2. +4 Commons photos | 2006–2018 photos | 68 200 | 48 300–92 700 | ±33% | Proved cast-in posts (`-24k`), 3 rails (`+23k`), `1.76 m` c/c, 6-bay splices |
| 3. +2022–2026 Flickr | Underside & Oct 2026 deck | 76 200 | 53 000–99 500 | ±30% | Confirmed low-bridge `20` bays/span, `2` bearings/pier, under-deck cable tray |
| 4. +22 MP + DiVA + 1972 archive | Drawings, BOMs, 22 MP crops | 83 100 | 66 400–107 800 | ±23.8% | Locked **14** bolts/splice, **35 m** poles, **310–340** bearings, `HGS A4` cathode studs, 4-bolt pole flanges |
| 5. +FMK `583:2S-bx` + Layher 2025 | Standard railing CAD + Span 49 close-ups | 84 500 | 75 400–100 800 | ±14.5% | Identified **1 × `M20×110`** internal-lug top-rail standard and **4-bolt** transverse cable-tray brackets under Span 49 |
| 6. +CP schedule & KTH `35.121 m` span | Vägverket `diva2:373297` p. 5 + KTH `TRITA-BKN 127` | 83 900 | 76 163–95 615 | ±11.3% | Confirmed **no CP on 2003–05 2.5 km until ~2035**; locked `1.756 m` c/c and 18-segment/side splice math |
| 7. +2015 vs. 2020 high-bridge control + 22 MP drain clamps + VMS Fig. 1 + adversarial audit | `00 2674` (2015), `Ölandsbron 04/06` (2020–21), `diva2:1363814` Fig. 1 | **87 300** *(1995: **62 278**)* | **79 298–97 793** *(1995: **59 040–66 244**)* | **±10.4%** *(1995: **±5.8%**)* | Proved exterior tray crosses high bridge & non-CP spans (`E2a` → `9.6–12.1 km`); locked one-piece bent poles (`7–10`/pole), `8`-bolt drains + 14 high-bridge Y-drains (2016–19), exact `6` VMS + `4` fixed signs; added unconditional `4–6`/post photo-only Lean theorems & symmetric `310–340` bearings across both epochs |

---

## 3. Verified Structural Geometry (`Bro 8-200-1`)

Every downstream count anchors on these verified baseline constants:

- **Length:** `6 072 m` = `801 m` west low bridge (23 spans, Svinö) + `910 m` high bridge (8 spans, 6 × 130 m central box girder) + `4 361 m` east low bridge (124 spans, Skallö–Öland) = **155 spans, 156 supports** ([LiU report `diva2:373297`](https://www.diva-portal.org/smash/get/diva2:373297/FULLTEXT01.pdf), p. 3; note RISE Rapport `P119184` p. 58 misprints `910 m` as `901 m`).
- **Low-bridge span length:** **`35.121 m`** exact ([KTH `TRITA-BKN Rapport 127`](https://www.diva-portal.org/smash/get/diva2:431869/FULLTEXT01.pdf), Appendix G, p. 92).
- **Width:** `13.43 m` including edge beams (`ca 12.8 m` deck slab per `diva2:373297` p. 4 + two `0.35 m × 0.60 m` edge beams; 4 lanes, no median barrier, no pedestrian/cycle lane — [Olandsbron vagbana.jpg](https://commons.wikimedia.org/wiki/File:Olandsbron_vagbana.jpg), [KTH `TRITA-BKN 127`](https://www.diva-portal.org/smash/get/diva2:431869/FULLTEXT01.pdf) section 2.2).
- **Total outer railing length:** `2 × 6 072 m` = **`12 144 m`**.
- **Edge-beam renovation coverage (100% accounted for):**
  - `2003–2005`: **`2 500 m`** replaced (cited as `~2 300 m` in `diva2:373297` p. 5, `2 500 m` in RISE `P119184` p. 58) — ~20% of total edge-beam length.
  - `2009–2011`: **`7 800 m`** repaired in place with impressed-current cathodic protection (CP) — 64% of total length.
  - `2016–2019`: **`1 800 m`** high-bridge edge beams repaired with CP — 15% of total length.
  - Sum: `2 500 + 7 800 + 1 800 = 12 100 m` ≈ `12 144 m` (full bridge, both sides).

---

## 4. Subsystem-by-Subsystem Engineering Proof

### A. Bridge Railings (`12 144 m`) — **51 730** *(50 896–58 236 at 5/post; 59.3% of 2026 total)*

#### Proof of Post Count (`~6 916` posts; range `6 850–6 980`)
1. Vägverket's specification ([`diva2:373297`](https://www.diva-portal.org/smash/get/diva2:373297/FULLTEXT01.pdf), p. 4) states that lighting-pole corbels are cast at **`35 m` longitudinal spacing** along both sides, matching the exact **`35.121 m`** low-bridge span length ([KTH `TRITA-BKN 127`](https://www.diva-portal.org/smash/get/diva2:431869/FULLTEXT01.pdf), Appendix G, p. 92). Independent photo calibration on [ob_2018_spans.jpg](evidence/ob_2018_spans.jpg) (`11` intervals over `3 × 130 m` = `35.45 m`) and [ob_2018_low_R.jpg](evidence/ob_2018_low_R.jpg) (`1` pole pair per low-bridge pier) agrees within 1%.
2. Counting railing posts between two consecutive lighting poles gives **exactly `20` railing bays**:
   - High bridge (2013): [underifran_grid.jpg](evidence/underifran_grid.jpg) shows 20 bays between the two poles (`x = 60` to `x = 1962`).
   - Low bridge (Oct 2026): [Öland-side low bridge photo (Oct 2026)](https://live.staticflickr.com/65535/55583523635_61edb55cb9_b.jpg) shows 20 bays between consecutive low-bridge pier poles.
3. Therefore `c/c = 35.121 m / 20 = 1.75605 m` (`1 756 mm` floor, matching Sweden's standard `1.80 m` bridge-railing module adjusted to the `35.121 m` span module).
   - `12 144 m / 1.75605 m = 6 915.5` → **6 916 posts** (Low `6 850`; High `6 980`, allowing ±1% for expansion-joint gaps and high-bridge end transitions).
4. Archival continuity: [1972 railing deck photo](https://ems.dimu.org/image/022yiVGYjJLa?dimension=2000x2000) (Kalmar läns museum), [Sicht von der Ölandbrücke.JPG](https://commons.wikimedia.org/wiki/File:Sicht_von_der_%C3%96landbr%C3%BCcke.JPG) (2010), [Ölandsbron 05.jpg](https://commons.wikimedia.org/wiki/File:%C3%96landsbron_05.jpg) (2020), and [Oct 2026 low-bridge photo](https://live.staticflickr.com/65535/55583523635_61edb55cb9_b.jpg) show the **same 3-rail cast-in system** has remained in place for 54 years.

#### A1. Post-to-Rail Fasteners — **34 580** *(34 250–34 900 at 5/post; photo-only 4–6/post: 27 400–41 880)*
- **Lower crash rail (W-beam / *navföljare*):** **2 bolts/post** — directly photographed as two horizontal bolt heads straddling each post from the road side ([ultra_post.jpg](evidence/ultra_post.jpg)) and two nuts on the back side ([ob05_ultra_posts.jpg](evidence/ob05_ultra_posts.jpg)).
- **Middle rail (flat bar / *mellanföljare*):** **2 bolts/post** — directly photographed as two horizontal bolt heads at every post ([ultra_post.jpg](evidence/ultra_post.jpg)) and matching rear clamp ([ob05_ultra_posts.jpg](evidence/ob05_ultra_posts.jpg)).
- **Top rail (`UNP 120` channel / *toppföljare*):** Concealed inside the downward-facing `UNP 120` channel. In Swedish standard bridge railings using the same `UNP 120` top profile (Vägverket `583:2S-bx`, Det. 10, via FMK's [Manual-FMK-WB-12-FP-P-18-2015.pdf](https://fmktrafik.se/wp-content/uploads/2025/01/Manual-FMK-WB-12-FP-P-18-2015.pdf), Figur 2 & Section A-A), the channel has a welded internal lug (*fästöra*) bolted horizontally through the post top with **1 × `M6S 20×110` bolt**. Because FMK's 2015 manual depicts a 2-rail square-post railing rather than Ölandsbron's 1972 3-rail round-post railing, we treat **`5` bolts/post** as our standard-drawing case (`34 250 / 34 580 / 34 900`) and also prove unconditional photo-only Lean 4 theorems over **`4 ≤ boltsPerPost ≤ 6`** (`27 400–41 880`) pending Trafikverket's 1972 railing drawing.

#### A2. Longitudinal Rail Splices — **17 150** *(16 646–17 640)*
- **Exact bolt count per splice section = `14` bolts** — verified pixel-by-pixel on 22 MP [ob05_ultra_splice1.jpg](evidence/ob05_ultra_splice1.jpg) (rear view) and [ultra_splice.jpg](evidence/ultra_splice.jpg) (front view), plus [1972 railing photo](https://ems.dimu.org/image/022yiVGYjJLa?dimension=2000x2000):
  - W-beam splice: **6 bolts** in a single row (`• • • • • •`, 3 each side of seam).
  - Middle rail splice: **4 bolts** in a row (`• • • •`).
  - UNP top-rail splice: **4 bolts** protruding beneath the splice plate (corroborated by `583:2S-bä`, Figur 3).
  - Total: `6 + 4 + 4 = 14` bolts per splice section.
- **Splice spacing & 18 continuous segments/side:** Swedish standard railings supply `10.8 m` (6-bay) and `7.2 m` (4-bay) lengths. On the high bridge ([underifran_grid.jpg](evidence/underifran_grid.jpg)), three consecutive splices sit at bays `4–5`, `10–11`, and `16–17` = **exact 6-bay spacing (`10.5 m`)**. On the low bridge ([Ölandsbron 05.jpg](https://commons.wikimedia.org/wiki/File:%C3%96landsbron_05.jpg)), a **4-bay closure section (`7.0 m`)** appears near a pier/joint transition next to a 6-bay main run. Across the 18 continuous deck segments per side between the 19 expansion joints, 6-bay main runs plus 1–2 shorter closures per segment yield **`1 189–1 260` splices** (Base `1 225`):
  - Low: `1 189 × 14 = 16 646` | Base: `1 225 × 14 = 17 150` | High: `1 260 × 14 = 17 640`.

#### A3. Post Footplates / Anchor Bolts — **0** *(0–5 696)*
- **Proof of cast-in posts (`0` bolts):** Cross-section Figur 3 in [`diva2:373297`](https://www.diva-portal.org/smash/get/diva2:373297/FULLTEXT01.pdf) (p. 4, *"räckesståndare ingjutna i kantbalkarna"*) proves the original posts are cast directly into concrete pockets — corroborated visually in [ultra_post.jpg](evidence/ultra_post.jpg) (2010) and [1972 railing photo](https://ems.dimu.org/image/022yiVGYjJLa?dimension=2000x2000).
- **High-bound allowance (`5 696`):** Of `12 144 m` of edge beam, `7 800 m` (2009–2011) and `1 800 m` (2016–2019) were *repaired* in place, retaining cast-in posts. Only `2 500 m` (2003–2005) were replaced. Even if all `2 500 m` (`2 500 / 1.75605 ≈ 1 424` posts) used modern 4-bolt footplates, the maximum possible addition is `1 424 × 4 = 5 696`.

---

### B. Bridge Lighting (`344–350` one-piece bent poles) — **2 784** *(2 408–3 500; 3.2% of 2026 total)*

- **Pole count on bridge:** `12 144 m / 35.121 m = 345.8` (`12 144 m / 35.0 m = 347.0`) → **`344–350` poles** (Base `348`, 174 opposite pairs on cast concrete corbels; SBUF's `412` LED fixtures cover the bridge plus Kalmar/Öland approach ramps).
- **Base flange proof:** 1972 close-ups ([pole installation 1](https://ems.dimu.org/image/032waWFUBVst?dimension=2000x2000) and [pole installation 2](https://ems.dimu.org/image/022waWFUBVsv?dimension=2000x2000)) show workers tightening **4 heavy hex bolts** on a circular double-flange with an under-flange hand pocket.
- **One-piece bent arm proof:** [ob2674_high_2015.jpg](evidence/ob2674_high_2015.jpg) and [ob04_high_2020.jpg](evidence/ob04_high_2020.jpg) confirm all poles are **one-piece L-bent tubular steel poles** (*stolpe med fast bockad arm*) with **zero bolted cross-arm brackets** — upper hardware consists solely of the access hatch (`1–2` screws) and Ø60 mm luminaire spigot clamp & terminal screws (`2–4` bolts) → **`7 / 8 / 10`** fasteners/pole:
  - Low: `344 × 7 = 2 408` | Base: `348 × 8 = 2 784` | High: `350 × 10 = 3 500`.

---

### C. Bridge Bearings (`310–340` units) — **3 100** *(2 480–4 080; 3.6% of 2026 total)*

- **Documented count:** Vägverket *Bro H200* (2004, via [`diva2:373297`](https://www.diva-portal.org/smash/get/diva2:373297/FULLTEXT01.pdf), p. 3) specifies **`260` movable bearings + `50` fixed bearings = `310` bearings**. RISE Rapport `P119184` (2025/2026, [`diva2:2051441`](https://www.diva-portal.org/smash/get/diva2:2051441/FULLTEXT01.pdf), p. 58) lists **`340` support assemblies** (*upplagsanordningar*) and documents 1-for-1 replacement of **`258` movable bearings** (`8` pendulum bearings in 2003–2005 + `40` under expansion joints in 2009–2011 + `210` remaining movable bearings in 2016–2019). Because `310` vs. `340` is a counting-definition discrepancy between the two reports rather than post-1995 added bearings, we apply `310–340` symmetrically to both 1995 and 2026.
- **Visual verification:** [Low-bridge underside (Feb 2022)](https://live.staticflickr.com/65535/51893043458_4493e7a5cb_b.jpg) and [Oct 2026 low bridge](https://live.staticflickr.com/65535/55583523635_61edb55cb9_b.jpg) confirm **2 bearings per low-bridge pier** (one under each main girder) in compact steel pot/sliding bearing housings.
- **Fasteners per bearing:** Highway pot/sliding bearings anchor to top and bottom masonry plates with **8–12 heavy bolts** (`M24–M30`, upper/lower anchor studs + guide/keeper bolts):
  - Low: `310 × 8 = 2 480` | Base: `310 × 10 = 3 100` | High: `340 × 12 = 4 080`.

---

### D. Expansion Joints (`19` Maurer `D180–D360`) — **1 140** *(760–1 710; 1.3% of 2026 total)*

- **Exact count:** **19** full-width (`13 m`) modular expansion joints, all replaced in 2003–2005 ([RISE `P119184`](https://www.diva-portal.org/smash/get/diva2:2051441/FULLTEXT01.pdf), p. 58; Maurer `D180–D360` per [W-Tech](https://www.w-tech.se)). One original 1972 joint is visible across the deck in [1972 box-girder deck photo](https://ems.dimu.org/image/032waWFXBVZS?dimension=2000x2000).
- **Fasteners per joint:** Edge profiles are cast in with welded anchor loops, while traverse-bar control boxes, sliding bearings, and edge-beam cover plates use **40–90 bolts/joint** (excluding railing dilatation splices, which are accounted for under `A2`; the same conservative `40–90` range is applied to the 19 original 1972 joints in 1995 pending Trafikverket's 1972 drawing):
  - Low: `19 × 40 = 760` | Base: `19 × 60 = 1 140` | High: `19 × 90 = 1 710`.

---

### E. Drainage, Under-Deck Cable Trays, Cathodic Protection & Interior — **28 546** *(22 754–30 267; 32.7% of 2026 total)*

#### E1. Stainless Drainage Downspouts — **2 736** *(1 980–3 240)*
- **Exact clamp count (22 MP):** [ob05_drain_clamps.jpg](evidence/ob05_drain_clamps.jpg) resolves every fastener on a downspout assembly: `2` hopper mounting bolts at the edge beam + `2` bolts on the horizontal overhang clamp + `4` bolts on the twin vertical pier-cap clamps = **`8` bolts/assembly** (range `6–9`).
- **Assembly count (`330–360`, Base `342`):** [ob05_pier_drain.jpg](evidence/ob05_pier_drain.jpg) and [ob04_high_2020.jpg](evidence/ob04_high_2020.jpg) show `1` downspout per side at regular piers, `2` per side at expansion-joint piers, and `14` new Y-shaped stainless downspouts on the 7 high-bridge piers (`7 × 2`) added during 2016–2019 (absent in May 2015 [ob2674_high_2015.jpg](evidence/ob2674_high_2015.jpg), present in Feb 2020 [ob04_high_2020.jpg](evidence/ob04_high_2020.jpg)):
  - 2026: `330 × 6 = 1 980` | Base: `342 × 8 = 2 736` | High: `360 × 9 = 3 240`.
  - 1995 (excluding the 14 high-bridge Y-downspouts): `316 × 6 = 1 896` | Base: `328 × 8 = 2 624` | High: `346 × 9 = 3 114`.

#### E2a. Under-Deck Cable Trays — **21 667** *(17 334–21 927)*
- **Visual proof of layout, spacing & 4-bolt brackets:** 22 MP [ob05_ultra_tray.jpg](evidence/ob05_ultra_tray.jpg) (south side, Feb 2020) and [Ölandsbron 06.jpg](https://commons.wikimedia.org/wiki/File:%C3%96landsbron_06.jpg) (north side, May 2021) establish bracket spacing at **every 2nd railing post = `3.5121 m`** on **both sides** of the bridge, and Layher's 2025 Span 49 close-up ([Olandsbron_HA-artikel4.webp](https://layher.se/app/uploads/2026/06/Olandsbron_HA-artikel4.webp)) confirms **2 concrete anchor bolts + 2 tray-rail clamp bolts = `4` bolts/bracket**, plus `4` splice bolts every `6 m` tray section.
- **2015 vs. 2020 high-bridge control (self-correction):** Comparing [ob2674_high_2015.jpg](evidence/ob2674_high_2015.jpg) (May 2015, *before* the 2016–2019 high-bridge CP contract) with [ob04_high_2020.jpg](evidence/ob04_high_2020.jpg) (Feb 2020, *after* high-bridge CP) proves the exterior under-overhang cable tray **already ran continuously across the 910 m high bridge in 2015** — even before high-bridge CP existed — because the bridge-wide CP databus (`XLPE/LFSZH 1×1 mm²`) and power backbone (`EKLK 5×2.5 mm²`, `diva2:373297` pp. 28, 39) must connect across non-CP spans. Thus the `7 800 m` box-girder hypothesis is ruled out, while the tray can bridge across the `2 500 m` of 2003–2005 non-CP edge beams up to full bridge length (`12 144 m`):
  - Low (`9 600 m`, CP spans only — `7 800 + 1 800 m`): `(9 600 / 3.5121) × 4 + (9 600 / 6) × 4 = 17 334`
  - Base (`12 000 m`, continuous both sides minus joint loops): `(12 000 / 3.5121) × 4 + (12 000 / 6) × 4 = 21 667`
  - High (`12 144 m`, full continuous both sides): `(12 144 / 3.5121) × 4 + (12 144 / 6) × 4 = 21 927`.

#### E2b. Cathode Threaded Rods (`Ahlsell HGS A4` + `M6M A4` nuts) — **2 743** *(2 540–3 200)*
- **Exact hardware match & CP length lock:** The stainless threaded rods hanging straight down from the concrete overhang every `~3.5 m` in [ob05_ultra_posts.jpg](evidence/ob05_ultra_posts.jpg) are identified verbatim in [`diva2:373297`](https://www.diva-portal.org/smash/get/diva2:373297/FULLTEXT01.pdf) *Bilaga 2*: **`Ahlsell HGS A4` stainless threaded rods** welded to the rebar, fitted with **`M6M A4` stainless hex nuts** and Klauke lugs. Unlike the continuous cable tray, cathode rods exist **only** on the `9 600 m` of CP edge beams (`7 800 m` 2009–2011 + `1 800 m` 2016–2019; `diva2:373297` p. 5 states the `2 300–2 500 m` replaced in 2002–2005 receive no CP until ~30 years later):
  - Low (`9 400 m / 3.7 m`): `2 540` | Base (`9 600 m / 3.5 m`): `2 743` | High (`9 600 m / 3.0 m`): `3 200`.

#### E3. Signs, Sensors, Rectifier Cabinets & Box-Girder Interior — **1 400** *(900–1 900)*
- Anchored on documented inventories: **6 variable-message speed signs** (3 pairs on single side posts, not overhead gantries) + **4 fixed `90` signs** per Vägverket `2009:126` Figur 1 ([`diva2:1363814`](https://www.diva-portal.org/smash/get/diva2:1363814/FULLTEXT01.pdf), pp. 6 & 9; trial initiated 2003, evaluated 2008), **`6` CP rectifier cabinets** + instrument cabinets ([`diva2:373297`](https://www.diva-portal.org/smash/get/diva2:373297/FULLTEXT01.pdf), p. 11), high-bridge weather mast ([ob2674_high_2015.jpg](evidence/ob2674_high_2015.jpg)), radar/traffic camera (`diva2:1363814` p. 9; `diva2:431869` Appendix J), deck access hatches ([1972 box-girder deck photo](https://ems.dimu.org/image/032waWFXBVZS?dimension=2000x2000)), and the interior wall-mounted cable ladder, lights, and maritime navigation-beacon mounts inside the `910 m` high-bridge box girder ([1972 box-girder interior photo](https://ems.dimu.org/image/022waWFXBVdj?dimension=2000x2000)).

#### Optional Addendum: Small Fasteners (< M8) — **~7 000** *(5 000–11 000)*
- Visible along the outer face of the edge beam in [ob05_ultra_posts.jpg](evidence/ob05_ultra_posts.jpg): white anode-cable conduit with `M4–M6` wall clips every `~1.5 m` plus `Storel Nautic IP65` polycarbonate junction boxes every `~10–12 m` across the `7 800 m` low-bridge CP installation (base `~7 000`; high bound `11 000` allows similar conduit clips on the `1 800 m` 2016–2019 high-bridge CP edge beams, i.e., `7.8–9.6 km` total).

---

## 5. Historical Count on 24 January 1995 (*NileCity 105,6* Broadcast Night)

The famous *"Hur många bultar finns det i Ölandsbron? — 7 428 954"* tie-breaker aired in **Episode 2 of *NileCity 105,6* on 24 January 1995** (SVT1, performed by Rude Boy Stig from Glömminge & Bad Boy Rune from Byxelkrok). Reconstructing Ölandsbron's hardware inventory on that broadcast night produces **nearly twice the precision (±5.8% at 5/post)** of the 2026 count, because RISE's six-phase renovation log ([`diva2:2051441`](https://www.diva-portal.org/smash/get/diva2:2051441/FULLTEXT01.pdf), p. 58) and [`diva2:1480023`](https://www.diva-portal.org/smash/get/diva2:1480023/FULLTEXT01.pdf) (pp. 12, 25) pin every structural change between 1972 and 2026:

1. **What happened before 24 January 1995 (zero permanent bolts added):**
   - **1990–1994 (Phase 1):** 112 low-bridge piers were encased in 500 mm heavily reinforced concrete shells (*betongskal*) — concrete and tied rebar only.
   - **1995 lane restriping:** Repainted from 2 lanes + 2 wide shoulders to 4 lanes — no median barrier, zero fasteners.
2. **What did NOT exist yet on 24 January 1995:**
   - **`A3` (Footplates) = `0` exact:** The `2 500 m` edge-beam replacement happened in 2003–2005 (Phase 3). In 1995, 100% of the `12 144 m` edge beams were original 1972 cast-in-concrete pockets (`diva2:373297`, p. 4, Figur 3).
   - **`E2a` (Under-deck CP cable trays) = `0` exact:** Original 1972 lighting conduits ran cast inside the edge-beam concrete (Figur 3). External under-overhang cable trays were added in 2009–2011 and 2016–2019.
   - **`E2b` (Cathode threaded rods `HGS A4`) = `0` exact** and **`< M8` CP conduit clips = `0` exact:** Installed only with cathodic protection starting 2009.
   - **High-bridge exterior Y-downspouts = `0`:** Absent in May 2015 [ob2674_high_2015.jpg](evidence/ob2674_high_2015.jpg) and added in 2016–2019 ([ob04_high_2020.jpg](evidence/ob04_high_2020.jpg)), leaving `316–346` low-bridge downspout assemblies (`1 896–3 114`, Base `2 624`).
   - **`E3` (Signs & interior) = `600–1 300` (Base `900`):** Static signs (`4` fixed `90` signs + bridge signs), deck hatches, and the `910 m` high-bridge box-girder interior cable ladder/beacons, with no post-2003 VMS speed signs and no 2009 CP rectifier cabinets.

### 1995 vs. 2026 Comparison Table (≥ M8, Exact Model Integers, `5`/post std)

| Code | Subsystem | 1995 Low | 1995 Base | 1995 High | 1995 Share | 2026 Base | Added `1995 → 2026` |
|---|---|---:|---:|---:|---:|---:|---:|
| A1 | Railing — post fasteners (`5`/post std) | 34 250 | 34 580 | 34 900 | 55.5% | 34 580 | 0 |
| A2 | Railing — splices (`14`/splice exact) | 16 646 | 17 150 | 17 640 | 27.5% | 17 150 | 0 |
| A3 | Railing — footplates | 0 | **0** | 0 | 0.0% | 0 *(0–5 696)* | 0 |
| B | Lighting (`344–350` one-piece bent poles) | 2 408 | 2 784 | 3 500 | 4.5% | 2 784 | 0 |
| C | Bearings (`310–340` Vägverket/RISE span) | 2 480 | 3 100 | 4 080 | 5.0% | 3 100 | 0 |
| D | Expansion joints (`19` original) | 760 | 1 140 | 1 710 | 1.8% | 1 140 | 0 |
| E1 | Drainage downspouts & clamps | 1 896 | 2 624 | 3 114 | 4.2% | 2 736 | **+112** |
| E2a | Under-deck CP cable trays | 0 | **0** | 0 | 0.0% | 21 667 | **+21 667** |
| E2b | Cathode threaded rods (`HGS A4`) | 0 | **0** | 0 | 0.0% | 2 743 | **+2 743** |
| E3 | Signs, cabinets & box interior | 600 | 900 | 1 300 | 1.4% | 1 400 | **+500** |
| **TOT** | **Total (≥ M8)** | **59 040** | **62 278** | **66 244** | **100.0%** | **87 300** | **+25 022** |

**Formal Lean 4 results for 24 January 1995 ([proof/OlandsbronBolts.lean](proof/OlandsbronBolts.lean)):**
- **Unconditional photo-only (`4–6` bolts/post):** `52 190 ≤ totalBolts ≤ 73 224`; *NileCity* off by **>101×** (`nilecity_1995_refuted_unconditional`); `~20 000` off by **>2.6×** (`blog_20k_1995_refuted_unconditional`); railings strictly **>75%** (`railings_1995_three_quarters`).
- **Under `583:2S-bx` (`5` bolts/post):** `59 040 ≤ totalBolts ≤ 66 244` (midpoint `62 642 ± 3 602`, **±5.8%**; base `62 278`); *NileCity* off by **>112×** (`nilecity_1995_refuted`).
- **Strict growth (`bridge_gained_bolts_1995_to_2026_same_bpp` / `..._1995_to_2026`):** Ölandsbron strictly gained at least `12 924` (same unknown `boltsPerPost`) / `13 054` (at `5`/post) / `+25 022` (base) ≥ M8 fasteners plus `~7 000` `< M8` CP conduit clips between 1995 and 2026.

---

## 6. 2026 Summary Table & Uncertainty Budget (Exact Model Integers, `5`/post std)

| Code | Subsystem | Low | Base | High | Share (Base) | Half-Spread (`(H−L)/2`) |
|---|---|---:|---:|---:|---:|---:|
| A1 | Railing — post fasteners (`5`/post std, `1.756 m` c/c) | 34 250 | 34 580 | 34 900 | 39.6% | ±325 |
| A2 | Railing — splices (`14`/splice exact, 18 segments/side) | 16 646 | 17 150 | 17 640 | 19.6% | ±497 |
| A3 | Railing — footplates (0 vs. `2 500 m` 03–05) | 0 | 0 | 5 696 | 0.0% | **±2 848** |
| B | Lighting (`344–350` one-piece bent poles, 35 m c/c) | 2 408 | 2 784 | 3 500 | 3.2% | ±546 |
| C | Bearings (`310–340` units) | 2 480 | 3 100 | 4 080 | 3.6% | ±800 |
| D | Expansion joints (`19` Maurer) | 760 | 1 140 | 1 710 | 1.3% | ±475 |
| E1 | Drainage (`330–360` stainless downspouts × `8` bolts) | 1 980 | 2 736 | 3 240 | 3.1% | ±630 |
| E2a | Under-deck cable trays (`9.6–12.1 km`, 4-bolt brackets) | 17 334 | 21 667 | 21 927 | 24.8% | **±2 296.5** |
| E2b | Cathode threaded rods (`HGS A4`, `9.6 km` CP) | 2 540 | 2 743 | 3 200 | 3.1% | ±330 |
| E3 | Signs (`6` VMS + `4` fixed), `6` rectifiers & box interior | 900 | 1 400 | 1 900 | 1.6% | ±500 |
| **TOT** | **Total (≥ M8 structural & equipment)** | **79 298** | **87 300** | **97 793** | **100.0%** | **±9 247.5 (±10.4%)** |

### What Drives the Remaining ±10.4% Spread (2026)
Two bounded unknowns account for **55.6% of the remaining uncertainty** (`5 144.5 / 9 247.5`):
1. **2003–2005 replaced edge beams (`±2 848`):** Whether the `2 500 m` replaced in 2003–2005 reused cast-in pockets (`0`) or switched to 4-bolt footplates (`+5 696`). Confirming cast-in drops 2026 uncertainty to **±7.5%** (`79 298–92 097`, proved in `total_bolts_if_all_cast_in`).
2. **Cable-tray continuity across 2003–2005 edge beams (`±2 296.5`):** Whether the continuous under-deck cable tray runs along both sides of those `2 500 m` non-CP edge beams (`12.1 km`, as proved across the non-CP high bridge in May 2015) or stops on one/both sides (`9.6 km`). Confirming both cast-in and full-bridge tray (`≥ 21 600` bolts) drops 2026 uncertainty to **±4.9%** (`83 564–92 097`, proved in `total_bolts_if_cast_in_and_full_tray`).

Every other subsystem combined (`A1`, `A2`, `B`, `C`, `D`, `E1`, `E2b`, `E3`) contributes only `±4 103` total across 8 independent terms.

---

## 7. Refutation of Common Figures

1. **Why *NileCity's* `7 428 954` is impossible:** Spread across `6 072 m`, it requires **1 223 bolts per linear meter** of bridge — **~119×** higher than the 1995 bridge (`62 278`, strictly >101× even unconditionally and >112× at `5`/post) and **~85×** higher than the 2026 bridge (`87 300`, strictly >70× unconditionally and >75× at `5`/post). Even a riveted steel truss bridge rarely exceeds a few hundred fasteners per meter; Ölandsbron's entire superstructure is monolithic cast-in-place concrete.
2. **Why the folklore claim *"Vägverket / Trafikverket says ~20 000"* fails:**
   - **Citogenesis with no primary source:** Direct search of `trafikverket.se`, DiVA, and Swedish press archives shows no primary publication, technical report, or named Vägverket/Trafikverket bridge engineer has ever published `20 000`. The number circulates solely across secondary Swedish trivia blogs, forums, and 50th-anniversary listicles (`mittoland.se`, `husbilsresa.se`, `hur.se`, `swedishnomad.com`, `kopingsvik.info`, `fragbite.se`) — some attributing it retroactively to *Vägverket*, others to *Trafikverket*, with zero source or calculation. When Trafikverket press officer **Felicia Danielsson** was actually asked around the 50th anniversary (2022), she did not cite `20 000`; she gave the strict workshop-taxonomy answer (*zero* unthreaded *bultar*, since the bridge uses threaded *skruvar*).
   - **Fails simple arithmetic in both 1995 and 2026:** The 4 directly photographed post-to-rail fasteners alone (`6 850 × 4 = 27 400`) exceed `20 000` before adding the hidden top-rail bolt (`~34 580`), longitudinal splices (`~17 150`), lighting poles (`~2 784`), bearings (`~3 100`), drainage clamps (`~2 736`), or 2009–2019 cable trays (`~21 667`).

---

## 8. Path to ±5% Precision & Status of Official Records

*(The 1995 count is already at **±5.8%** under `583:2S-bx`.)* Closing the remaining **±10.4%** on the 2026 bridge (and confirming the 1972 hidden top-rail bolt and 1972 joint details) requires official as-built drawings and BaTMan records for **Bro 8-200-1**:
1. **2003–2005 edge-beam as-built drawings** (*relationsritning*, `2 500 m`) → locks `A3` (`±2 848` → `0`, immediately dropping 2026 total uncertainty to **±7.5%** per `total_bolts_if_all_cast_in`).
2. **2009–2011 and 2016–2019 cathodic-protection as-built records** (*relationshandling* / `OTBbu Bro 8-200-1`) → locks total cable-tray run length (`E2a`, `±2 296.5` → `±300`), bringing the 2026 estimate below **±5%** (`total_bolts_if_cast_in_and_full_tray`: **±4.9%**).
3. **1972 railing & bearing/joint drawings** → confirms `boltsPerPost = 5` directly on the 1972 3-rail design and reconciles Vägverket's `310` bearings vs. RISE's `340` *upplagsanordningar*.

**Status:** A formal *offentlighetsprincipen* request for these exact `Bro 8-200-1` documents has **already been filed with Trafikverket** — please do not submit duplicate requests. The model and Lean 4 proof will be updated as soon as the records are delivered.

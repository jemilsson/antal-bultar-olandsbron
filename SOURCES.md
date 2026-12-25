# Sources & Provenance Manifest

Large binary source files (DiVA PDFs, full-resolution archival prints, and non-CC photography) are kept in a gitignored `sources/` directory during analysis so that this public repository stays lightweight and respects upstream copyright. Every upstream URL, author, and license is cataloged below, and **12 CC-licensed measurement crops** derived from Wikimedia Commons originals are tracked directly in [evidence/](evidence/).

---

## 1. Engineering Reports & Technical Documents (`sources/docs/`, gitignored)

| Local Working File | Upstream Source | Author / Institution & Year | Verified Facts Extracted |
|---|---|---|---|
| `diva_373297.pdf` | [diva2:373297](https://www.diva-portal.org/smash/get/diva2:373297/FULLTEXT01.pdf) | Ted Svensson, Linköpings universitet (2010), `LiU-ITN-TEK-G--10/079--SE`. Cites Vägverket *Bro H200* (2004), *OTBbu Bro 8-200-1* (2009), NCC *Arbetsberedningar* (2009) | Exact span split (`801 m / 23` + `910 m / 8` + `4 361 m / 124` = `6 072 m / 155 spans / 156 supports`, p. 3); **260 movable + 50 fixed = 310 bearings** (p. 3); **35 m lighting pole spacing** on cast corbels (p. 4); cast-in railing posts (Figur 3 cross-section of `0.35 × 0.60 m` edge beam, p. 4); no CP on 2002–2005 `~2 300 m` replaced edge beams until ~30 years later (p. 5); databus `XLPE/LFSZH 1×1 mm²` & power `EKLK 5×2.5 mm²` on under-deck cable tray (pp. 28, 39); **Bilaga 2 BOM**: `Ahlsell HGS A4` stainless threaded cathode rods + `M6M A4` hex nuts + `Klauke` lugs + `Storel Nautic IP65` junction boxes + `6` rectifier cabinets (p. 11) |
| `diva_2051441.pdf` | [diva2:2051441](https://www.diva-portal.org/smash/get/diva2:2051441/FULLTEXT01.pdf) | RISE Research Institutes of Sweden, Rapport `P119184` (2025/2026) | `19` expansion joints; **340** support assemblies (*upplagsanordningar*); complete 6-phase repair timeline (pp. 58–59): 1990–94 (112 low-bridge piers), 1997–2000 (high-bridge piers), 2003–05 (`19` expansion joints, `8` pendulum bearings, `2 500 m` edge beam), 2009–11 (`7 800 m` edge beam repaired with CP, `40` joint bearings replaced), 2016–19 (`1 800 m` high-bridge edge beams, `210` remaining movable bearings), 2025–29 (main/cross beams + stainless downspout & clamp replacements across spans 1–24, 32–155). *(Note: p. 58 misprints the 910 m high bridge as `901 m`.)* |
| `diva_1480023.pdf` | [diva2:1480023](https://www.diva-portal.org/smash/get/diva2:1480023/FULLTEXT01.pdf) | Byggingenjör examensarbete, *Reparationer av Ölandsbron* (citing BaTMan & Bolin m.fl. 1997) | Confirms 1990–1995 concrete pier-shell repairs (p. 25) and 1995 paint-only lane restriping to 4 lanes (p. 12) |
| `diva_431869.pdf` | [diva2:431869](https://www.diva-portal.org/smash/get/diva2:431869/FULLTEXT01.pdf) | Fredrik Carlsson (LTH) & Raid Karoumi (KTH), **`TRITA-BKN Rapport 127`** (`ISRN KTH/BKN/R-127-SE`, Nov 2008, commissioned by Vägverket) | Exact low-bridge span length **`35.121 m`** (Appendix G, p. 92), total bridge width **`13.43 m`** incl. edge beams (Section 2.2), and Svinö traffic camera (Appendix J) |
| `diva_1363814.pdf` | [diva2:1363814](https://www.diva-portal.org/smash/get/diva2:1363814/FULLTEXT01.pdf) | Vägverket / Trafikverket publikation **`2009:126`** (Ramböll evaluation) | Variable speed-limit trial started 2003, evaluated 2008; Figur 1 schematic (pp. 6 & 9): exact count of **6 variable speed signs (VMS)** (3 pairs) + **4 fixed `90` signs** (2 pairs) on Ölandsbron, plus 2 inductive-loop detector stations and 1 Öland radar detector |
| `fmk_Manual-FMK-WB-12-FP-P-18-2015.pdf` | [FMK Manual (2015)](https://fmktrafik.se/wp-content/uploads/2025/01/Manual-FMK-WB-12-FP-P-18-2015.pdf) | FMK Trafikprodukter AB (2015), citing Vägverket standard drawings `583:2S-bx`, `583:2S-cb`, `583:2S-bä` | Official assembly drawing (Figur 2, Figur 3, Section A-A) for the 2015 2-rail `FMK-WB1.8` system: shows the `UNP 120` top rail attaching via **1 × `M6S 20×110`** bolt through an internal welded lug (*fästöra*) and `4`-bolt splice plate underneath every `UNP 120` top-rail joint *(used as our `5`/post standard-drawing hypothesis alongside unconditional photo-only `4–6`/post Lean theorems)* |
| `layher-2025/` | [Layher / NCC 2025 article](https://layher.se/reparation-av-olandsbron-stoppar-korrosion/) | Layher AB / NCC (2025/2026) | Direct 1-meter-away photos underneath Span 49 ([Olandsbron_HA-artikel4.webp](https://layher.se/app/uploads/2026/06/Olandsbron_HA-artikel4.webp)): proves **4-bolt transverse brackets** on the under-deck cable tray, confirms `HGS A4` cathode studs beside the tray, shows clean concrete between girders, and close-up of Pier 49 pot bearing |

*Note:* During web research, an unverified search snippet pointed to `diva2:1222476` as a roller-bearing report; direct download revealed it was an unrelated sports-coaching thesis and it was discarded.

### Referenced Web Standards & Contractor Specs
- **FMK Trafikprodukter (`FMK-WB1.8`):** [Manual PDF](https://fmktrafik.se/wp-content/uploads/2025/01/Manual-FMK-WB-12-FP-P-18-2015.pdf) — standard `1.8 m` post spacing, `10.8 / 9.0 / 7.2 / 5.4 m` top-rail lengths, `M16`/`M20` fastener grades, `UNP 120` top rail.
- **W-Tech:** [w-tech.se](https://www.w-tech.se) — identifies all **19** expansion joints on `Bro 8-200-1` as **Maurer D180–D360**.
- **SBUF / Elinstallatören / Smart Belysning:** [sbuf.se](https://www.sbuf.se) — **412 LED fixtures** replaced in 2013 during the adaptive lighting upgrade (*Nytt Ljus*; covers the 344–350 bridge poles plus approaches).
- **Trafikverket (`trafikverket.se`) & Folklore `"~20 000"` provenance audit:** Direct search of [trafikverket.se](https://www.trafikverket.se), DiVA, and Swedish press archives confirmed neither Vägverket nor Trafikverket has ever published a `"20 000 bolts"` estimate. The figure is circular folklore across secondary trivia sites (`mittoland.se`, `husbilsresa.se` *"Ölandsbron 50 år"*, `hur.se` Dec 2022, `swedishnomad.com`, `kopingsvik.info`, `fragbite.se`) with zero primary citation. When Trafikverket press officer **Felicia Danielsson** answered the question around the bridge's 50th anniversary (2022), she replied via strict Swedish mechanical taxonomy (*zero* unthreaded *bultar*, since the bridge uses threaded *skruvar*).

---

## 2. Wikimedia Commons Photographs (`sources/photos/wikimedia/`, gitignored)

All fetched from [Category:Öland bridge](https://commons.wikimedia.org/wiki/Category:%C3%96land_bridge) via the Wikimedia Commons API.

| File Page & Author | License | Date (EXIF) | Resolution | Key Measurement / Finding |
|---|---|---|---|---|
| [File:Ölandsbron 05.jpg](https://commons.wikimedia.org/wiki/File:%C3%96landsbron_05.jpg) — Bernt Fransson, Lindås | [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) | 2020-02-03 | `5720 × 3813` (22 MP) | Sunlit underside & railing: exact **14 bolts/splice** (`6` W-beam + `4` middle + `4` top), `4`-bay (`7.2 m`) closure + `6`-bay (`10.8 m`) main runs, `2` W-beam + `2` middle visible bolts/post, cable tray brackets every `3.512 m`, hanging `HGS A4` cathode studs, exact **8 bolts/downspout** (`2 + 2 + 4`), white CP conduit + boxes |
| [File:Ölandsbron 04.jpg](https://commons.wikimedia.org/wiki/File:%C3%96landsbron_04.jpg) — Bernt Fransson, Lindås | [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) | 2020-02-03 | `5611 × 3741` (21 MP) | Post-2016–2019 high-bridge view: proves **exterior under-overhang cable tray continues across the high bridge**, shows newly added **Y-shaped stainless downspouts** on high-bridge piers, and confirms **one-piece L-bent lighting poles** |
| [File:Ölandsbron 06.jpg](https://commons.wikimedia.org/wiki/File:%C3%96landsbron_06.jpg) — Bernt Fransson, Lindås | [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) | 2021-05-21 | `5640 × 3393` (19 MP) | North-side Svinö underside: confirms continuous under-deck cable tray with **2-post (`3.512 m`) bracket spacing on the north side**, expansion-joint twin downspouts, and `Storel` boxes every 7 bays (`~12.3 m`) |
| [File:00 2674 Öland bridge - Schweden.jpg](https://commons.wikimedia.org/wiki/File:00_2674_%C3%96land_bridge_-_Schweden.jpg) — W. Bulach | [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) | 2015-05-29 | `4500 × 3000` (13.5 MP) | **Pre-2016–2019 high-bridge CP control photo**: proves the exterior cable tray ALREADY ran continuously across the high bridge in May 2015 (before high-bridge CP), proves the high bridge had **no exterior Y-downspouts** before 2016–2019, and shows high-bridge weather mast & one-piece bent poles |
| [File:Sicht von der Ölandbrücke.JPG](https://commons.wikimedia.org/wiki/File:Sicht_von_der_%C3%96landbr%C3%BCcke.JPG) — G. Steiger | [CC0 1.0](https://creativecommons.org/publicdomain/zero/1.0/) | 2010-07-13 | `2880 × 2160` | Road-side railing close-up: cast-in round posts (`0` footplate bolts), 3 horizontal rails, front view of post bolts (`2` mid + `2` W) and splices |
| [File:Ölandsbron underifrån.jpg](https://commons.wikimedia.org/wiki/File:%C3%96landsbron_underifr%C3%A5n.jpg) — Gyfjonas | [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/) | 2013-08-05 | `2818 × 1977` | High-bridge underside between two lighting poles: **exactly 20 railing bays** per pole interval and **exact 6-bay splice spacing** (`bays 4–5, 10–11, 16–17`) |
| [File:Ölandsbron augusti 2018.jpg](https://commons.wikimedia.org/wiki/File:%C3%96landsbron_augusti_2018.jpg) — Håkan Dahlström | [CC BY 2.0](https://creativecommons.org/licenses/by/2.0/) | 2018-08-31 | `4896 × 2754` | High-bridge `130 m` spans (`11` pole intervals / `390 m` = `35.45 m`) + low-bridge `1` pole pair per pier (`~35.1 m`) |
| [File:Olandsbron vagbana.jpg](https://commons.wikimedia.org/wiki/File:Olandsbron_vagbana.jpg) — Tallium (sv.wikipedia) | [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/) | 2006-07-19 | `2816 × 2112` | Full deck cross-section: 4 lanes, no median guardrail, opposite single-arm lighting poles on both sides |
| [File:Ölandsbron 03.jpg](https://commons.wikimedia.org/wiki/File:%C3%96landsbron_03.jpg) — Bernt Fransson, Lindås | [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) | 2020-02-03 | `5646 × 3764` | Additional low-bridge underside and pier-spacing context |

---

## 3. Flickr 2022–2026 Photographs (`sources/photos/flickr/`, gitignored)

Fetched from Flickr's public tag feed (`tags=ölandsbron`).

| Local Working File | Upstream URL | Date Taken | Key Measurement / Finding |
|---|---|---|---|
| `fl_2026_bro.jpg` | [Flickr 55583523635](https://live.staticflickr.com/65535/55583523635_61edb55cb9_b.jpg) | 2026-10-11 | Low bridge (Öland side) as of Oct 2026: confirms **same 3-rail design**, `1` pole pair per pier, **20 railing bays per span**, and twin bearings on every pier |
| `fl_2026_driving.jpg` | [Flickr 55493167656](https://live.staticflickr.com/65535/55493167656_bc28fbe9ba_b.jpg) | 2026-08-23 | Öland abutment transition (Aug 2026): approach I-beam posts transitioning seamlessly into the 3-rail concrete bridge edge beam; one-piece bent poles & side-post VMS sign |
| `fl_2022_columnas.jpg` | [Flickr 51893043458](https://live.staticflickr.com/65535/51893043458_4493e7a5cb_b.jpg) | 2022-02-19 | Sunlit low-bridge underside: **2 bearings per pier**, steel bearing box geometry, pier drainage pipe, and under-cantilever cable tray |
| `fl_2023_trafik.jpg` | [Flickr 53259423182](https://live.staticflickr.com/65535/53259423182_a0fc480e02_b.jpg) | 2023-10-15 | High bridge with ~13 m tour bus for scale (`~2.7×` bus length ≈ `35 m` between poles) and regular high-bridge drain drops |

---

## 4. Kalmar Läns Museum 1972 Construction Archive (`sources/photos/archive-1972/`, gitignored)

Discovered via Sweden's K-samsök / SOCH API (`https://kulturarvsdata.se/ksamsok/api`, 504 Ölandsbron records) and fetched from DigitaltMuseum (`ems.dimu.org`).

| Local Working File | Upstream URL | Description | Key Finding |
|---|---|---|---|
| `klm_bult_belysning.jpg` | [DiMu 032waWFUBVst](https://ems.dimu.org/image/032waWFUBVst?dimension=2000x2000) | *Montering av belysning på Ölandsbron* (1972) | Skånska Cementgjuteriet workers tightening heavy hex bolts on a light-pole circular base flange — confirms **4-bolt flange mounting** per pole |
| `klm_belysning2.jpg` | [DiMu 022waWFUBVsv](https://ems.dimu.org/image/022waWFUBVsv?dimension=2000x2000) | *Montering av belysning på Ölandsbron* (1972) | Companion angle showing hand-hole pocket underneath the light-pole flange |
| `klm_racke_walk1..3.jpg` | [022yiVGYjJLa](https://ems.dimu.org/image/022yiVGYjJLa?dimension=2000x2000), [022yiVGYjJGG](https://ems.dimu.org/image/022yiVGYjJGG?dimension=2000x2000), [032yiVGYjJQy](https://ems.dimu.org/image/032yiVGYjJQy?dimension=2000x2000) | *När räckena kommit upp visades bron för allmänheten* (1972) | Confirms the same 3-rail cast-in railing (with 6-bolt W-beam splice) has been unchanged from 1972 through 2026 |
| `klm_racke_montering.jpg` | [DiMu 032yiVGYidT9](https://ems.dimu.org/image/032yiVGYidT9?dimension=2000x2000) | *De sista arbetena; lyktstolpar och räcke sätts upp* (1972) | Full bridge deck during final railing & lighting installation |
| `klm_boxgirder_1.jpg` | [DiMu 032waWFXBVZS](https://ems.dimu.org/image/032waWFXBVZS?dimension=2000x2000) | *Kontroll av fyrljus inne i högbrodelen under körbanan* | Deck-level view of modular expansion joint, sliding railing splice, UNP top-rail profile, and steel road-deck access hatch |
| `klm_boxgirder_2.jpg` | [DiMu 022waWFXBVdj](https://ems.dimu.org/image/022waWFXBVdj?dimension=2000x2000) | *Kontroll av fyrljus inne i högbrodelen under körbanan* | Interior of `910 m` high-bridge hollow box girder showing wall-mounted steel cable ladder, electrical boxes, and navigation-beacon mount |
| `klm_svets.jpg` | [DiMu 022ykVMumo8C](https://ems.dimu.org/image/022ykVMumo8C?dimension=2000x2000) | *Svetsningsarbete vid byggandet av Ölandsbron* | Torch cutting / steel fabrication on site |

---

## 5. Tracked Measurement Grids & Ultra-Zoom Crops (`evidence/`)

Twelve CC-licensed crops derived from the Wikimedia Commons originals above are tracked directly in [evidence/](evidence/):

- `evidence/ob05_ultra_splice1.jpg`, `evidence/ob05_ultra_posts.jpg`, `evidence/ob05_ultra_tray.jpg`, `evidence/ob05_pier_drain.jpg`, `evidence/ob05_drain_clamps.jpg` — cropped from [File:Ölandsbron 05.jpg](https://commons.wikimedia.org/wiki/File:%C3%96landsbron_05.jpg) by Bernt Fransson, Lindås ([CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/)).
- `evidence/ob04_high_2020.jpg` — cropped from [File:Ölandsbron 04.jpg](https://commons.wikimedia.org/wiki/File:%C3%96landsbron_04.jpg) by Bernt Fransson, Lindås ([CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/)).
- `evidence/ob2674_high_2015.jpg` — cropped from [File:00 2674 Öland bridge - Schweden.jpg](https://commons.wikimedia.org/wiki/File:00_2674_%C3%96land_bridge_-_Schweden.jpg) by W. Bulach ([CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/)).
- `evidence/ultra_post.jpg`, `evidence/ultra_splice.jpg` — cropped from [File:Sicht von der Ölandbrücke.JPG](https://commons.wikimedia.org/wiki/File:Sicht_von_der_%C3%96landbr%C3%BCcke.JPG) by G. Steiger ([CC0 1.0](https://creativecommons.org/publicdomain/zero/1.0/)).
- `evidence/underifran_grid.jpg` — cropped from [File:Ölandsbron underifrån.jpg](https://commons.wikimedia.org/wiki/File:%C3%96landsbron_underifr%C3%A5n.jpg) by Gyfjonas ([CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/)).
- `evidence/ob_2018_spans.jpg`, `evidence/ob_2018_low_R.jpg` — cropped from [File:Ölandsbron augusti 2018.jpg](https://commons.wikimedia.org/wiki/File:%C3%96landsbron_augusti_2018.jpg) by Håkan Dahlström ([CC BY 2.0](https://creativecommons.org/licenses/by/2.0/)).

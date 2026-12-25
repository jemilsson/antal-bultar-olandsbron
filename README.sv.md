# *Antal Bultar i Ölandsbron*-problemet

**[English (README.md)](README.md)** | **Svenska**

---

Mänskligheten byggde avancerad AI, interaktiva bevisassistenter och högupplösta digitala arkiv för att lösa millennieproblemen: Riemannhypotesen, P kontra NP, Yang–Mills-existens och massgap samt Navier–Stokes ekvationer.

Vi har i stället valt att lösa ett äldre och för Sverige mer brådskande öppet problem:

> ***Antal Bultar i Ölandsbron*-problemet** (*"Hur många bultar finns det i Ölandsbron?"*)  
> Bestäm det totala antalet $`B(t)`$ konstruktions- och utrustningsfästelement (≥ M8) på Ölandsbron (`Bro 8-200-1`, `6 072 m`, invigd 30 september 1972) vid tidpunkt $`t`$, och avgör de två historiska förmodandena i den svenska litteraturen.

Det här repot kombinerar **svenska brotekniska primärrapporter** (Vägverket, RISE, KTH, LiU), **byggfoton från 1972**, **fotoforensik i 22 megapixel (bult för bult)** (2006–2026), en **reproducerbar heltalsmodell i Python** och ett **maskinverifierat formellt bevis i Lean 4** (24 axiomkontrollerade satser, noll `sorry`, strikt tillåtelselista för standardaxiom) för både **24 januari 1995** och **2026**.

---

## 1. Formell problemformulering och historiska förmodanden

Låt $`B(t) \in \mathbb{N}`$ beteckna det totala antalet permanenta mekaniska fästelement (≥ M8 bultar, skruvar, ankarskruvar och bärande gängstänger) monterade på `Bro 8-200-1` vid år $`t`$ (exklusive betongarmering, spännkabelkilar, tillfälliga hängställningar och interna elektronikskruvar). Två historiska påståenden dominerar litteraturen:

**Förmodande I (*NileCity-förmodandet*, 24 januari 1995):** Sändes i SVT1 i *NileCity 105,6*, avsnitt 2 (Killinggänget — Rude Boy Stig från Glömminge och Bad Boy Rune från Byxelkrok):

```math
B(1995) = 7\,428\,954
```

**Förmodande II (*20 000-folkloren*, ca 2000-talet–2022):** Cirkulerar brett på svenska triviasajter, forum och 50-årsartiklar (`mittoland.se`, `husbilsresa.se`, `hur.se`, `swedishnomad.com`, `kopingsvik.info`), omväxlande tillskrivet *Vägverket* eller *Trafikverket* utan primärkälla:

```math
B(t) \approx 20\,000
```

*(Anmärkning om verkstadsterminologi och hermeneutik: När frågan ställdes kring Ölandsbrons 50-årsjubileum 2022 rundade Trafikverkets presskommunikatör Felicia Danielsson räkneproblemet genom strikt svensk verkstadsnorm (SIS) — bron har noll ogängade **bultar**, eftersom fästelementen är gängade **skruvar**. Även om invändningen är formellt korrekt i verkstadsterminologi framstår det som filologiskt orimligt att Rude Boy Stig från Glömminge avsåg ogängade sprintbultar; i vardagssvenska kallas sexkantsskruv ≥ M8 regelmässigt för **bultar**. Vi räknar därför samtliga konstruktions- och utrustningsfästelement ≥ M8 och redovisar strikta ogängade bultar separat.)*

---

## 2. Huvudresultat (maskinverifierade i Lean 4)

Under samtliga empiriskt dokumenterade tekniska randvillkor i [CASE.md](CASE.md) och [SOURCES.md](SOURCES.md) maskinverifierar [proof/OlandsbronBolts.lean](proof/OlandsbronBolts.lean) fyra huvudsatser — både **ovillkorligt** utifrån direkt synliga fotoräkningar ($`4 \le \text{skruvar/ståndare} \le 6`$) och under Vägverkets standardritning `583:2S-bx` för toppföljaren `UNP 120` ($`\text{skruvar/ståndare} = 5`$):

**Sats I (Epok 1995 — *NileCity*-sändningskvällen, ±5,8 % enligt `583:2S-bx`):**

```math
59\,040 \le B(1995) \le 66\,244 \qquad (\text{Bas: } 62\,278,\;\text{mittpunkt } 62\,642 \pm 3\,602)
```

Ovillkorligt (enbart foton, $`4 \le \text{skruvar/ståndare} \le 6`$ utan antagande om dold toppföljarskruv): $`52\,190 \le B(1995) \le 73\,224`$.

**Sats II (Epok 2026 — Nuvarande bro, ±10,4 % enligt `583:2S-bx`):**

```math
79\,298 \le B(2026) \le 97\,793 \qquad (\text{Bas: } 87\,300,\;\text{mittpunkt } 88\,545{,}5 \pm 9\,247{,}5)
```

Ovillkorligt (enbart foton, $`4 \le \text{skruvar/ståndare} \le 6`$): $`72\,448 \le B(2026) \le 104\,773`$. Under `5` skruvar/ståndare och ingjutna ståndare i 2003–2005 års utbytta kantbalkar (`footplateBolts = 0`) gäller $`79\,298 \le B(2026) \le 92\,097`$ (**±7,5 %**); under villkoret att kabelstegen dessutom löper längs hela bron (`cableTrayBolts ≥ 21 600`, ~12,0 km) gäller $`83\,564 \le B(2026) \le 92\,097`$ (**±4,9 %**).

**Sats III (Motbevis av Förmodande I och II — både ovillkorligt och enligt `583:2S-bx`):**

```math
\begin{aligned}
112 \cdot B(1995) &< 7\,428\,954, & 75 \cdot B(2026) &< 7\,428\,954 \qquad (\text{std } 5/\text{ståndare}) \\
101 \cdot B(1995) &< 7\,428\,954, & 70 \cdot B(2026) &< 7\,428\,954 \qquad (\text{enbart foton } 4\text{--}6) \\
2{,}95 \cdot 20\,000 &< B(1995), & 3{,}95 \cdot 20\,000 &< B(2026) \qquad (\text{std } 5/\text{ståndare})
\end{aligned}
```

Även helt utan antagande om dold toppföljarskruv låg *NileCity* **>101× för högt** på sändningskvällen (**>112×** enligt `583:2S-bx`) och **>70×** idag (**>75×** enligt `583:2S-bx`). 20 000-folkloren ligger **>2,6× för lågt** ovillkorligt 1995 (**>2,95×** vid 5/ståndare) och **>3,6× för lågt** idag (**>3,95×** vid 5/ståndare).

**Sats IV (Strikt ökning av antalet bultar, 1995 → 2026):**

```math
B(2026) - B(1995) \ge 13\,054 \qquad (\text{Bas: } +25\,022\;\text{fästelement } \ge \text{M8})
```

Även utan att låsa om ståndarna har 4, 5 eller 6 skruvar (enbart att 1972 års räcke hade samma ståndarinfästning 1995 som 2026) gäller $`B(2026) - B(1995) \ge 12\,924`$.

### Sammanfattande dom

| Definition / påstående | Antal | Status |
|---|---:|---|
| **Epok 2026 — Samtliga ≥ M8 konstruktions- & utrustningsfästelement** | **87 300** *(modell: **79 298–97 793**, ±10,4 %)* | Nuvarande bro (`5`/ståndare std; enbart foton `4–6`: `72 448–104 773`) |
| **Epok 1995 (24 jan 1995) — När *NileCity* sändes (≥ M8)** | **62 278** *(modell: **59 040–66 244**, **±5,8 %**)* | Före katodiskt skydd (`5`/ståndare std; enbart foton `4–6`: `52 190–73 224`) |
| **Epok 2026 — Inklusive < M8 klamrar för katodiskt skydd** | **~94 300** *(intervall: 84 300–108 800)* | Lägger till ~7 000 (`5 000–11 000`) små klamrar längs `7,8–9,6 km` KS-kantbalk (`0` år 1995) |
| **Strikt svensk verkstads-*bult*** (ogängad sprint) | **~0–500** | Stämmer med Felicia Danielssons terminologiska svar 2022 (*skruv* vs. *bult*) |
| **Förmodande II — Folkloren *"~20 000"*** (bloggar utan källhänvisning) | *"~20 000"* | **Motbevisat (>3,6× för lågt idag även ovillkorligt; >2,6× 1995).** Publiceras ej av Trafikverket. |
| **Förmodande I — *NileCity 105,6* (24 jan 1995)** | *7 428 954* | **Motbevisat (>101× för högt ovillkorligt sändningskvällen; >112× vid 5/ståndare).** Kräver `1 223` bultar/m. |

---

## 3. Pedagogisk genomgång: Hur räknar man bultarna på en 6 km bro?

Man behöver inte gå sex kilometer med räkneverk. Ölandsbron är en repetitiv betongkonstruktion som styrs av ett fåtal tekniska ritningar. Hela antalet följer ur fem tydliga steg:

### Steg 1 — Varför en betongbro ändå har tiotusentals skruvar och bultar
Ölandsbron (`Bro 8-200-1`) har **noll bärande stålspann**: dess `6 072 m` består av `801 m` västra lågbron (23 spann), `910 m` högbro i lådbalk (8 spann) och `4 361 m` östra lågbron (124 spann) — totalt **155 spann** och **156 stöd** i platsgjuten armerad och förspänd betong (`diva2:373297`, s. 3).

Eftersom bron har 4 körfält **utan mitträcke** sitter fästelementen i stålutrustningen som bultas fast i betongen: **två yttre broräcken** ($`L_{\text{räcke}} = 2 \times 6\,072\text{ m} = 12\,144\text{ m}`$), **belysningsstolpar**, **brolager**, **övergångskonstruktioner**, **rostfria stuprör** och **kabelstegar/katodanslutningar för katodiskt skydd**.

### Steg 2 — Exakt ståndarantal från brogeometrin
Tre oberoende mätningar låser ståndaravståndet $`s`$:

1. KTH:s tekniska rapport `TRITA-BKN Rapport 127` (Carlsson & Karoumi, 2008; `diva2:431869`, Bilaga G, s. 92) anger lågbrospannets exakta längd till $`L_{\text{spann}} = 35{,}121\text{ m}`$, vilket stämmer med Vägverkets `35 m` mellan belysningskonsolerna (`diva2:373297`, s. 4).
2. Direkt pixelräkning på både högbron ([underifran_grid.jpg](evidence/underifran_grid.jpg), 2013) och lågbron (okt 2026) visar **exakt 20 räckesfack mellan två på varandra följande belysningsstolpar**:

```math
s = \frac{35{,}121\text{ m}}{20} = 1{,}756\text{ m}, \qquad N_{\text{ståndare}} = \frac{12\,144\text{ m}}{1{,}756\text{ m}} \approx 6\,916 \quad (6\,850 \le N_{\text{ståndare}} \le 6\,980)
```

Hur många skruvar sitter vid varje ståndare? På 22 MP-foton ([ob05_ultra_posts.jpg](evidence/ob05_ultra_posts.jpg)) syns **4 skruvar/ståndare direkt**: **2 skruvar** på den nedre W-navföljaren och **2 skruvar** på mellanföljaren. Den nedåtvända toppföljaren (`UNP 120`) döljer sin infästning utifrån. I svenska standardbroräcken med samma `UNP 120`-toppföljare (Vägverket `583:2S-bx`, återgiven i FMK:s 2015 års manual för 2-följarräcke `Manual-FMK-WB-12-FP-P-18-2015.pdf`, Figur 2 & Sektion A–A) fästs profilen med **1 × `M6S 20×110`** genom ett invändigt svetsat fästöra. Eftersom FMK-manualen visar ett modernt 2-följarräcke på fyrkantsståndare snarare än Ölandsbrons 3-följarräcke på runda ståndare från 1972 behandlar vårt Lean-bevis **5 skruvar/ståndare** som standardritningshypotes och bevisar dessutom ovillkorliga fotobaserade gränser för **$4 \le \text{skruvar/ståndare} \le 6$**:

```math
A_1 = 5 \cdot N_{\text{ståndare}} \in [34\,250,\; 34\,900] \quad (\text{Bas: } 34\,580;\quad \text{enbart foton } 4\text{--}6\text{: } [27\,400,\; 41\,880])
```

*Notera:* Redan de 4 direkt fotograferade skruvarna per ståndare (`≥ 27 400`) slår 20 000-folkloren med mer än 1,37× innan man räknat en enda skarv, belysningsstolpe, brolager eller kabelstege.

### Steg 3 — Skarvarna räknade pixel för pixel (exakt 14 skruvar/skarv)
Räckesföljarna levereras i `10,8 m` (6-facks) huvudlängder med `7,2 m` (4-facks) passbitar vid de 19 övergångskonstruktionerna. På 22 MP-bilden [ob05_ultra_splice1.jpg](evidence/ob05_ultra_splice1.jpg) och [ultra_splice.jpg](evidence/ultra_splice.jpg) har varje längsskarv **6 skruvar i W-balken + 4 i mellanföljaren + 4 under toppföljaren = exakt 14 skruvar** (toppföljarens 4-bultsskarvplåt bekräftas även av `583:2S-bä`, Figur 3):

```math
A_2 = 14 \cdot N_{\text{skarvar}} \in [16\,646,\; 17\,640] \qquad (1\,189 \le N_{\text{skarvar}} \le 1\,260,\;\text{Bas: } 17\,150)
```

Samtidigt visar Vägverkets kantbalkssektion (`diva2:373297`, Figur 3, s. 4) samt foton från 1972 till 2026 att originalståndarna är **ingjutna direkt i betongen** (0 fotplatteskruvar), med ett övre säkerhetstillägg $`A_3 \le 5\,696`$ (`2 500 m / 1,756 m ≈ 1 424 ståndare × 4`) för de `2 500 m` kantbalk som byttes 2003–2005.

### Steg 4 — Belysning, brolager, fogar, avvattning och 2009–2019 års katodiska skydd
- **Belysning ($`B`$):** 344–350 (bas 348) bockade stålstolpar i ett stycke med `35 m` delning (noll skruvade armfästen, bekräftat i [ob04_high_2020.jpg](evidence/ob04_high_2020.jpg)), monterade med 4-bults cirkelfläns (1972 års arkivfoton från Kalmar läns museum) samt armaturfäste och lucka (`7–10` skruvar/stolpe → `2 408–3 500`, bas `2 784`).
- **Brolager ($`C`$) och övergångskonstruktioner ($`D`$):** `310–340` lager (260 rörliga + 50 fasta enligt Vägverket 2004; 340 *upplagsanordningar* enligt RISE Rapport `P119184` s. 58 — en definitions­skillnad som tillämpas symmetriskt på både 1995 och 2026) × `8–12` ankarbultar (`2 480–4 080`), plus 19 Maurer `D180–D360` övergångskonstruktioner × `40–90` skruvar (`760–1 710`, exklusive räckesskarvar som redan räknats i $`A_2`$).
- **Avvattning ($`E_1`$):** 22 MP-beskärningen [ob05_drain_clamps.jpg](evidence/ob05_drain_clamps.jpg) visar exakt **8 bultar per stuprör** (2 i tratten + 2 i horisontell klammer + 4 i dubbla vertikala pelarklamrar; intervall `6–9`) över 330–360 stuprör (bas 342 → `1 980–3 240`, bas `2 736`), inklusive 14 Y-formade högbrostuprör (7 pelare × 2 sidor) som tillkom 2016–2019.
- **Kabelstegar under brobanan ($`E_{2a}`$) och katodgängstänger ($`E_{2b}`$):** För att stoppa kloridkorrosion försågs `7 800 m` (2009–2011) och `1 800 m` (2016–2019) kantbalk med katodiskt skydd (KS). Foton från båda sidor ([Ölandsbron 05.jpg](https://commons.wikimedia.org/wiki/File:%C3%96landsbron_05.jpg), [Ölandsbron 06.jpg](https://commons.wikimedia.org/wiki/File:%C3%96landsbron_06.jpg)) samt närbilder från 1 meters håll under spann 49 (Layher 2025) visar **4-bultade tvärkonsoler vid varannan räckesståndare ($`2s = 3{,}5121\text{ m}`$)** plus **4 skarvskruvar per `6 m` stegsektion**:

```math
E_{2a}(L_{\text{stege}}) = 4 \cdot \frac{L_{\text{stege}}}{3{,}5121\text{ m}} + 4 \cdot \frac{L_{\text{stege}}}{6{,}0\text{ m}} \approx 1{,}8056 \cdot L_{\text{stege}}
```

Vår **före/efter-kontroll mellan maj 2015 och feb 2020** ([ob2674_high_2015.jpg](evidence/ob2674_high_2015.jpg) kontra [ob04_high_2020.jpg](evidence/ob04_high_2020.jpg)) bevisar dessutom att den yttre kabelstegen löpte kontinuerligt längs hela `910 m` högbro redan i maj 2015 *innan* högbron fick katodiskt skydd (för brons gemensamma databuss och matning), vilket ger $`L_{\text{stege}} \in [9\,600,\; 12\,144]\text{ m}`$ (`17 334–21 927` bultar, bas `21 667` vid `12 000 m`), medan syrafasta katodstänger `Ahlsell HGS A4` ($`E_{2b}`$) sitter strikt på de `9 600 m` KS-kantbalkarna (`2 540–3 200`).

### Steg 5 — Tillbakaspolning till 24 januari 1995
Varför är vårt intervall för **1995** (**±5,8 %** vid 5/ståndare) nästan dubbelt så snävt som för **2026** (**±10,4 %**)? RISE:s renoveringshistorik (`diva2:2051441`, s. 58) visar att den enda större åtgärden mellan 1972 och 24 januari 1995 var gjutning av betongskal kring 112 lågbropelare (1990–1994, noll permanenta bultar) samt målning till 4 körfält (1995, bara färg). Vid tillbakaspolning till sändningskvällen blir de två största moderna osäkerheterna exakt noll:

```math
A_3(1995) = 0, \qquad E_{2a}(1995) = 0, \qquad E_{2b}(1995) = 0
```

Dessutom saknades ännu de 14 Y-stuprören på högbron från 2016–2019 (`316–346` lågbrostuprör, bas `328` → `1 896–3 114`), variabla hastighetsskyltar (efter 2003) och 2009 års likriktarskåp — vilket gör att **broräckena ensamma stod för strikt >75 % av alla bultar på Ölandsbron 1995** även ovillkorligt (83,1 % i basfallet).

---

## 4. Bildbevis (CC-licensierade högupplösta beskärningar)

| 14-bultsskarv (6 W-balk + 4 mellan + 4 topp) | Ingjutna ståndare, kabelstege & `HGS A4`-katodstänger |
|---|---|
| ![14-bultsskarv på Ölandsbron](evidence/ob05_ultra_splice1.jpg) | ![Ståndare, kabelstege och katodstänger](evidence/ob05_ultra_posts.jpg) |
| Högbron maj 2015 (yttre stege *före* högbro-KS; inga Y-stuprör) | Högbron feb 2020 (yttre stege + nytillkomna Y-formade stuprör) |
| ![Högbron maj 2015](evidence/ob2674_high_2015.jpg) | ![Högbron feb 2020](evidence/ob04_high_2020.jpg) |

*Beskärningar ur [File:Ölandsbron 05.jpg](https://commons.wikimedia.org/wiki/File:%C3%96landsbron_05.jpg) och [File:Ölandsbron 04.jpg](https://commons.wikimedia.org/wiki/File:%C3%96landsbron_04.jpg) (21–22 MP, feb 2020, Bernt Fransson, Lindås, [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/)) samt [File:00 2674 Öland bridge - Schweden.jpg](https://commons.wikimedia.org/wiki/File:00_2674_%C3%96land_bridge_-_Schweden.jpg) (maj 2015, W. Bulach, [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/)). Se [evidence/](evidence/) och [SOURCES.md](SOURCES.md) för alla 12 mätbeskärningar (inklusive [ob05_drain_clamps.jpg](evidence/ob05_drain_clamps.jpg)) och fullständiga källangivelser.*

---

## 5. Fullständig delsystemuppdelning (≥ M8, exakta modellheltal)

### Epok 2026 (Nuvarande bro — enligt `583:2S-bx`, 5 skruvar/ståndare)

| Kod | Delsystem | Låg | Bas | Hög | Andel (Bas) |
|---|---|---:|---:|---:|---:|
| A1 | Broräcke — ståndarinfästningar (~6 916 ståndare × **5** std) | 34 250 | 34 580 | 34 900 | 39,6 % |
| A2 | Broräcke — längsskarvar (~1 225 × **14** exakt) | 16 646 | 17 150 | 17 640 | 19,6 % |
| A3 | Broräcke — fotplattor (ingjutna; hög medger `2 500 m` 2003–05) | 0 | 0 | 5 696 | 0,0 % |
| B | Belysning (`344–350` bockade stolpar i ett stycke, 4-bultsfläns) | 2 408 | 2 784 | 3 500 | 3,2 % |
| C | Brolager (`310–340` st, 2 per lågbropelare) | 2 480 | 3 100 | 4 080 | 3,6 % |
| D | Övergångskonstruktioner (`19` Maurer `D180–D360`) | 760 | 1 140 | 1 710 | 1,3 % |
| E1 | Avvattning (`330–360` rostfria stuprör × `8` bultar) | 1 980 | 2 736 | 3 240 | 3,1 % |
| E2a | Kabelstegar under brobanan (`9,6–12,1 km`, 4-bultskonsoler) | 17 334 | 21 667 | 21 927 | 24,8 % |
| E2b | Katodgängstänger (`Ahlsell HGS A4`, `9,6 km` KS) | 2 540 | 2 743 | 3 200 | 3,1 % |
| E3 | Skyltar (`6` VMS + `4` fasta), `6` likriktarskåp & lådbalk inuti | 900 | 1 400 | 1 900 | 1,6 % |
| **TOT** | **Totalt (≥ M8 konstruktion & utrustning)** | **79 298** | **87 300** | **97 793** | **100,0 %** |

*(Exakta oavrundade heltal som matchar [proof/OlandsbronBolts.lean](proof/OlandsbronBolts.lean) och [estimate.py](estimate.py) siffra för siffra; mittpunkt `88 545,5 ± 9 247,5` = **±10,4 %**. Ovillkorligt enbart foton `4–6` skruvar/ståndare: `72 448–104 773`.)*

### Epok 1995 (24 januari 1995 — *NileCity 105,6*-sändningen) kontra 2026

| Kod | Delsystem | 1995 Bas | 1995 Intervall | 2026 Bas | Tillkommet (`1995 → 2026`) |
|---|---|---:|---:|---:|---:|
| A1–A2 | Broräcken (`5`/ståndare std, `14`/skarv) | 51 730 | 50 896–52 540 | 51 730 | 0 *(oförändrat 1972–2026)* |
| A3 | Fotplattor | **0** | 0–0 | 0 *(0–5 696)* | 0 *(hög +5 696)* |
| B | Belysning (`344–350` bockade stolpar) | 2 784 | 2 408–3 500 | 2 784 | 0 |
| C | Brolager (`310–340` Vägverket/RISE-spann) | 3 100 | 2 480–4 080 | 3 100 | 0 *(258 utbytta 1-mot-1)* |
| D | Övergångskonstruktioner (`19` st) | 1 140 | 760–1 710 | 1 140 | 0 *(utbytta 2003–05)* |
| E1 | Avvattning (stuprör & klamrar) | 2 624 | 1 896–3 114 | 2 736 | **+112** *(+14 Y-stuprör på högbron)* |
| E2a | Kabelstegar under brobanan (KS) | **0** | 0–0 | 21 667 | **+21 667** *(2009–2019)* |
| E2b | Katodgängstänger (`HGS A4`) | **0** | 0–0 | 2 743 | **+2 743** *(2009–2019)* |
| E3 | Skyltar, skåp & högbrons lådbalk | 900 | 600–1 300 | 1 400 | **+500** *(6 VMS & 6 likriktare)* |
| **TOT** | **Totalt (≥ M8)** | **62 278** | **59 040–66 244** *(±5,8 %)* | **87 300** | **+25 022** *(+~7 000 < M8-klamrar)* |

*(Exakta oavrundade heltal som matchar [proof/OlandsbronBolts.lean](proof/OlandsbronBolts.lean) och [estimate.py](estimate.py); mittpunkt 1995 `62 642 ± 3 602` = **±5,8 %**. Ovillkorligt enbart foton `4–6` skruvar/ståndare: `52 190–73 224`.)*

---

## 6. Formell verifiering i Lean 4

Eftersom ingen seriös utredning av en radiokomedifråga från 1995 är komplett utan formella metoder kodar [proof/OlandsbronBolts.lean](proof/OlandsbronBolts.lean) varje empirisk gräns i två datastrukturer (`BridgeModel` för 2026 och `BridgeModel1995` för 24 jan 1995), ger konkreta konsistensvittnen (`baseModel.totalBolts = 87300` och `baseModel1995.totalBolts = 62278`) och verifierar 24 satser i [flake.nix](flake.nix) mot en **strikt tillåtelselista för standardaxiom** (noll `sorry`, noll varningar, noll egna axiom):

| Sats | Formellt påstående | Innebörd |
|---|---|---|
| `post_spacing_floor_mm` | `35121 / 20 = 1756` | `1 756 mm` (avkortat från `1 756,05 mm`) |
| `total_bolts_1995_bounds_unconditional` | `52190 ≤ m.totalBolts ≤ 73224` | Ovillkorliga fotogränsvärden (`4–6`/ståndare) 1995 |
| `total_bolts_1995_bounds` | `boltsPerPost = 5 → 59040 ≤ m.totalBolts ≤ 66244` | **±5,8 %** gränser för 24 jan 1995 |
| `nilecity_1995_refuted_unconditional` | `m.totalBolts * 101 < 7428954` | Förmodande I **>101×** för högt ovillkorligt (`>112×` vid 5/ståndare) |
| `blog_20k_1995_refuted_unconditional` | `13 * 20000 < 5 * m.totalBolts` | Förmodande II **>2,6×** för lågt ovillkorligt (`>2,95×` vid 5/ståndare) |
| `railings_1995_three_quarters` | `3 * m.totalBolts < 4 * m.railingBolts` | Broräcken strikt **>75 %** av alla bultar 1995 ovillkorligt |
| `total_bolts_bounds_unconditional` | `72448 ≤ m.totalBolts ≤ 104773` | Ovillkorliga fotogränsvärden (`4–6`/ståndare) 2026 |
| `total_bolts_bounds` | `boltsPerPost = 5 → 79298 ≤ m.totalBolts ≤ 97793` | **±10,4 %** gränser för 2026 enligt `583:2S-bx` |
| `total_bolts_if_all_cast_in` | `bpp = 5 ∧ foot = 0 → totalBolts ∈ [79298, 92097]` | **±7,5 %** om 2003–05 års kantbalkar är ingjutna |
| `total_bolts_if_cast_in_and_full_tray` | `... ∧ 21600 ≤ tray → totalBolts ∈ [83564, 92097]` | **±4,9 %** om ingjutna + fullängds kabelstege (~12,0 km) |
| `nilecity_refuted_unconditional` | `m.totalBolts * 70 < 7428954` | Förmodande I **>70×** för högt ovillkorligt (`>75×` vid 5/ståndare) |
| `blog_20k_refuted_unconditional` | `18 * 20000 < 5 * m.totalBolts` | Förmodande II **>3,6×** för lågt ovillkorligt (`>3,95×` vid 5/ståndare) |
| `post_bolts_alone_beat_20k` | `27400 ≤ m.postBolts ∧ 20000 < m.postBolts` | 4 synliga skruvar/ståndare slår ensamma 20 000 |
| `railings_strict_majority` | `m.totalBolts < 2 * m.railingBolts` | Broräcken strikt **>50 %** ovillkorligt |
| `bridge_gained_bolts_1995_to_2026_same_bpp` | `m95.bpp = m26.bpp → m95.totalBolts + 12924 ≤ m26.totalBolts` | Strikt nettoökning 1995 → 2026 (`≥ 13 054` vid 5/ståndare) |

### Verifiera själv

```bash
nix flake check
```

Eller kör beviset och Python-modellen direkt:

```bash
nix develop -c lean proof/OlandsbronBolts.lean
nix develop -c python3 estimate.py --test
nix develop -c python3 estimate.py
```

---

## 7. Historisk källgranskning av de två motbevisade förmodandena

1. **Förmodande I (`7 428 954`) — *NileCity 105,6* (SVT1, 24 januari 1995):** Framfört av Killinggänget i avsnitt 2 som utslagsfråga i Rude Boy Stigs och Bad Boy Runes radioprogram *Rub A Dub*. Fördelat över `6 072 m` motsvarar det `1 223` bultar per löpmeter armerad betong — mer än 101× (och >112× vid 5/ståndare) den verkliga bron 1995.
2. **Förmodande II (`~20 000`) — Folklore utan primärkälla / cirkelreferens (citogenes, ca 2000-talet–2022):** Vår källgranskning visar att **ingen primärpublikation på `trafikverket.se`**, ingen DiVA-rapport och ingen namngiven broingenjör vid Vägverket eller Trafikverket någonsin har publicerat siffran `20 000`. Talet lever enbart på sekundära triviasajter, forum och 50-årsartiklar (`mittoland.se`, `husbilsresa.se`, `hur.se`, `swedishnomad.com`, `kopingsvik.info`, `fragbite.se`) som växelvis tillskriver siffran *Vägverket* eller *Trafikverket* utan källhänvisning eller beräkning. När Trafikverkets presskommunikatör **Felicia Danielsson** faktiskt fick frågan kring 50-årsjubileet 2022 uppgav hon inte `20 000`, utan påpekade att bron inte har några ogängade *bultar* alls eftersom den är hopskruvad med gängade *skruvar*.

---

## 8. Konvergenshistorik (7 iterationer)

| Iteration | Tillkomna primärkällor | 2026 Bas | 2026 Halvbredd | Avgörande upptäckt / rättelse |
|---|---|---:|---:|---|
| 1 | Blind Fermi-gissning | 73 800 | ±53 % | Antog bultade fotplattor, 2 följare och 6 m längder |
| 2 | 4 Wikimedia-foton (2006–2018) | 68 200 | ±33 % | Bevisade ingjutna ståndare (`-24k`), 3 följare (`+23k`), 20 fack/stolpe, 6-facksskarvar |
| 3 | Flickr 2022–2026 (däck & undersida) | 76 200 | ±30 % | Bekräftade 20 fack/spann på lågbron, 2 lager/pelare, kabelstege under överhänget |
| 4 | 22 MP `ob_05` + 5 DiVA-PDF:er + 1972-arkiv | 83 100 | ±23,8 % | Låste **14** skruvar/skarv, **35 m** stolpar, **310–340** lager, `HGS A4`-stänger, 4-bultsfläns |
| 5 | Vägverket `583:2S-bx` (FMK) + Layher 2025 | 84 500 | ±14,5 % | Identifierade **1 × `M20×110`** standard för invändigt fästöra & **4-bultade** stegkonsoler |
| 6 | KS-plan (`diva2:373297` s. 5) + KTH `35,121 m` spann | 83 900 | ±11,3 % | Bekräftade inget KS på 2003–05 års 2,5 km före ~2035; låste `1,756 m` c/c & 18 segment/sida |
| 7 | Maj 2015 vs. feb 2020 högbrokontroll + 22 MP stuprörsklamrar + VMS Fig. 1 + motståndsgranskning | **87 300** *(1995: **62 278**)* | **±10,4 %** *(1995: **±5,8 %**)* | **Självrättelser:** Maj 2015-foto bevisade att yttre kabelstege korsar icke-KS-spann (`E2a` → `9,6–12,1 km`); låste bockade stolpar (`7–10`/stolpe), `8`-bults stuprör + 14 Y-stuprör på högbron (2016–2019) och exakt `6` VMS + `4` fasta skyltar; lade till ovillkorliga fotobevis (`4–6`/ståndare) & symmetriska `310–340` brolager i båda epokerna |

---

## 9. Öppna delproblem och status för begärda handlingar

*(Epok 1995 ligger redan på **±5,8 %** enligt `583:2S-bx`.)* Två binära delfrågor står för **55 %** av den kvarvarande osäkerheten 2026 vid `5` skruvar/ståndare, utöver att bekräfta 1972 års dolda toppföljarinfästning:

- **Öppet problem A (`A3`, ±2 848):** Behöll de `2 500 m` kantbalk som byttes 2003–2005 ingjutna ståndarfickor (0) eller gick man över till 4-bultade fotplattor (`+5 696`)? Bekräftade ingjutna fickor sänker osäkerheten till **±7,5 %**.
- **Öppet problem B (`E2a`, ±2 297):** Löper den kontinuerliga kabelstegen på båda sidor även längs dessa `2 500 m` (`12,1 km`) eller bryts den (`9,6 km`)? Bekräftas både A och B sjunker osäkerheten till **±4,9 %**.

**Status för allmänna handlingar:** En formell begäran enligt offentlighetsprincipen om relationsritningar, lager-/fogförteckning och mängdförteckningar för Ölandsbron (`Bro 8-200-1`) har **redan skickats till Trafikverket** — skicka därför **inte** dubblettförfrågningar till Trafikverket. Så snart handlingarna inkommer uppdaterar vi modellen och Lean 4-gränserna här. Pull Requests med egna närbilder från Kalmar/Öland är fortsatt mycket välkomna.

---

## Innehåll i repot

- **[README.md](README.md)** — Engelsk utgåva (*The Antal Bultar i Ölandsbron Problem*).
- **[CASE.md](CASE.md)** — Fullständig delsystem-för-delsystem-bevisning, 1995 vs. 2026 och osäkerhetsbudget.
- **[proof/OlandsbronBolts.lean](proof/OlandsbronBolts.lean)** — Maskinverifierat Lean 4-bevis (24 axiomkontrollerade satser, noll `sorry`, noll egna axiom).
- **[estimate.py](estimate.py)** — Reproducerbar heltalsmodell i Python (2026 & 1995) med exakta paritetstester mot Lean 4.
- **[evidence/](evidence/)** — 12 CC-licensierade mätbilder och 22 MP-beskärningar (bultar, skarvar, stuprörsklamrar samt högbron 2015 vs. 2020) med full källangivelse.
- **[SOURCES.md](SOURCES.md)** — Komplett källförteckning med klickbara URL:er och licenser för samtliga DiVA-rapporter, Wikimedia-foton, Flickr-bilder och 1972 års arkivbilder.
- **[flake.nix](flake.nix)** — Hermetisk Nix-flake som verifierar både Lean 4-beviset (med strikt axiomlista) och Python-modellen.

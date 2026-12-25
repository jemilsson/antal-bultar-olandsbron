# *Antal Bultar i Ölandsbron*-problemet

**[English (README.md)](README.md)** | **Svenska**

---

Mänskligheten byggde avancerad AI, interaktiva bevisassistenter och högupplösta digitala arkiv för att lösa millennieproblemen: Riemannhypotesen, P kontra NP, Yang–Mills-existens och massgap samt Navier–Stokes ekvationer.

Vi har i stället valt att lösa ett äldre och för Sverige mer brådskande öppet problem:

> ***Antal Bultar i Ölandsbron*-problemet** (*"Hur många bultar är det i Ölandsbron?"*)  
> Bestäm det totala antalet $B(t)$ konstruktions- och utrustningsfästelement ($\ge \text{M8}$) på Ölandsbron (`Bro 8-200-1`, 6 072 m, invigd 30 september 1972) vid tidpunkt $t$, och avgör de två historiska förmodandena i den svenska litteraturen.

Det här repot kombinerar **svenska brotekniska primärrapporter** (Vägverket, RISE, KTH, LiU), **byggfoton från 1972**, **22-megapixel bult-för-bult-fotoforensik** (2006–2026), en **reproducerbar Python-modell** och ett **maskinverifierat formellt bevis i Lean 4** (noll `sorry`, noll egna axiom) för både **24 januari 1995** och **2026**.

---

## 1. Formell problemformulering och historiska förmodanden

Låt $B(t) \in \mathbb{N}$ beteckna det totala antalet permanenta mekaniska fästelement ($\ge \text{M8}$ bultar, skruvar, ankarskruvar och bärande gängstänger) monterade på `Bro 8-200-1` vid år $t$ (exklusive betongarmering, spännkabelkilar, tillfälliga hängställningar och interna elektronikskruvar). Två historiska påståenden dominerar litteraturen:

1. **Förmodande I (*NileCity-förmodandet*, 24 januari 1995):** Sändes i SVT1 i *NileCity 105,6*, avsnitt 2 (Killinggänget — Rude Boy Stig från Glömminge och Bad Boy Rune från Byxelkrok):
   $$B(1995) = 7\,428\,954$$
2. **Förmodande II (*20 000-folkloren*, ca 2000-talet–2022):** Cirkulerar brett på svenska triviasajter, forum och 50-årsartiklar (`mittoland.se`, `husbilsresa.se`, `hur.se`, `swedishnomad.com`, `kopingsvik.info`), omväxlande tillskrivet *Vägverket* eller *Trafikverket* utan primärkälla:
   $$B(t) \approx 20\,000$$

*(Anmärkning om verkstadsterminologi och hermeneutik: När frågan ställdes kring Ölandsbrons 50-årsjubileum 2022 rundade Trafikverkets presskommunikatör Felicia Danielsson räkningsproblemet genom strikt svensk verkstadsnorm (SIS) — bron har noll ogängade **bultar**, eftersom fästelementen är gängade **skruvar**. Även om invändningen är formellt korrekt i verkstadsterminologi framstår det som filologiskt orimligt att Rude Boy Stig från Glömminge avsåg ogängade sprintbultar; i vardagssvenska kallas sexkantsskruv $\ge \text{M8}$ regelmässigt för **bultar**. Vi räknar därför samtliga konstruktions- och utrustningsfästelement $\ge \text{M8}$ och redovisar strikta ogängade bultar separat.)*

---

## 2. Huvudresultat (maskinverifierade i Lean 4)

Under samtliga empiriskt verifierade ingenjörsbegränsningar i [CASE.md](CASE.md) och [SOURCES.md](SOURCES.md) bevisar vi fyra huvudsats-block i [proof/OlandsbronBolts.lean](proof/OlandsbronBolts.lean):

- **Sats I (Epok 1995 — *NileCity*-sändningskvällen, ±5,4 %):**
  $$59\,032 \le B(1995) \le 65\,810 \qquad (\text{Bas: } 62\,246,\;\text{mittpunkt } 62\,421 \pm 3\,389)$$
- **Sats II (Epok 2026 — Nuvarande bro, ±10,5 %):**
  $$79\,326 \le B(2026) \le 97\,864 \qquad (\text{Bas: } 87\,300,\;\text{mittpunkt } 88\,595 \pm 9\,269)$$
  Under villkoret att kantbalkarna som byttes 2003–2005 behöll ingjutna ståndare gäller $79\,326 \le B(2026) \le 92\,150$ (**±7,5 %**); under villkoret att kabelstegen dessutom löper kontinuerligt längs hela bron gäller $83\,592 \le B(2026) \le 92\,150$ (**±4,9 %**).
- **Sats III (Motbevis av Förmodande I och II):**
  $$112 \cdot B(1995) < 7\,428\,954, \qquad 75 \cdot B(2026) < 7\,428\,954$$
  $$2{,}95 \cdot 20\,000 < B(1995), \qquad 3{,}95 \cdot 20\,000 < B(2026)$$
  *NileCity* låg **mer än 112× för högt** när avsnittet sändes (och **>75×** idag). 20 000-folkloren ligger **mer än 2,95× för lågt** redan 1995 och **mer än 3,95× för lågt** idag.
- **Sats IV (Strikt bulttillväxt, 1995 → 2026):**
  $$B(2026) - B(1995) \ge 13\,516 \qquad (\text{Bas: } +25\,054\;\text{fästelement } \ge \text{M8})$$

### Sammanfattande dom

| Definition / påstående | Antal | Status |
|---|---:|---|
| **Epok 2026 — Samtliga $\ge \text{M8}$ konstruktions- & utrustningsfästelement** | **87 300** *(bevisat: **79 326–97 864**, ±10,5 %)* | Nuvarande bro (efter 2003–2019 års renoveringar & katodiskt skydd) |
| **Epok 1995 (24 jan 1995) — När *NileCity* sändes ($\ge \text{M8}$)** | **62 300** *(bevisat: **59 032–65 810**, **±5,4 %**)* | Före katodiskt skydd; nästan dubbelt så snäva gränser som 2026 |
| **Epok 2026 — Inklusive $<\text{M8}$ klammer för katodiskt skydd** | **~94 300** *(intervall: 84 200–106 800)* | Lägger till ~7 000 små klammer längs 7,8 km kantbalk (`0` år 1995) |
| **Strikt svensk verkstads-*bult*** (ogängad sprint) | **~0–500** | Stämmer med Felicia Danielssons terminologiska svar 2022 (*skruv* vs. *bult*) |
| **Förmodande II — Folkloren *"~20 000"*** (okällade bloggar) | *"~20 000"* | **Motbevisat (>3,95× för lågt idag; >2,95× för lågt 1995).** Publiceras ej av Trafikverket. |
| **Förmodande I — *NileCity 105,6* (24 jan 1995)** | *7 428 954* | **Motbevisat (>112× för högt sändningskvällen; >75× idag).** Kräver $1\,223\text{ bultar/m}$. |

---

## 3. Pedagogisk genomgång: Hur räknar man bultarna på en 6 km bro?

Man behöver inte gå sex kilometer med räkneverk. Ölandsbron är en repetitiv betongkonstruktion som styrs av ett fåtal exakta typritningar. Hela antalet följer ur fem tydliga steg:

### Steg 1 — Varför en betongbro ändå har tiotusentals skruvar och bultar
Ölandsbron (`Bro 8-200-1`) har **noll bärande stålspann**: dess $6\,072\text{ m}$ består av $801\text{ m}$ västra lågbron ($23$ spann), $910\text{ m}$ högbro i lådbalk ($8$ spann) och $4\,361\text{ m}$ östra lågbron ($124$ spann) — totalt **$155$ spann** och **$156$ stöd** i platsgjuten armerad och förspänd betong.

Eftersom bron har 4 körfält **utan mitträcke** sitter fästelementen i stålutrustningen som bultas fast i betongen: **två yttre broräcken** ($L_{\text{räcke}} = 2 \times 6\,072\text{ m} = 12\,144\text{ m}$), **belysningsstolpar**, **brolager**, **övergångskonstruktioner**, **rostfria stuprör** och **kabelstegar/katodanslutningar för katodiskt skydd**.

### Steg 2 — Exakt ståndarantal från brogeometrin
Tre oberoende mätningar låser ståndaravståndet $s$:
1. KTH:s lastanalys (`diva2:431869`, L7049) anger lågbrospannets exakta längd till $L_{\text{spann}} = 35{,}121\text{ m}$, vilket stämmer med Vägverkets $35\text{ m}$ mellan belysningskonsolerna (`diva2:373297`, s. 4).
2. Direkt pixelräkning på både högbron ([underifran_grid.jpg](evidence/underifran_grid.jpg), 2013) och lågbron (okt 2026) visar **exakt $20$ räckesfack mellan två på varandra följande belysningsstolpar**:
   $$s = \frac{35{,}121\text{ m}}{20} = 1{,}756\text{ m}, \qquad N_{\text{ståndare}} = \frac{12\,144\text{ m}}{1{,}756\text{ m}} \approx 6\,916 \quad (\text{bevisat } 6\,850 \le N_{\text{ståndare}} \le 6\,980)$$
3. Hur många skruvar sitter vid varje ståndare? På 22 MP-foton ([ob05_ultra_posts.jpg](evidence/ob05_ultra_posts.jpg)) syns tydligt **2 skruvar** på den nedre W-navföljaren och **2 skruvar** på mellanföljaren, medan den nedåtvända toppföljaren (`UNP 120`) döljer sin infästning utifrån. Vägverkets standardritning `583:2S-bx` (återgiven i FMK:s `Manual-FMK-WB-12-FP-P-18-2015.pdf`, Figur 2 & Sektion A–A) avslöjar den dolda skruven: **1 × `M6S 20×110`** genom ett invändigt svetsat fästöra. Varje ståndare har därmed **exakt $5$ fästelement**:
   $$A_1 = 5 \cdot N_{\text{ståndare}} \in [34\,250,\; 34\,900] \qquad (\text{Bas: } 34\,580)$$
   *Notera:* Bara skruvarna mellan ståndare och följare slår alltså 20 000-folkloren med mer än $1{,}7\times$!

### Steg 3 — Skarvarna räknade pixel för pixel (exakt 14 skruvar/skarv)
Räckesföljarna levereras i $10{,}8\text{ m}$ (6-facks) huvudlängder med $7{,}2\text{ m}$ (4-facks) passbitar vid de $19$ övergångskonstruktionerna. På 22 MP-bilden [ob05_ultra_splice1.jpg](evidence/ob05_ultra_splice1.jpg) och ritning `583:2S-bä` har varje längsskarv **6 skruvar i W-balken + 4 i mellanföljaren + 4 under toppföljaren = exakt 14 skruvar**:
$$A_2 = 14 \cdot N_{\text{skarvar}} \in [16\,646,\; 17\,640] \qquad (1\,189 \le N_{\text{skarvar}} \le 1\,260,\;\text{Bas: } 17\,150)$$
Samtidigt visar Vägverkets kantbalkssektion (`diva2:373297` Figur 3) samt foton från 1972 till 2026 att originalståndarna är **ingjutna direkt i betongen** ($0$ fotplatteskruvar), med ett övre säkerhetstillägg $A_3 \le 5\,714$ för de $2\,500\text{ m}$ kantbalk som byttes 2003–2005.

### Steg 4 — Belysning, brolager, fogar, avvattning och 2009–2019 års katodiska skydd
- **Belysning ($B$):** $348$ bockade stålstolpar i ett stycke med $35\text{ m}$ delning (noll skruvade armfästen, bekräftat i [ob04_high_2020.jpg](evidence/ob04_high_2020.jpg)), monterade med 4-bults cirkelfläns (1972 års arkivfoton från Kalmar läns museum) samt armaturfäste och lucka ($7\text{–}10$ skruvar/stolpe → $2\,436\text{–}3\,480$).
- **Brolager ($C$) och övergångskonstruktioner ($D$):** $310\text{–}340$ lager ($260$ rörliga + $50$ fasta enligt Vägverket 2004; $340$ upplagsanordningar enligt RISE 2025/2026) $\times\ 8\text{–}12$ ankarbultar ($2\,480\text{–}4\,080$), plus $19$ Maurer `D180–D360` övergångskonstruktioner $\times\ 40\text{–}90$ skruvar ($760\text{–}1\,710$).
- **Avvattning ($E_1$):** 22 MP-beskärningen [ob05_drain_clamps.jpg](evidence/ob05_drain_clamps.jpg) visar exakt **$8$ bultar per stuprör** ($2$ i tratten + $2$ i horisontell klammer + $4$ i dubbla vertikala pelarklammer; intervall $6\text{–}9$) över $\sim 342$ stuprör ($1\,980\text{–}3\,240$).
- **Kabelstegar under brobanan ($E_{2a}$) och katodgängstänger ($E_{2b}$):** För att stoppa kloridkorrosion försågs $7\,800\text{ m}$ (2009–2011) och $1\,800\text{ m}$ (2016–2019) kantbalk med katodiskt skydd (KS). Foton från båda sidor (`ob_05.jpg`, `ob_06.jpg`) samt närbilder från 1 meters håll under spann 49 (Layher 2025) visar **4-bultade tvärkonsoler vid varannan räckesståndare ($2s = 3{,}512\text{ m}$)** plus **4 skarvskruvar per $6\text{ m}$ stegsektion**:
  $$E_{2a}(L_{\text{stege}}) = 4 \cdot \frac{L_{\text{stege}}}{3{,}512\text{ m}} + 4 \cdot \frac{L_{\text{stege}}}{6{,}0\text{ m}} \approx 1{,}806 \cdot L_{\text{stege}}$$
  Vår **före/efter-kontroll mellan maj 2015 och feb 2020** ([ob2674_high_2015.jpg](evidence/ob2674_high_2015.jpg) kontra [ob04_high_2020.jpg](evidence/ob04_high_2020.jpg)) bevisar dessutom att den yttre kabelstegen löpte kontinuerligt längs hela $910\text{ m}$ högbro redan i maj 2015 *innan* högbron fick katodiskt skydd (för brons gemensamma databuss och matning), vilket ger $L_{\text{stege}} \in [9\,600,\; 12\,144]\text{ m}$ ($17\,334\text{–}22\,000$ bultar), medan syrafasta katodstänger `Ahlsell HGS A4` ($E_{2b}$) sitter strikt på de $9\,600\text{ m}$ KS-kantbalkarna ($2\,540\text{–}3\,200$).

### Steg 5 — Tillbakaspolning till 24 januari 1995
Varför är vårt intervall för **1995** (**±5,4 %**) nästan dubbelt så snävt som för **2026** (**±10,5 %**)? RISE:s renoveringshistorik (`diva2:2051441` s. 59) visar att den enda större åtgärden mellan 1972 och 24 januari 1995 var gjutning av betongskal kring 112 lågbro-pelare (1990–1994, noll permanenta bultar) samt målning till 4 körfält (1995, bara färg). Vid tillbakaspolning till sändningskvällen blir de två största moderna osäkerheterna exakt noll:
$$A_3(1995) = 0, \qquad E_{2a}(1995) = 0, \qquad E_{2b}(1995) = 0$$
Dessutom saknades ännu 2016–2019 års Y-stuprör på högbron, 2008 års variabla hastighetsskyltar och 2009 års likriktarskåp — vilket gör att **broräckena ensamma stod för >75 % av alla bultar på Ölandsbron 1995** (83,1 % i basfallet)!

---

## 4. Bildbevis (CC-licensierade högupplösta beskärningar)

| 14-bultsskarv (6 W-balk + 4 mellan + 4 topp) | Ingjutna ståndare, kabelstege & `HGS A4`-katodstänger |
|---|---|
| ![14-bultsskarv på Ölandsbron](evidence/ob05_ultra_splice1.jpg) | ![Ståndare, kabelstege och katodstänger](evidence/ob05_ultra_posts.jpg) |
| Högbron maj 2015 (yttre stege *före* högbro-KS; inga Y-stuprör) | Högbron feb 2020 (yttre stege + nytillkomna Y-formade stuprör) |
| ![Högbron maj 2015](evidence/ob2674_high_2015.jpg) | ![Högbron feb 2020](evidence/ob04_high_2020.jpg) |

*Beskärningar ur `File:Ölandsbron 05.jpg` och `File:Ölandsbron 04.jpg` (21–22 MP, feb 2020, Bernt Fransson, Lindås, [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/)) samt `File:00 2674 Öland bridge - Schweden.jpg` (maj 2015, W. Bulach, [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/)). Se [evidence/](evidence/) och [SOURCES.md](SOURCES.md) för alla 12 mätbeskärningar (inklusive [ob05_drain_clamps.jpg](evidence/ob05_drain_clamps.jpg)) och fullständiga källangivelser.*

---

## 5. Fullständig delsystemuppdelning ($\ge \text{M8}$)

### Epok 2026 (Nuvarande bro)

| Kod | Delsystem | Låg | Bas | Hög | Andel (Bas) |
|---|---|---:|---:|---:|---:|
| A1 | Broräcke — ståndarinfästningar ($\sim 6\,916$ ståndare $\times$ **5** exakt) | 34 200 | 34 600 | 34 900 | 39,6 % |
| A2 | Broräcke — längsskarvar ($\sim 1\,225 \times$ **14** exakt) | 16 600 | 17 200 | 17 600 | 19,7 % |
| A3 | Broräcke — fotplattor (ingjutna; hög medger 2,5 km 2003–05) | 0 | 0 | 5 700 | 0,0 % |
| B | Belysning (`348` bockade stolpar i ett stycke, 4-bultsfläns) | 2 400 | 2 800 | 3 500 | 3,2 % |
| C | Brolager (`310–340` st, 2 per lågbro-pelare) | 2 500 | 3 100 | 4 100 | 3,6 % |
| D | Övergångskonstruktioner (`19` Maurer `D180–D360`) | 800 | 1 100 | 1 700 | 1,3 % |
| E1 | Avvattning ($\sim 342$ rostfria stuprör $\times\ 8$ bultar) | 2 000 | 2 700 | 3 200 | 3,1 % |
| E2a | Kabelstegar under brobanan (`9,6–12,1 km`, 4-bultskonsoler) | 17 300 | 21 700 | 22 000 | 24,9 % |
| E2b | Katodgängstänger (`Ahlsell HGS A4`, `9,6 km` KS) | 2 500 | 2 700 | 3 200 | 3,1 % |
| E3 | Skyltar (`6` VMS + `4` fasta), `6` likriktarskåp & lådbalk inuti | 900 | 1 400 | 1 900 | 1,6 % |
| **TOT** | **Totalt ($\ge \text{M8}$ konstruktion & utrustning)** | **79 200** | **87 300** | **97 800** | **100,0 %** |

*(Avrundat till närmaste 100-tal; oavrundade exakta gränser i [proof/OlandsbronBolts.lean](proof/OlandsbronBolts.lean): `79 326–97 864`, bas `87 300`.)*

### Epok 1995 (24 januari 1995 — *NileCity 105,6*-sändningen) kontra 2026

| Kod | Delsystem | 1995 Bas | 1995 Intervall | 2026 Bas | Tillkommet (`1995 → 2026`) |
|---|---|---:|---:|---:|---:|
| A1–A2 | Broräcken (`5`/ståndare, `14`/skarv) | 51 800 | 50 800–52 500 | 51 800 | 0 *(oförändrat 1972–2026)* |
| A3 | Fotplattor | **0** | 0–0 | 0 *(0–5 700)* | 0 *(hög +5 700)* |
| B | Belysning (`348` bockade stolpar) | 2 800 | 2 400–3 500 | 2 800 | 0 |
| C | Brolager (`310` exakt → `310–340`) | 3 100 | 2 500–3 700 | 3 100 | 0 *(hög +400)* |
| D | Övergångskonstruktioner (`19` st) | 1 100 | 800–1 700 | 1 100 | 0 |
| E1 | Avvattning (stuprör & klammer) | 2 600 | 1 900–3 100 | 2 700 | **+100** *(högbrons Y-stuprör)* |
| E2a | Kabelstegar under brobanan (KS) | **0** | 0–0 | 21 700 | **+21 700** *(2009–2019)* |
| E2b | Katodgängstänger (`HGS A4`) | **0** | 0–0 | 2 700 | **+2 700** *(2009–2019)* |
| E3 | Skyltar, skåp & högbrons lådbalk | 900 | 600–1 300 | 1 400 | **+500** *(6 VMS & 6 likriktare)* |
| **TOT** | **Totalt ($\ge \text{M8}$)** | **62 300** | **59 000–65 800** *(±5,4 %)* | **87 300** | **+25 000** *(+~7 000 $<\text{M8}$-klammer)* |

*(Oavrundade exakta Lean 4-gränser för 24 jan 1995: `59 032–65 810`, bas `62 246`, mittpunkt `62 421 ± 3 389` = **±5,4 %**.)*

---

## 6. Formell verifiering i Lean 4

Eftersom ingen seriös utredning av en radiokomedi-fråga från 1995 är komplett utan formella metoder kodar [proof/OlandsbronBolts.lean](proof/OlandsbronBolts.lean) varje empirisk gräns i två datastrukturer (`BridgeModel` för 2026 och `BridgeModel1995` för 24 jan 1995), ger konkreta konsistensvittnen (`baseModel.totalBolts = 87300` och `baseModel1995.totalBolts = 62246`) och maskinverifierar samtliga satser med **noll `sorry` och noll egna axiom**:

| Sats | Formellt påstående | Innebörd |
|---|---|---|
| `post_spacing_exact_mm` | `35121 / 20 = 1756` | Exakt $1{,}756\text{ m}$ ståndaravstånd |
| `total_bolts_1995_bounds` | `59032 ≤ m.totalBolts ∧ m.totalBolts ≤ 65810` | **±5,4 %** gränser för 24 jan 1995 |
| `nilecity_1995_refuted` | `m.totalBolts * 112 < 7428954` | Förmodande I **>112× för högt** sändningskvällen |
| `blog_20k_1995_refuted` | `59 * 20000 < 20 * m.totalBolts` | Förmodande II **>2,95× för lågt** redan 1995 |
| `railings_1995_three_quarters` | `3 * m.totalBolts < 4 * m.railingBolts` | Broräcken strikt **>75 %** av alla bultar 1995 |
| `total_bolts_bounds` | `79326 ≤ m.totalBolts ∧ m.totalBolts ≤ 97864` | **±10,5 %** ovillkorliga gränser för 2026 |
| `total_bolts_if_all_cast_in` | `footplateBolts = 0 → totalBolts ∈ [79326, 92150]` | **±7,5 %** om 2003–05 års kantbalkar är ingjutna |
| `total_bolts_if_cast_in_and_full_tray` | `... → totalBolts ∈ [83592, 92150]` | **±4,9 %** om ingjutna + fullängds kabelstege |
| `nilecity_refuted` | `m.totalBolts * 75 < 7428954` | Förmodande I **>75× för högt** 2026 |
| `blog_20k_refuted` | `79 * 20000 < 20 * m.totalBolts` | Förmodande II **>3,95× för lågt** 2026 |
| `railings_strict_majority` | `m.totalBolts < 2 * m.railingBolts` | Broräcken strikt **>50 %** även i värsta fall |
| `bridge_gained_bolts_1995_to_2026` | `m95.totalBolts + 13516 ≤ m26.totalBolts` | Strikt nettoökning av bultar 1995 → 2026 |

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

1. **Förmodande I (`7 428 954`) — *NileCity 105,6* (SVT1, 24 januari 1995):** Framfört av Killinggänget i avsnitt 2 som utslagsfråga i Rude Boy Stigs och Bad Boy Runes radioprogram *Rub A Dub*. Fördelat över $6\,072\text{ m}$ motsvarar det $1\,223$ bultar per löpmeter armerad betong — mer än $112\times$ den verkliga bron 1995.
2. **Förmodande II (`~20 000`) — Okällad folklore / citogenes (ca 2000-talet–2022):** Vår källgranskning visar att **ingen primärpublikation på `trafikverket.se`**, ingen DiVA-rapport och ingen namngiven broingenjör vid Vägverket eller Trafikverket någonsin har publicerat siffran `20 000`. Talet lever enbart på sekundära triviasajter, forum och 50-årsartiklar (`mittoland.se`, `husbilsresa.se`, `hur.se`, `swedishnomad.com`, `kopingsvik.info`, `fragbite.se`) som växelvis tillskriver siffran *Vägverket* eller *Trafikverket* utan källhänvisning eller beräkning. När Trafikverkets presskommunikatör **Felicia Danielsson** faktiskt fick frågan kring 50-årsjubileet 2022 uppgav hon inte `20 000`, utan påpekade att bron inte har några ogängade *bultar* alls eftersom den är hopskruvad med gängade *skruvar*.

---

## 8. Konvergenshistorik (7 iterationer)

| Iteration | Tillkommen primärevidering | 2026 Bas | 2026 Halvbredd | Avgörande upptäckt / rättelse |
|---|---|---:|---:|---|
| 1 | Blind Fermi-gissning | 73 800 | ±53 % | Antog bultade fotplattor, 2 följare och 6 m längder |
| 2 | 4 Wikimedia-foton (2006–2018) | 68 200 | ±33 % | Bevisade ingjutna ståndare (`-24k`), 3 följare (`+23k`), 20 fack/stolpe, 6-facksskarvar |
| 3 | Flickr 2022–2026 (däck & undersida) | 76 200 | ±30 % | Bekräftade 20 fack/spann på lågbron, 2 lager/pelare, kabelstege under överhäng |
| 4 | 22 MP `ob_05` + 5 DiVA-PDF:er + 1972-arkiv | 83 100 | ±23,8 % | Låste **14** skruvar/skarv, **35 m** stolpar, **310–340** lager, `HGS A4`-stänger, 4-bultsfläns |
| 5 | Vägverket `583:2S-bx` (FMK) + Layher 2025 | 84 500 | ±14,5 % | Bevisade **1 × `M20×110`** inuti UNP-toppföljare (`5`/ståndare exakt) & **4-bultade** stegkonsoler |
| 6 | KS-plan (`diva2:373297` s. 5) + `35,121 m` spann | 83 900 | ±11,3 % | Bevisade inget KS på 2003–05 års 2,5 km före ~2035; låste `1,756 m` c/c & 18 segment/sida |
| 7 | Maj 2015 vs. feb 2020 högbrokontroll + 22 MP stuprörsklammer + VMS Fig. 1 | **87 300** *(1995: **62 300**)* | **±10,5 %** *(1995: **±5,4 %**)* | **Självrättelse:** Maj 2015-foto bevisade att yttre kabelstege korsar icke-KS-spann (`E2a` → `9,6–12,1 km`); låste bockade stolpar (`7–10`/stolpe), `8`-bults stuprör + 2016–19 Y-stuprör på högbron samt exakt `6` VMS + `4` fasta skyltar |

---

## 9. Öppna delproblem (Mot ±5 % — Pull Requests välkomnas)

*(Epok 1995 ligger redan på **±5,4 %**.)* Två binära delfrågor står för **56 %** av den kvarvarande osäkerheten 2026:

- **Öppet problem A (`A3`, ±2 857):** Behöll de $2\,500\text{ m}$ kantbalk som byttes 2003–2005 ingjutna ståndarfickor ($0$) eller gick man över till 4-bultade fotplattor ($+5\,714$)? Bekräftade ingjutna fickor sänker osäkerheten till **±7,5 %**.
- **Öppet problem B (`E2a`, ±2 333):** Löper den kontinuerliga kabelstegen på båda sidor även längs dessa $2\,500\text{ m}$ ($12{,}1\text{ km}$) eller bryts den ($9{,}6\text{ km}$)? Bekräftas både A och B sjunker osäkerheten till **±4,9 %**.

Bor du nära Kalmar med kamera — eller vill du skicka in en begäran enligt offentlighetsprincipen till Trafikverket (`trafikverket@trafikverket.se`, ange **Bro 8-200-1**) — är Pull Requests som snävar åt Lean 4-gränserna varmt välkomna.

<details>
<summary>Färdig begäran om allmän handling till Trafikverket</summary>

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

## Innehåll i repot

- **[README.md](README.md)** — Engelsk utgåva (*The Antal Bultar i Ölandsbron Problem*).
- **[CASE.md](CASE.md)** — Fullständig delsystem-för-delsystem-bevisning, 1995 vs. 2026 och osäkerhetsbudget.
- **[proof/OlandsbronBolts.lean](proof/OlandsbronBolts.lean)** — Maskinverifierat Lean 4-bevis (noll `sorry`, noll egna axiom).
- **[estimate.py](estimate.py)** — Reproducerbart Python-skript (2026 & 1995) med inbyggda tester.
- **[evidence/](evidence/)** — 12 CC-licensierade mätbilder och 22 MP-beskärningar med full källangivelse.
- **[SOURCES.md](SOURCES.md)** — Komplett källförteckning med URL:er och licenser för samtliga DiVA-rapporter, Wikimedia-foton, Flickr-bilder och 1972 års arkivbilder.
- **[flake.nix](flake.nix)** — Hermetisk Nix-flake som verifierar både Lean 4-beviset och Python-modellen.

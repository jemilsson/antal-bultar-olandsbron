/-!
# Formal Verification of the Bolt Count of Ölandsbron (Bro 8-200-1)

Machine-checked Lean 4 proof establishing arithmetic bounds on the number of
>= M8 structural and equipment fasteners in Ölandsbron at two epochs, under the
explicit empirical hypotheses documented in `CASE.md` and `SOURCES.md`:

1. **Epoch 2026 (current bridge, post-CP renovations):**
   - Photo-only unconditional (`4 ≤ boltsPerPost ≤ 6`): `72 448–104 773`.
   - Under Vägverket `583:2S-bx` UNP 120 top-rail standard (`boltsPerPost = 5`):
     `79 298–97 793` (±10.4%, base `87 300`), narrowing to `79 298–92 097` (±7.5%)
     if 2003–2005 edge beams kept cast-in posts, and `83 564–92 097` (±4.9%) if
     both cast-in and full-bridge continuous cable tray (`≥ 21 600` tray bolts).
2. **Epoch 1995 (24 January 1995 — *NileCity 105,6*, Ep. 2 broadcast night):**
   - Photo-only unconditional (`4 ≤ boltsPerPost ≤ 6`): `52 190–73 224`.
   - Under `boltsPerPost = 5`: `59 040–66 244` (±5.8%, base `62 278`).

All empirical bounds are derived from:
- Vägverket Bro H200 (2004) / OTBbu Bro 8-200-1 (2009) via LiU thesis `diva2:373297`
  (35 m lighting corbels, 310 bearings, cast-in posts, internal edge-beam conduits in
  1972, and no CP on the 2003–2005 2 300–2 500 m edge beams until ~2035).
- RISE Rapport `P119184` (2025/2026) via `diva2:2051441` p. 58–59 (340 support
  assemblies and complete six-phase renovation timeline 1990–2029).
- KTH `TRITA-BKN Rapport 127` (Carlsson & Karoumi, 2008) via `diva2:431869`
  (Appendix G, p. 92: exact 35.121 m low-bridge span -> 1.756 m c/c).
- Vägverket `2009:126` via `diva2:1363814` (Figur 1, pp. 6 & 9: 6 VMS + 4 fixed signs).
- Vägverket standard railing drawing `583:2S-bx` / `583:2S-bä` via FMK
  `Manual-FMK-WB-12-FP-P-18-2015.pdf` (corroborates the 1 × `M6S 20×110` internal-lug
  UNP 120 top-rail attachment and 4-bolt top-rail splice plate; full 14-bolt splice
  count comes directly from 22 MP photography).
- 21–22 MP Wikimedia Commons photography (`Ölandsbron 04/05/06`, `00 2674`, 2015–2021),
  Layher/NCC 2025 Span 49 underside photography, Flickr (2022–2026), and Kalmar läns
  museum 1972 archive.

Zero external dependencies. Zero `sorry`. Zero custom axioms.
-/

namespace OlandsbronBolts

/-- Baseline geometric constants verified from Vägverket / KTH / pixel counts. -/
def bridgeLengthMm : Nat := 6072000            -- 6 072.000 m
def railingLengthMm : Nat := 2 * bridgeLengthMm -- 12 144.000 m (two outer edges)
def lowBridgeSpanMm : Nat := 35121             -- 35.121 m exact (KTH TRITA-BKN 127, App. G p. 92)
def baysPerPole : Nat := 20                    -- 20 bays/span on high (2013) & low (2026) bridge
def postSpacingMm : Nat := lowBridgeSpanMm / baysPerPole -- 1 756 mm (floor of 1 756.05 mm)
def spliceBoltsPerSection : Nat := 14          -- 6 W-beam + 4 middle + 4 top (22 MP ob_05.jpg)
def expansionJoints : Nat := 19                -- 19 full-width joints (replaced 2003–2005 with Maurer)

/-- Pop-culture and folklore benchmarks to formally refute under the model. -/
def nileCityClaim : Nat := 7428954             -- NileCity 105,6 Ep. 2 (24 Jan 1995)
def blogTriviaClaim : Nat := 20000             -- Unsourced Swedish trivia folklore

theorem post_spacing_floor_mm : postSpacingMm = 1756 := by decide

theorem nominal_post_count_floor : railingLengthMm / postSpacingMm = 6915 := by decide

/-- Any empirically admissible instantiation of Ölandsbron's >= M8 fasteners in 2026.
Every bound is directly backed by CASE.md and SOURCES.md. Note that `boltsPerPost`
ranges over `4..6` unconditionally (4 directly visible on 22 MP photos; 5 under
Vägverket's `583:2S-bx` internal-lug standard; 6 allowing a 2-bolt top clamp). -/
structure BridgeModel where
  -- A. Bridge railings (12 144 m)
  posts : Nat
  boltsPerPost : Nat
  splices : Nat
  footplateBolts : Nat
  -- B. Lighting (344–350 one-piece bent poles, 35 m c/c)
  poles : Nat
  boltsPerPole : Nat
  -- C. Bearings (310 Vägverket 2004 – 340 RISE 2025/2026)
  bearings : Nat
  boltsPerBearing : Nat
  -- D. Expansion joints (19 Maurer D180–D360, excluding railing splices)
  boltsPerJoint : Nat
  -- E. Drainage, under-deck cable trays, cathode rods, signs & box interior
  drainageBolts : Nat
  cableTrayBolts : Nat
  cathodeRodBolts : Nat
  miscBolts : Nat
  -- Empirical hypotheses
  h_posts_lo : 6850 ≤ posts
  h_posts_hi : posts ≤ 6980
  h_bpp_lo : 4 ≤ boltsPerPost
  h_bpp_hi : boltsPerPost ≤ 6
  h_splices_lo : 1189 ≤ splices
  h_splices_hi : splices ≤ 1260
  h_foot_hi : footplateBolts ≤ 5696 -- 2 500 m / 1.75605 m ≈ 1 424 posts × 4
  h_poles_lo : 344 ≤ poles
  h_poles_hi : poles ≤ 350
  h_pole_lo : 7 ≤ boltsPerPole
  h_pole_hi : boltsPerPole ≤ 10
  h_bear_lo : 310 ≤ bearings
  h_bear_hi : bearings ≤ 340
  h_bpb_lo : 8 ≤ boltsPerBearing
  h_bpb_hi : boltsPerBearing ≤ 12
  h_joint_lo : 40 ≤ boltsPerJoint
  h_joint_hi : boltsPerJoint ≤ 90
  h_drain_lo : 1980 ≤ drainageBolts
  h_drain_hi : drainageBolts ≤ 3240
  h_tray_lo : 17334 ≤ cableTrayBolts
  h_tray_hi : cableTrayBolts ≤ 21927
  h_rod_lo : 2540 ≤ cathodeRodBolts
  h_rod_hi : cathodeRodBolts ≤ 3200
  h_misc_lo : 900 ≤ miscBolts
  h_misc_hi : miscBolts ≤ 1900

namespace BridgeModel

def postBolts (m : BridgeModel) : Nat := m.posts * m.boltsPerPost
def spliceBolts (m : BridgeModel) : Nat := m.splices * spliceBoltsPerSection
def railingBolts (m : BridgeModel) : Nat := m.postBolts + m.spliceBolts + m.footplateBolts
def lightingBolts (m : BridgeModel) : Nat := m.poles * m.boltsPerPole
def bearingBolts (m : BridgeModel) : Nat := m.bearings * m.boltsPerBearing
def jointBolts (m : BridgeModel) : Nat := expansionJoints * m.boltsPerJoint

def nonRailingBolts (m : BridgeModel) : Nat :=
  m.lightingBolts + m.bearingBolts + m.jointBolts +
  m.drainageBolts + m.cableTrayBolts + m.cathodeRodBolts + m.miscBolts

def totalBolts (m : BridgeModel) : Nat := m.railingBolts + m.nonRailingBolts

theorem postBolts_bounds (m : BridgeModel) :
    27400 ≤ m.postBolts ∧ m.postBolts ≤ 41880 := by
  refine ⟨?_, ?_⟩
  · simpa [postBolts] using Nat.mul_le_mul m.h_posts_lo m.h_bpp_lo
  · simpa [postBolts] using Nat.mul_le_mul m.h_posts_hi m.h_bpp_hi

theorem postBolts_bounds_std5 (m : BridgeModel) (h5 : m.boltsPerPost = 5) :
    34250 ≤ m.postBolts ∧ m.postBolts ≤ 34900 := by
  have h1 := m.h_posts_lo
  have h2 := m.h_posts_hi
  unfold postBolts
  rw [h5]
  omega

theorem spliceBolts_bounds (m : BridgeModel) :
    16646 ≤ m.spliceBolts ∧ m.spliceBolts ≤ 17640 := by
  have h1 := m.h_splices_lo
  have h2 := m.h_splices_hi
  unfold spliceBolts spliceBoltsPerSection
  omega

theorem railingBolts_bounds (m : BridgeModel) :
    44046 ≤ m.railingBolts ∧ m.railingBolts ≤ 65216 := by
  have ⟨hp1, hp2⟩ := m.postBolts_bounds
  have ⟨hs1, hs2⟩ := m.spliceBolts_bounds
  have hf := m.h_foot_hi
  unfold railingBolts
  omega

theorem railingBolts_bounds_std5 (m : BridgeModel) (h5 : m.boltsPerPost = 5) :
    50896 ≤ m.railingBolts ∧ m.railingBolts ≤ 58236 := by
  have ⟨hp1, hp2⟩ := m.postBolts_bounds_std5 h5
  have ⟨hs1, hs2⟩ := m.spliceBolts_bounds
  have hf := m.h_foot_hi
  unfold railingBolts
  omega

theorem lightingBolts_bounds (m : BridgeModel) :
    2408 ≤ m.lightingBolts ∧ m.lightingBolts ≤ 3500 := by
  refine ⟨?_, ?_⟩
  · simpa [lightingBolts] using Nat.mul_le_mul m.h_poles_lo m.h_pole_lo
  · simpa [lightingBolts] using Nat.mul_le_mul m.h_poles_hi m.h_pole_hi

theorem bearingBolts_bounds (m : BridgeModel) :
    2480 ≤ m.bearingBolts ∧ m.bearingBolts ≤ 4080 := by
  refine ⟨?_, ?_⟩
  · simpa [bearingBolts] using Nat.mul_le_mul m.h_bear_lo m.h_bpb_lo
  · simpa [bearingBolts] using Nat.mul_le_mul m.h_bear_hi m.h_bpb_hi

theorem jointBolts_bounds (m : BridgeModel) :
    760 ≤ m.jointBolts ∧ m.jointBolts ≤ 1710 := by
  have h1 := m.h_joint_lo
  have h2 := m.h_joint_hi
  unfold jointBolts expansionJoints
  omega

theorem nonRailingBolts_bounds (m : BridgeModel) :
    28402 ≤ m.nonRailingBolts ∧ m.nonRailingBolts ≤ 39557 := by
  have ⟨hl1, hl2⟩ := m.lightingBolts_bounds
  have ⟨hb1, hb2⟩ := m.bearingBolts_bounds
  have ⟨hj1, hj2⟩ := m.jointBolts_bounds
  have hd1 := m.h_drain_lo; have hd2 := m.h_drain_hi
  have ht1 := m.h_tray_lo;  have ht2 := m.h_tray_hi
  have hr1 := m.h_rod_lo;   have hr2 := m.h_rod_hi
  have hm1 := m.h_misc_lo;  have hm2 := m.h_misc_hi
  unfold nonRailingBolts
  omega

/-- Unconditional Photo-Only 2026 Theorem (`4 ≤ boltsPerPost ≤ 6`, making no
assumption on the hidden UNP 120 top-rail attachment): `72 448 ≤ totalBolts ≤ 104 773`. -/
theorem total_bolts_bounds_unconditional (m : BridgeModel) :
    72448 ≤ m.totalBolts ∧ m.totalBolts ≤ 104773 := by
  have ⟨hr1, hr2⟩ := m.railingBolts_bounds
  have ⟨hn1, hn2⟩ := m.nonRailingBolts_bounds
  unfold totalBolts
  omega

/-- Main 2026 Theorem under Vägverket `583:2S-bx` UNP 120 top-rail standard
(`boltsPerPost = 5`): `79 298 ≤ totalBolts ≤ 97 793` (±10.4%). -/
theorem total_bolts_bounds (m : BridgeModel) (h5 : m.boltsPerPost = 5) :
    79298 ≤ m.totalBolts ∧ m.totalBolts ≤ 97793 := by
  have ⟨hr1, hr2⟩ := m.railingBolts_bounds_std5 h5
  have ⟨hn1, hn2⟩ := m.nonRailingBolts_bounds
  unfold totalBolts
  omega

/-- Conditional Theorem 1: Under `boltsPerPost = 5`, if the 2003–2005 replaced
edge beams kept cast-in posts (`footplateBolts = 0`), uncertainty drops to ±7.5%. -/
theorem total_bolts_if_all_cast_in (m : BridgeModel)
    (h5 : m.boltsPerPost = 5) (h : m.footplateBolts = 0) :
    79298 ≤ m.totalBolts ∧ m.totalBolts ≤ 92097 := by
  have ⟨hp1, hp2⟩ := m.postBolts_bounds_std5 h5
  have ⟨hs1, hs2⟩ := m.spliceBolts_bounds
  have ⟨hn1, hn2⟩ := m.nonRailingBolts_bounds
  unfold totalBolts railingBolts
  omega

/-- Conditional Theorem 2: Under `boltsPerPost = 5`, cast-in posts (`footplateBolts = 0`),
and a full-bridge continuous cable tray (`cableTrayBolts ≥ 21 600`), 2026 uncertainty
reaches ±4.9%. -/
theorem total_bolts_if_cast_in_and_full_tray (m : BridgeModel)
    (h5 : m.boltsPerPost = 5) (h1 : m.footplateBolts = 0) (h2 : 21600 ≤ m.cableTrayBolts) :
    83564 ≤ m.totalBolts ∧ m.totalBolts ≤ 92097 := by
  have ⟨hp1, hp2⟩ := m.postBolts_bounds_std5 h5
  have ⟨hs1, hs2⟩ := m.spliceBolts_bounds
  have ⟨hl1, hl2⟩ := m.lightingBolts_bounds
  have ⟨hb1, hb2⟩ := m.bearingBolts_bounds
  have ⟨hj1, hj2⟩ := m.jointBolts_bounds
  have hd1 := m.h_drain_lo; have hd2 := m.h_drain_hi
  have ht2 := m.h_tray_hi
  have hr1 := m.h_rod_lo;   have hr2 := m.h_rod_hi
  have hm1 := m.h_misc_lo;  have hm2 := m.h_misc_hi
  unfold totalBolts railingBolts nonRailingBolts
  omega

/-- Unconditional refutation of NileCity 105,6 (`7 428 954`) in 2026:
Even without assuming `boltsPerPost = 5`, the upper bound is >70x smaller. -/
theorem nilecity_refuted_unconditional (m : BridgeModel) :
    m.totalBolts ≠ nileCityClaim ∧ m.totalBolts * 70 < nileCityClaim := by
  have ⟨_, hhi⟩ := m.total_bolts_bounds_unconditional
  unfold nileCityClaim
  omega

/-- Refutation of NileCity 105,6 (`7 428 954`) in 2026 under `boltsPerPost = 5`:
Strictly more than 75x smaller. -/
theorem nilecity_refuted (m : BridgeModel) (h5 : m.boltsPerPost = 5) :
    m.totalBolts ≠ nileCityClaim ∧ m.totalBolts * 75 < nileCityClaim := by
  have ⟨_, hhi⟩ := m.total_bolts_bounds h5
  unfold nileCityClaim
  omega

/-- Unconditional refutation of the unsourced "~20 000" folklore claim in 2026:
Even with only 4 visible bolts/post, the lower bound is strictly >3.6x larger. -/
theorem blog_20k_refuted_unconditional (m : BridgeModel) :
    18 * blogTriviaClaim < 5 * m.totalBolts := by
  have ⟨hlo, _⟩ := m.total_bolts_bounds_unconditional
  unfold blogTriviaClaim
  omega

/-- Refutation of "~20 000" in 2026 under `boltsPerPost = 5`: strictly >3.95x larger. -/
theorem blog_20k_refuted (m : BridgeModel) (h5 : m.boltsPerPost = 5) :
    79 * blogTriviaClaim < 20 * m.totalBolts := by
  have ⟨hlo, _⟩ := m.total_bolts_bounds h5
  unfold blogTriviaClaim
  omega

/-- Unconditionally (from the 4 directly visible bolts/post alone), post-to-rail
fasteners exceed 27 400 (>1.37x the 20 000 folklore claim). -/
theorem post_bolts_alone_beat_20k (m : BridgeModel) :
    27400 ≤ m.postBolts ∧ blogTriviaClaim < m.postBolts := by
  have ⟨hlo, _⟩ := m.postBolts_bounds
  unfold blogTriviaClaim
  omega

/-- Unconditional Dominance Theorem: Even with only 4 visible bolts/post combined
with maximum everything else, bridge railings strictly exceed 50% of all >= M8
fasteners on Ölandsbron in 2026. -/
theorem railings_strict_majority (m : BridgeModel) :
    m.totalBolts < 2 * m.railingBolts := by
  have ⟨hr1, _⟩ := m.railingBolts_bounds
  have ⟨_, hn2⟩ := m.nonRailingBolts_bounds
  unfold totalBolts
  omega

end BridgeModel

/-- Non-vacuity witness: our central 2026 Base Case model satisfies every empirical
constraint, proving the hypotheses are consistent and the theorems non-vacuous. -/
def baseModel : BridgeModel where
  posts := 6916
  boltsPerPost := 5
  splices := 1225
  footplateBolts := 0
  poles := 348
  boltsPerPole := 8
  bearings := 310
  boltsPerBearing := 10
  boltsPerJoint := 60
  drainageBolts := 2736
  cableTrayBolts := 21667
  cathodeRodBolts := 2743
  miscBolts := 1400
  h_posts_lo := by decide
  h_posts_hi := by decide
  h_bpp_lo := by decide
  h_bpp_hi := by decide
  h_splices_lo := by decide
  h_splices_hi := by decide
  h_foot_hi := by decide
  h_poles_lo := by decide
  h_poles_hi := by decide
  h_pole_lo := by decide
  h_pole_hi := by decide
  h_bear_lo := by decide
  h_bear_hi := by decide
  h_bpb_lo := by decide
  h_bpb_hi := by decide
  h_joint_lo := by decide
  h_joint_hi := by decide
  h_drain_lo := by decide
  h_drain_hi := by decide
  h_tray_lo := by decide
  h_tray_hi := by decide
  h_rod_lo := by decide
  h_rod_hi := by decide
  h_misc_lo := by decide
  h_misc_hi := by decide

theorem baseModel_exact_total : baseModel.totalBolts = 87300 := by decide

/-!
## Historical Verification: 24 January 1995 (*NileCity 105,6*, Episode 2)

On the night Rude Boy Stig & Bad Boy Rune asked *"Hur många bultar finns det i
Ölandsbron?"* on SVT1 (24 Jan 1995), the only major renovation since 1972 had been
casting 500 mm reinforced-concrete shells around 112 low-bridge piers (1990–1994,
RISE Rapport `P119184` p. 58; `diva2:1480023` p. 25) — pure concrete and rebar, zero
permanent bolts. The 2003–2005 edge-beam replacement (2 500 m), 2009–2019
cathodic-protection cable trays / `Ahlsell HGS A4` cathode rods, and 2016–2019
high-bridge Y-shaped exterior downspouts did not yet exist (`footplateBolts = 0`,
`cableTrayBolts = 0`, `cathodeRodBolts = 0`).

Note: Because the `310` (Vägverket 2004) vs. `340` (RISE 2025/2026) bearing count
is a counting-definition difference rather than post-1995 added bearings, we retain
`310 ≤ bearings ≤ 340` symmetrically in `BridgeModel1995`.
-/

/-- Any empirically admissible instantiation of Ölandsbron's >= M8 fasteners
on 24 January 1995 (*NileCity 105,6*, Ep. 2 broadcast night). -/
structure BridgeModel1995 where
  -- A. Bridge railings (12 144 m; 100% original 1972 cast-in posts -> 0 footplates)
  posts : Nat
  boltsPerPost : Nat
  splices : Nat
  -- B. Lighting (344–350 original 1972 one-piece bent poles, 4-bolt flange)
  poles : Nat
  boltsPerPole : Nat
  -- C. Bearings (310–340; same Vägverket/RISE definition span as 2026)
  bearings : Nat
  boltsPerBearing : Nat
  -- D. Expansion joints (19 original 1972 joints; conservative 40–90 pending 1972 drawing)
  boltsPerJoint : Nat
  -- E. Low-bridge drainage (pre-2016-19 high-bridge Y-drains) + static signs & box interior
  drainageBolts : Nat
  miscBolts : Nat
  -- Empirical hypotheses
  h_posts_lo : 6850 ≤ posts
  h_posts_hi : posts ≤ 6980
  h_bpp_lo : 4 ≤ boltsPerPost
  h_bpp_hi : boltsPerPost ≤ 6
  h_splices_lo : 1189 ≤ splices
  h_splices_hi : splices ≤ 1260
  h_poles_lo : 344 ≤ poles
  h_poles_hi : poles ≤ 350
  h_pole_lo : 7 ≤ boltsPerPole
  h_pole_hi : boltsPerPole ≤ 10
  h_bear_lo : 310 ≤ bearings
  h_bear_hi : bearings ≤ 340
  h_bpb_lo : 8 ≤ boltsPerBearing
  h_bpb_hi : boltsPerBearing ≤ 12
  h_joint_lo : 40 ≤ boltsPerJoint
  h_joint_hi : boltsPerJoint ≤ 90
  h_drain_lo : 1896 ≤ drainageBolts
  h_drain_hi : drainageBolts ≤ 3114
  h_misc_lo : 600 ≤ miscBolts
  h_misc_hi : miscBolts ≤ 1300

namespace BridgeModel1995

def postBolts (m : BridgeModel1995) : Nat := m.posts * m.boltsPerPost
def spliceBolts (m : BridgeModel1995) : Nat := m.splices * spliceBoltsPerSection
def railingBolts (m : BridgeModel1995) : Nat := m.postBolts + m.spliceBolts
def lightingBolts (m : BridgeModel1995) : Nat := m.poles * m.boltsPerPole
def bearingBolts (m : BridgeModel1995) : Nat := m.bearings * m.boltsPerBearing
def jointBolts (m : BridgeModel1995) : Nat := expansionJoints * m.boltsPerJoint

def nonRailingBolts (m : BridgeModel1995) : Nat :=
  m.lightingBolts + m.bearingBolts + m.jointBolts + m.drainageBolts + m.miscBolts

def totalBolts (m : BridgeModel1995) : Nat := m.railingBolts + m.nonRailingBolts

theorem postBolts_1995_bounds (m : BridgeModel1995) :
    27400 ≤ m.postBolts ∧ m.postBolts ≤ 41880 := by
  refine ⟨?_, ?_⟩
  · simpa [postBolts] using Nat.mul_le_mul m.h_posts_lo m.h_bpp_lo
  · simpa [postBolts] using Nat.mul_le_mul m.h_posts_hi m.h_bpp_hi

theorem postBolts_1995_bounds_std5 (m : BridgeModel1995) (h5 : m.boltsPerPost = 5) :
    34250 ≤ m.postBolts ∧ m.postBolts ≤ 34900 := by
  have h1 := m.h_posts_lo
  have h2 := m.h_posts_hi
  unfold postBolts
  rw [h5]
  omega

theorem railingBolts_1995_bounds (m : BridgeModel1995) :
    44046 ≤ m.railingBolts ∧ m.railingBolts ≤ 59520 := by
  have ⟨hp1, hp2⟩ := m.postBolts_1995_bounds
  have hs1 := m.h_splices_lo; have hs2 := m.h_splices_hi
  unfold railingBolts spliceBolts spliceBoltsPerSection
  omega

theorem railingBolts_1995_bounds_std5 (m : BridgeModel1995) (h5 : m.boltsPerPost = 5) :
    50896 ≤ m.railingBolts ∧ m.railingBolts ≤ 52540 := by
  have ⟨hp1, hp2⟩ := m.postBolts_1995_bounds_std5 h5
  have hs1 := m.h_splices_lo; have hs2 := m.h_splices_hi
  unfold railingBolts spliceBolts spliceBoltsPerSection
  omega

theorem lightingBolts_1995_bounds (m : BridgeModel1995) :
    2408 ≤ m.lightingBolts ∧ m.lightingBolts ≤ 3500 := by
  refine ⟨?_, ?_⟩
  · simpa [lightingBolts] using Nat.mul_le_mul m.h_poles_lo m.h_pole_lo
  · simpa [lightingBolts] using Nat.mul_le_mul m.h_poles_hi m.h_pole_hi

theorem bearingBolts_1995_bounds (m : BridgeModel1995) :
    2480 ≤ m.bearingBolts ∧ m.bearingBolts ≤ 4080 := by
  refine ⟨?_, ?_⟩
  · simpa [bearingBolts] using Nat.mul_le_mul m.h_bear_lo m.h_bpb_lo
  · simpa [bearingBolts] using Nat.mul_le_mul m.h_bear_hi m.h_bpb_hi

theorem nonRailingBolts_1995_bounds (m : BridgeModel1995) :
    8144 ≤ m.nonRailingBolts ∧ m.nonRailingBolts ≤ 13704 := by
  have ⟨hl1, hl2⟩ := m.lightingBolts_1995_bounds
  have ⟨hb1, hb2⟩ := m.bearingBolts_1995_bounds
  have hj1 := m.h_joint_lo; have hj2 := m.h_joint_hi
  have hd1 := m.h_drain_lo; have hd2 := m.h_drain_hi
  have hm1 := m.h_misc_lo;  have hm2 := m.h_misc_hi
  unfold nonRailingBolts jointBolts expansionJoints
  omega

/-- Unconditional Photo-Only 1995 Theorem (`4 ≤ boltsPerPost ≤ 6`):
`52 190 ≤ totalBolts ≤ 73 224`. -/
theorem total_bolts_1995_bounds_unconditional (m : BridgeModel1995) :
    52190 ≤ m.totalBolts ∧ m.totalBolts ≤ 73224 := by
  have ⟨hr1, hr2⟩ := m.railingBolts_1995_bounds
  have ⟨hn1, hn2⟩ := m.nonRailingBolts_1995_bounds
  unfold totalBolts
  omega

/-- Main 1995 Theorem under `boltsPerPost = 5`:
`59 040 ≤ totalBolts ≤ 66 244` (±5.8% around midpoint 62 642). -/
theorem total_bolts_1995_bounds (m : BridgeModel1995) (h5 : m.boltsPerPost = 5) :
    59040 ≤ m.totalBolts ∧ m.totalBolts ≤ 66244 := by
  have ⟨hr1, hr2⟩ := m.railingBolts_1995_bounds_std5 h5
  have ⟨hn1, hn2⟩ := m.nonRailingBolts_1995_bounds
  unfold totalBolts
  omega

/-- Unconditional 1995 refutation of NileCity 105,6 (`7 428 954`):
Even without assuming `boltsPerPost = 5`, strictly >101x too high on broadcast night. -/
theorem nilecity_1995_refuted_unconditional (m : BridgeModel1995) :
    m.totalBolts ≠ nileCityClaim ∧ m.totalBolts * 101 < nileCityClaim := by
  have ⟨_, hhi⟩ := m.total_bolts_1995_bounds_unconditional
  unfold nileCityClaim
  omega

/-- 1995 refutation of NileCity 105,6 under `boltsPerPost = 5`: strictly >112x too high. -/
theorem nilecity_1995_refuted (m : BridgeModel1995) (h5 : m.boltsPerPost = 5) :
    m.totalBolts ≠ nileCityClaim ∧ m.totalBolts * 112 < nileCityClaim := by
  have ⟨_, hhi⟩ := m.total_bolts_1995_bounds h5
  unfold nileCityClaim
  omega

/-- Unconditional 1995 refutation of "~20 000": strictly >2.6x too low even with 4 bolts/post. -/
theorem blog_20k_1995_refuted_unconditional (m : BridgeModel1995) :
    13 * blogTriviaClaim < 5 * m.totalBolts := by
  have ⟨hlo, _⟩ := m.total_bolts_1995_bounds_unconditional
  unfold blogTriviaClaim
  omega

/-- 1995 refutation of "~20 000" under `boltsPerPost = 5`: strictly >2.95x too low. -/
theorem blog_20k_1995_refuted (m : BridgeModel1995) (h5 : m.boltsPerPost = 5) :
    59 * blogTriviaClaim < 20 * m.totalBolts := by
  have ⟨hlo, _⟩ := m.total_bolts_1995_bounds h5
  unfold blogTriviaClaim
  omega

/-- Unconditional 1995 Dominance Theorem: Even with only 4 visible bolts/post combined
with maximum everything else, bridge railings strictly exceeded 75% of all >= M8
fasteners on Ölandsbron in January 1995. -/
theorem railings_1995_three_quarters (m : BridgeModel1995) :
    3 * m.totalBolts < 4 * m.railingBolts := by
  have ⟨hr1, _⟩ := m.railingBolts_1995_bounds
  have ⟨_, hn2⟩ := m.nonRailingBolts_1995_bounds
  unfold totalBolts
  omega

end BridgeModel1995

/-- Cross-Era Theorem (shared unknown `boltsPerPost`, since the 1972 railing stayed in place):
Even without assuming whether `boltsPerPost` is 4, 5, or 6, Ölandsbron strictly gained at
least 12 924 fasteners (>= M8) between 1995 and 2026. -/
theorem bridge_gained_bolts_1995_to_2026_same_bpp
    (m95 : BridgeModel1995) (m26 : BridgeModel)
    (heq : m95.boltsPerPost = m26.boltsPerPost) :
    m95.totalBolts + 12924 ≤ m26.totalBolts := by
  have hp95_hi := m95.h_posts_hi
  have hp26_lo := m26.h_posts_lo
  have hb_lo := m26.h_bpp_lo
  have hb_hi := m26.h_bpp_hi
  have hs95_hi := m95.h_splices_hi
  have hs26_lo := m26.h_splices_lo
  have ⟨hn95_lo, hn95_hi⟩ := m95.nonRailingBolts_1995_bounds
  have ⟨hn26_lo, hn26_hi⟩ := m26.nonRailingBolts_bounds
  have hdiff : m95.posts * m26.boltsPerPost ≤ m26.posts * m26.boltsPerPost + 780 := by
    have h1 : m95.posts ≤ m26.posts + 130 := by omega
    have h2 : m95.posts * m26.boltsPerPost ≤ (m26.posts + 130) * m26.boltsPerPost :=
      Nat.mul_le_mul_right m26.boltsPerPost h1
    have h3 : 130 * m26.boltsPerPost ≤ 780 := by omega
    rw [Nat.add_mul] at h2
    omega
  unfold BridgeModel1995.totalBolts BridgeModel1995.railingBolts
    BridgeModel1995.postBolts BridgeModel1995.spliceBolts
    BridgeModel.totalBolts BridgeModel.railingBolts
    BridgeModel.postBolts BridgeModel.spliceBolts spliceBoltsPerSection
  rw [heq]
  omega

/-- Cross-Era Theorem under `boltsPerPost = 5`: Ölandsbron strictly gained at least
13 054 fasteners (>= M8) between 1995 and 2026. -/
theorem bridge_gained_bolts_1995_to_2026
    (m95 : BridgeModel1995) (m26 : BridgeModel)
    (h95 : m95.boltsPerPost = 5) (h26 : m26.boltsPerPost = 5) :
    m95.totalBolts + 13054 ≤ m26.totalBolts := by
  have ⟨_, h95hi⟩ := m95.total_bolts_1995_bounds h95
  have ⟨h26lo, _⟩ := m26.total_bolts_bounds h26
  omega

/-- Non-vacuity witness for 24 January 1995. -/
def baseModel1995 : BridgeModel1995 where
  posts := 6916
  boltsPerPost := 5
  splices := 1225
  poles := 348
  boltsPerPole := 8
  bearings := 310
  boltsPerBearing := 10
  boltsPerJoint := 60
  drainageBolts := 2624
  miscBolts := 900
  h_posts_lo := by decide
  h_posts_hi := by decide
  h_bpp_lo := by decide
  h_bpp_hi := by decide
  h_splices_lo := by decide
  h_splices_hi := by decide
  h_poles_lo := by decide
  h_poles_hi := by decide
  h_pole_lo := by decide
  h_pole_hi := by decide
  h_bear_lo := by decide
  h_bear_hi := by decide
  h_bpb_lo := by decide
  h_bpb_hi := by decide
  h_joint_lo := by decide
  h_joint_hi := by decide
  h_drain_lo := by decide
  h_drain_hi := by decide
  h_misc_lo := by decide
  h_misc_hi := by decide

theorem baseModel1995_exact_total : baseModel1995.totalBolts = 62278 := by decide

theorem base_bolts_added_since_1995 :
    baseModel.totalBolts - baseModel1995.totalBolts = 25022 := by decide

end OlandsbronBolts

/-!
# Formal Verification of the Bolt Count of Ölandsbron (Bro 8-200-1)

Machine-checked Lean 4 proof establishing tight upper and lower bounds on the
number of >= M10 structural and equipment fasteners in Ölandsbron, given the
empirically verified engineering facts from:

- Vägverket Bro H200 (2004) / OTBbu Bro 8-200-1 (2009) via LiU thesis `diva2:373297`
- RISE Research Institutes of Sweden (2025/2026) via `diva2:2051441`
- Vägverket standard bridge-railing drawing series `583:2S-bx` / `583:2S-bä`
  (FMK Trafikprodukter `Manual-FMK-WB-12-FP-P-18-2015.pdf`, Figur 2–3 & Section A-A):
  proves the hidden `UNP 120` top-rail post attachment is 1 × `M20x110` bolt per post,
  and the top-rail splice plate uses 4 bolts from underneath.
- 22 MP photography (`Ölandsbron 05.jpg`, 2020), Layher/NCC 2025 Span 49 underside
  photography (`Olandsbron_HA-artikel4.webp` confirming 4-bolt cable-tray brackets),
  Wikimedia Commons (2006–2018), Flickr (2022–2026), and Kalmar läns museum 1972 archive.

Zero external dependencies. Zero `sorry`. Zero custom axioms.
-/

namespace OlandsbronBolts

/-- Exact geometric constants verified from Vägverket / RISE / FMK / pixel counts. -/
def bridgeLengthCm : Nat := 607200       -- 6 072.00 m
def railingLengthCm : Nat := 2 * bridgeLengthCm -- 12 144.00 m (two outer edges)
def poleSpacingCm : Nat := 3500          -- 35.00 m exact (diva2:373297 p. 4)
def baysPerPole : Nat := 20              -- 20 bays/pole on high (2013) & low (2026) bridge
def postSpacingCm : Nat := poleSpacingCm / baysPerPole
def boltsPerPostExact : Nat := 5         -- 2 W-beam + 2 middle + 1 M20x110 inside UNP top rail (583:2S-bx)
def spliceBoltsPerSection : Nat := 14    -- 6 W-beam + 4 middle + 4 top (22 MP ob_05.jpg & 583:2S-bä)
def lightingPolesOnBridge : Nat := 348   -- 174 opposite pairs along 6 072 m
def expansionJoints : Nat := 19          -- Maurer D180-D360 (exact)

/-- Pop-culture and trivia benchmarks to formally refute. -/
def nileCityClaim : Nat := 7428954       -- NileCity 105,6 (1995)
def blogTriviaClaim : Nat := 20000       -- Unsourced Swedish trivia blogs

theorem post_spacing_exact : postSpacingCm = 175 := by decide

theorem nominal_post_count : railingLengthCm / postSpacingCm = 6939 := by decide

/-- Any empirically admissible instantiation of Ölandsbron's >= M10 fasteners.
Every bound is directly backed by CASE.md and SOURCES.md. -/
structure BridgeModel where
  -- A. Bridge railings (12 144 m)
  posts : Nat
  splices : Nat
  footplateBolts : Nat
  -- B. Lighting (348 poles)
  boltsPerPole : Nat
  -- C. Bearings (310–340 units)
  bearings : Nat
  boltsPerBearing : Nat
  -- D. Expansion joints (19 Maurer D180-D360)
  boltsPerJoint : Nat
  -- E. Drainage, under-deck cable trays, cathode rods, signs & box interior
  drainageBolts : Nat
  cableTrayBolts : Nat
  cathodeRodBolts : Nat
  miscBolts : Nat
  -- Empirical hypotheses
  h_posts_lo : 6750 ≤ posts
  h_posts_hi : posts ≤ 7000
  h_splices_lo : 1164 ≤ splices
  h_splices_hi : splices ≤ 1346
  h_foot_hi : footplateBolts ≤ 5714
  h_pole_lo : 8 ≤ boltsPerPole
  h_pole_hi : boltsPerPole ≤ 12
  h_bear_lo : 310 ≤ bearings
  h_bear_hi : bearings ≤ 340
  h_bpb_lo : 8 ≤ boltsPerBearing
  h_bpb_hi : boltsPerBearing ≤ 12
  h_joint_lo : 40 ≤ boltsPerJoint
  h_joint_hi : boltsPerJoint ≤ 90
  h_drain_lo : 2100 ≤ drainageBolts
  h_drain_hi : drainageBolts ≤ 3600
  h_tray_lo : 14114 ≤ cableTrayBolts
  h_tray_hi : cableTrayBolts ≤ 21975
  h_rod_lo : 2200 ≤ cathodeRodBolts
  h_rod_hi : cathodeRodBolts ≤ 3200
  h_misc_lo : 800 ≤ miscBolts
  h_misc_hi : miscBolts ≤ 2500

namespace BridgeModel

def postBolts (m : BridgeModel) : Nat := m.posts * boltsPerPostExact
def spliceBolts (m : BridgeModel) : Nat := m.splices * spliceBoltsPerSection
def railingBolts (m : BridgeModel) : Nat := m.postBolts + m.spliceBolts + m.footplateBolts
def lightingBolts (m : BridgeModel) : Nat := lightingPolesOnBridge * m.boltsPerPole
def bearingBolts (m : BridgeModel) : Nat := m.bearings * m.boltsPerBearing
def jointBolts (m : BridgeModel) : Nat := expansionJoints * m.boltsPerJoint

def nonRailingBolts (m : BridgeModel) : Nat :=
  m.lightingBolts + m.bearingBolts + m.jointBolts +
  m.drainageBolts + m.cableTrayBolts + m.cathodeRodBolts + m.miscBolts

def totalBolts (m : BridgeModel) : Nat := m.railingBolts + m.nonRailingBolts

theorem postBolts_bounds (m : BridgeModel) :
    33750 ≤ m.postBolts ∧ m.postBolts ≤ 35000 := by
  have h1 := m.h_posts_lo
  have h2 := m.h_posts_hi
  unfold postBolts boltsPerPostExact
  omega

theorem spliceBolts_bounds (m : BridgeModel) :
    16296 ≤ m.spliceBolts ∧ m.spliceBolts ≤ 18844 := by
  have h1 := m.h_splices_lo
  have h2 := m.h_splices_hi
  unfold spliceBolts spliceBoltsPerSection
  omega

theorem railingBolts_bounds (m : BridgeModel) :
    50046 ≤ m.railingBolts ∧ m.railingBolts ≤ 59558 := by
  have ⟨hp1, hp2⟩ := m.postBolts_bounds
  have ⟨hs1, hs2⟩ := m.spliceBolts_bounds
  have hf := m.h_foot_hi
  unfold railingBolts
  omega

theorem lightingBolts_bounds (m : BridgeModel) :
    2784 ≤ m.lightingBolts ∧ m.lightingBolts ≤ 4176 := by
  have h1 := m.h_pole_lo
  have h2 := m.h_pole_hi
  unfold lightingBolts lightingPolesOnBridge
  omega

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
    25238 ≤ m.nonRailingBolts ∧ m.nonRailingBolts ≤ 41241 := by
  have ⟨hl1, hl2⟩ := m.lightingBolts_bounds
  have ⟨hb1, hb2⟩ := m.bearingBolts_bounds
  have ⟨hj1, hj2⟩ := m.jointBolts_bounds
  have hd1 := m.h_drain_lo; have hd2 := m.h_drain_hi
  have ht1 := m.h_tray_lo;  have ht2 := m.h_tray_hi
  have hr1 := m.h_rod_lo;   have hr2 := m.h_rod_hi
  have hm1 := m.h_misc_lo;  have hm2 := m.h_misc_hi
  unfold nonRailingBolts
  omega

/-- Main Theorem: Every admissible model of Ölandsbron has between
75 284 and 100 799 structural and equipment fasteners (>= M10) — ±14.5%. -/
theorem total_bolts_bounds (m : BridgeModel) :
    75284 ≤ m.totalBolts ∧ m.totalBolts ≤ 100799 := by
  have ⟨hr1, hr2⟩ := m.railingBolts_bounds
  have ⟨hn1, hn2⟩ := m.nonRailingBolts_bounds
  unfold totalBolts
  omega

/-- Formal refutation of NileCity 105,6 (7 428 954):
Even the worst-case upper bound is more than 73x smaller. -/
theorem nilecity_refuted (m : BridgeModel) :
    m.totalBolts ≠ nileCityClaim ∧ m.totalBolts * 73 < nileCityClaim := by
  have ⟨_, hhi⟩ := m.total_bolts_bounds
  unfold nileCityClaim
  omega

/-- Formal refutation of the unsourced "~20 000" trivia claim:
Even the worst-case lower bound is strictly more than 3.75x larger. -/
theorem blog_20k_refuted (m : BridgeModel) :
    15 * blogTriviaClaim < 4 * m.totalBolts := by
  have ⟨hlo, _⟩ := m.total_bolts_bounds
  unfold blogTriviaClaim
  omega

/-- Even post-to-rail fasteners alone exceed 33 750 (>1.68x the 20 000 claim). -/
theorem post_bolts_alone_beat_20k (m : BridgeModel) :
    33750 ≤ m.postBolts ∧ blogTriviaClaim < m.postBolts := by
  have ⟨hlo, _⟩ := m.postBolts_bounds
  unfold blogTriviaClaim
  omega

/-- Dominance Theorem: Even under the adversarial worst case (minimum railings
combined with maximum everything else), bridge railings strictly exceed 50%
of all >= M10 fasteners on Ölandsbron. -/
theorem railings_strict_majority (m : BridgeModel) :
    m.totalBolts < 2 * m.railingBolts := by
  have ⟨hr1, _⟩ := m.railingBolts_bounds
  have ⟨_, hn2⟩ := m.nonRailingBolts_bounds
  unfold totalBolts
  omega

end BridgeModel

/-- Non-vacuity witness: our central Base Case model satisfies every empirical
constraint, proving the hypotheses are consistent and the theorems non-vacuous. -/
def baseModel : BridgeModel where
  posts := 6939
  splices := 1262
  footplateBolts := 0
  boltsPerPole := 10
  bearings := 310
  boltsPerBearing := 10
  boltsPerJoint := 60
  drainageBolts := 2800
  cableTrayBolts := 17371
  cathodeRodBolts := 2700
  miscBolts := 1500
  h_posts_lo := by decide
  h_posts_hi := by decide
  h_splices_lo := by decide
  h_splices_hi := by decide
  h_foot_hi := by decide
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

theorem baseModel_exact_total : baseModel.totalBolts = 84454 := by decide

end OlandsbronBolts

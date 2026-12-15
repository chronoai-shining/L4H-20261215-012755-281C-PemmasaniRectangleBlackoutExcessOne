import Mathlib

/-- A point on a grid with `n` rows and `m` columns, in column-row order. -/
abbrev RectangleBlackoutExcessOneGridPoint (n m : ℕ) := Fin m × Fin n

private def rectangleBlackoutExcessOneColumn {n m : ℕ} (p : RectangleBlackoutExcessOneGridPoint n m) : ℤ := p.1.val

private def rectangleBlackoutExcessOneRow {n m : ℕ} (p : RectangleBlackoutExcessOneGridPoint n m) : ℤ := p.2.val

/-- The two edges from `a` to `b` and `c` are perpendicular, with `d` opposite `a`. -/
def RectangleBlackoutExcessOneIsRectangle {n m : ℕ} (corners : Finset (RectangleBlackoutExcessOneGridPoint n m)) : Prop :=
  ∃ a b c d : RectangleBlackoutExcessOneGridPoint n m,
    corners = {a, b, c, d} ∧
    a ≠ b ∧ a ≠ c ∧ a ≠ d ∧ b ≠ c ∧ b ≠ d ∧ c ≠ d ∧
    rectangleBlackoutExcessOneColumn a + rectangleBlackoutExcessOneColumn d = rectangleBlackoutExcessOneColumn b + rectangleBlackoutExcessOneColumn c ∧
    rectangleBlackoutExcessOneRow a + rectangleBlackoutExcessOneRow d = rectangleBlackoutExcessOneRow b + rectangleBlackoutExcessOneRow c ∧
    (rectangleBlackoutExcessOneColumn b - rectangleBlackoutExcessOneColumn a) * (rectangleBlackoutExcessOneColumn c - rectangleBlackoutExcessOneColumn a) +
      (rectangleBlackoutExcessOneRow b - rectangleBlackoutExcessOneRow a) * (rectangleBlackoutExcessOneRow c - rectangleBlackoutExcessOneRow a) = 0

/-- Two rectangles with the same visible corners must have the same corner set. -/
def RectangleBlackoutExcessOneValidBlackout {n m : ℕ} (blackout : Finset (RectangleBlackoutExcessOneGridPoint n m)) : Prop :=
  ∀ first second : Finset (RectangleBlackoutExcessOneGridPoint n m),
    RectangleBlackoutExcessOneIsRectangle first → RectangleBlackoutExcessOneIsRectangle second →
      first \ blackout = second \ blackout → first = second

def RectangleBlackoutExcessOneIsMaximum (n m size : ℕ) : Prop :=
  (∃ blackout : Finset (RectangleBlackoutExcessOneGridPoint n m),
    RectangleBlackoutExcessOneValidBlackout blackout ∧ blackout.card = size) ∧
  ∀ blackout : Finset (RectangleBlackoutExcessOneGridPoint n m),
    RectangleBlackoutExcessOneValidBlackout blackout → blackout.card ≤ size

/-- Pemmasani's Excess-1 conjecture, with the exceptions invariant under transposition. -/
def wishpool_target_prop : Prop :=
  ∀ n m : ℕ, 4 ≤ min n m →
    RectangleBlackoutExcessOneIsMaximum n m
      (if min n m = 4 ∧ (max n m = 4 ∨ max n m = 5) then n + m - 1 else n + m)

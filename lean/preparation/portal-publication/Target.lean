import Mathlib.Data.Fin.Basic

/-- Finite simple digraphs on `Fin n` may have both arcs between two vertices. -/
structure LeiLiuMagnantShiProblem10.Digraph (n : Nat) where
  arc : Fin n → Fin n → Prop
  loopless : ∀ v, ¬ arc v v

/-- A directed path of length `length`, with distinct vertices. -/
structure LeiLiuMagnantShiProblem10.Path {n : Nat} (D : LeiLiuMagnantShiProblem10.Digraph n)
    (u v : Fin n) (length : Nat) where
  vertex : Fin (length + 1) → Fin n
  first : vertex 0 = u
  last : vertex (Fin.last length) = v
  injective : Function.Injective vertex
  arc : ∀ i : Fin length, D.arc (vertex i.castSucc) (vertex i.succ)

def LeiLiuMagnantShiProblem10.Path.isGeodesic {n length : Nat}
    {D : LeiLiuMagnantShiProblem10.Digraph n} {u v : Fin n}
    (_p : LeiLiuMagnantShiProblem10.Path D u v length) : Prop :=
  ∀ shorter : Nat, Nonempty (LeiLiuMagnantShiProblem10.Path D u v shorter) → length ≤ shorter

abbrev LeiLiuMagnantShiProblem10.Digraph.Arc {n : Nat} (D : LeiLiuMagnantShiProblem10.Digraph n) :=
  {e : Fin n × Fin n // D.arc e.1 e.2}

def LeiLiuMagnantShiProblem10.Path.arcColours {n length colours : Nat}
    {D : LeiLiuMagnantShiProblem10.Digraph n} {u v : Fin n}
    (p : LeiLiuMagnantShiProblem10.Path D u v length)
    (colour : D.Arc → Fin colours) (i : Fin length) : Fin colours :=
  colour ⟨(p.vertex i.castSucc, p.vertex i.succ), p.arc i⟩

def LeiLiuMagnantShiProblem10.Path.internalColours {n length colours : Nat}
    {D : LeiLiuMagnantShiProblem10.Digraph n} {u v : Fin n}
    (p : LeiLiuMagnantShiProblem10.Path D u v length)
    (colour : Fin n → Fin colours) (i : Fin (length - 1)) : Fin colours :=
  colour (p.vertex ⟨i.val + 1, by omega⟩)

/-- Upper bound on the strong rainbow arc-connection number. -/
def LeiLiuMagnantShiProblem10.Digraph.hasStrongArcColouring {n : Nat}
    (D : LeiLiuMagnantShiProblem10.Digraph n) (colours : Nat) : Prop :=
  ∃ colour : D.Arc → Fin colours,
    ∀ u v, ∃ (length : Nat) (p : LeiLiuMagnantShiProblem10.Path D u v length),
      p.isGeodesic ∧ Function.Injective (p.arcColours colour)

/-- Upper bound on the strong rainbow vertex-connection number. -/
def LeiLiuMagnantShiProblem10.Digraph.hasStrongVertexColouring {n : Nat}
    (D : LeiLiuMagnantShiProblem10.Digraph n) (colours : Nat) : Prop :=
  ∃ colour : Fin n → Fin colours,
    ∀ u v, ∃ (length : Nat) (p : LeiLiuMagnantShiProblem10.Path D u v length),
      p.isGeodesic ∧ Function.Injective (p.internalColours colour)

/-- Upper bound on the strong total rainbow connection number. -/
def LeiLiuMagnantShiProblem10.Digraph.hasStrongTotalColouring {n : Nat}
    (D : LeiLiuMagnantShiProblem10.Digraph n) (colours : Nat) : Prop :=
  ∃ (arcColour : D.Arc → Fin colours) (vertexColour : Fin n → Fin colours),
    ∀ u v, ∃ (length : Nat) (p : LeiLiuMagnantShiProblem10.Path D u v length),
      p.isGeodesic ∧
        Function.Injective (Sum.elim (p.arcColours arcColour) (p.internalColours vertexColour))

/-- Lei–Liu–Magnant–Shi, Problem 10, second question, arXiv:1701.04283v2, p. 11. -/
def wishpool_target_prop : Prop :=
  ∃ bound : Nat, ∀ cutoff : Nat,
    ∃ (n : Nat) (D : LeiLiuMagnantShiProblem10.Digraph n),
      0 < n ∧ D.hasStrongArcColouring bound ∧ D.hasStrongVertexColouring bound ∧
        ¬ D.hasStrongTotalColouring cutoff

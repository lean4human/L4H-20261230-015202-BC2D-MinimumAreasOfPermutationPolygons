import Mathlib.Tactic.Linter.DirectoryDependency

abbrev Point288247 := Int × Int

def sub288247 (p q : Point288247) : Point288247 := (p.1-q.1,p.2-q.2)

def det288247 (p q : Point288247) : Int := p.1*q.2-p.2*q.1

def successor288247 {n : Nat} (i : Fin n) : Fin n :=
  ⟨(i.val+1)%n,Nat.mod_lt _ (Nat.zero_lt_of_lt i.isLt)⟩

def between288247 (den num : Int) : Prop :=
  if 0 < den then 0 ≤ num ∧ num ≤ den else den ≤ num ∧ num ≤ 0

def admissible288247 {n : Nat} (p : Fin n → Point288247) : Prop :=
  (∀ i, 1 ≤ (p i).1 ∧ (p i).1 ≤ Int.ofNat n ∧
        1 ≤ (p i).2 ∧ (p i).2 ≤ Int.ofNat n) ∧
  (∀ i j, i ≠ j → (p i).1 ≠ (p j).1 ∧ (p i).2 ≠ (p j).2) ∧
  ∀ i j, i ≠ j →
    let d := sub288247 (p (successor288247 i)) (p i)
    let e := sub288247 (p (successor288247 j)) (p j)
    let q := sub288247 (p j) (p i)
    let w := det288247 d e
    w ≠ 0 ∧ (successor288247 i ≠ j → successor288247 j ≠ i →
      ¬ (between288247 w (det288247 q e) ∧ between288247 w (det288247 q d)))

def twiceArea288247 {n : Nat} (p : Fin n → Point288247) : Nat :=
  Int.natAbs (((List.finRange n).map (fun i =>
    det288247 (p i) (p (successor288247 i)))).sum)

def minimum288247 (n a : Nat) : Prop :=
  (∃ p : Fin n → Point288247, admissible288247 p ∧ twiceArea288247 p = a) ∧
  (∀ p : Fin n → Point288247, admissible288247 p → a ≤ twiceArea288247 p)

def reportedAreas288247 : List Nat :=
  [3,2,3,8,9,7,9,8,11,12,12,13,14,14,15,16,17,18,19,20,21]

def sigg288247 : Fin 9 → Point288247 := fun i =>
  ([(1,1),(6,5),(9,7),(7,6),(3,3),(4,4),(8,9),(2,2),(5,8)] : List Point288247)[i.val]!

def catalogueDrawings288247 : List (List Point288247) := [
  [(1,1),(2,3),(3,2)],
  [(1,1),(3,4),(2,2),(4,3)],
  [(1,1),(4,5),(3,3),(2,2),(5,4)],
  [(1,1),(4,5),(3,3),(2,2),(5,4)],
  [(1,1),(4,6),(5,5),(3,4),(2,2),(6,3)],
  [(1,1),(4,6),(3,4),(5,5),(2,2),(6,3)],
  [(1,1),(3,7),(2,2),(4,4),(7,6),(5,3),(6,5)],
  [(1,2),(5,7),(2,3),(3,4),(7,6),(4,1),(6,5)],
  [(1,2),(2,3),(5,7),(3,4),(7,6),(4,1),(6,5)],
  [(1,2),(2,3),(5,5),(7,6),(4,1),(8,7),(3,4),(6,8)],
  [(1,2),(2,3),(7,6),(4,1),(8,7),(5,5),(3,4),(6,8)],
  [(1,2),(5,5),(7,6),(4,1),(8,7),(3,4),(2,3),(6,8)],
  [(1,2),(2,3),(6,8),(3,4),(8,7),(4,1),(7,6),(5,5)],
  [(1,1),(5,6),(7,9),(6,7),(3,3),(4,4),(9,8),(2,2),(8,5)],
  [(1,3),(5,6),(8,8),(3,1),(10,7),(4,2),(6,5),(9,9),(2,4),(7,10)],
  [(1,3),(5,6),(8,8),(6,5),(3,1),(10,7),(4,2),(9,9),(2,4),(7,10)],
  [(1,3),(7,10),(2,4),(5,6),(9,9),(6,5),(4,2),(10,7),(3,1),(8,8)],
  [(1,1),(4,3),(11,7),(2,2),(9,10),(6,6),(5,4),(10,11),(3,5),(8,9),(7,8)],
  [(1,2),(6,6),(9,8),(3,1),(10,9),(7,4),(11,10),(2,3),(4,5),(5,7),(8,11)]
]

def drawingMatches288247 (vertices : List Point288247) : Prop :=
  let p : Fin vertices.length → Point288247 := fun i => vertices[i.val]
  3 ≤ vertices.length ∧ vertices.length ≤ 11 ∧ admissible288247 p ∧
  twiceArea288247 p = reportedAreas288247[vertices.length-3]!

def wishpool_target_prop : Prop :=
  (∀ i : Fin 21, minimum288247 (i.val+3) (reportedAreas288247[i.val]!)) ∧
  (∀ vertices, vertices ∈ catalogueDrawings288247 → drawingMatches288247 vertices) ∧
  catalogueDrawings288247[2]! = catalogueDrawings288247[3]! ∧
  admissible288247 sigg288247 ∧ twiceArea288247 sigg288247 = 9


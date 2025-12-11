namespace Main6

structure Stream (α : Type) where
  get : Nat → Option α

namespace Stream

def fromGenerator {α : Type} (f : Nat → Option α) : Stream α :=
  ⟨f⟩

def take {α : Type} (n : Nat) (s : Stream α) : List α :=
  let rec aux (i : Nat) (acc : List α) : List α :=
    if i >= n then acc.reverse
    else match s.get i with
      | none => acc.reverse
      | some x => aux (i + 1) (x :: acc)
  aux 0 []

def filter {α : Type} (p : α → Bool) (s : Stream α) : Stream α :=
  let rec findNext (start : Nat) : Nat → Option α
    | 0 => none
    | fuel + 1 => 
      match s.get start with
      | none => none
      | some x => if p x then some x else findNext (start + 1) fuel
  ⟨fun i => findNext i 1000⟩

def nats : Stream Nat :=
  fromGenerator (fun n => some (n + 1))

end Stream

def sumOfDivisors (n : Nat) : Nat :=
  List.range n
  |> List.filter (fun d => d > 0 && n % d == 0)
  |> List.foldl (· + ·) 0

def isAbundant (n : Nat) : Bool :=
  sumOfDivisors n > n

def generateAbundants (limit : Nat) : List Nat :=
  Stream.nats
  |> Stream.filter (fun n => n < limit && isAbundant n)
  |> Stream.take limit

def sumOfNonAbundantSums (limit : Nat) : Nat :=
  let abundants := generateAbundants limit
  List.range limit
  |> List.filter (fun n => 
      n > 0 && not (abundants.any (fun a => a < n && abundants.contains (n - a))))
  |> List.foldl (· + ·) 0

end Main6

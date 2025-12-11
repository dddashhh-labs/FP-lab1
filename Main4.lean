namespace Main4

def sumOfDivisors (n : Nat) : Nat :=
  List.range n
  |> List.map (fun d => if d > 0 && n % d == 0 then d else 0)
  |> List.foldl (· + ·) 0

def isAbundant (n : Nat) : Bool :=
  sumOfDivisors n > n

def findAbundants (limit : Nat) : List Nat :=
  List.range limit
  |> List.map (fun n => (n, isAbundant n))
  |> List.filter (fun (_, abundant) => abundant)
  |> List.map (fun (n, _) => n)

def sumOfNonAbundantSums (limit : Nat) : Nat :=
  let abundants := findAbundants limit
  List.range limit
  |> List.map (fun n => 
      if n == 0 then 0
      else if abundants.any (fun a => a < n && abundants.contains (n - a)) then 0
      else n)
  |> List.foldl (· + ·) 0

end Main4

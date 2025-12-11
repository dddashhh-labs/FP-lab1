namespace Main

def generateDivisors (n : Nat) : List Nat :=
  List.range n

def filterDivisors (n : Nat) (candidates : List Nat) : List Nat :=
  candidates.filter (fun d => d > 0 && n % d == 0)

def sumDivisors (divisors : List Nat) : Nat :=
  divisors.foldl (· + ·) 0

def sumOfDivisors (n : Nat) : Nat :=
  generateDivisors n 
  |> filterDivisors n 
  |> sumDivisors

def isAbundant (n : Nat) : Bool :=
  sumOfDivisors n > n

def generateAbundants (limit : Nat) : List Nat :=
  List.range limit |> List.filter isAbundant

def canBeWrittenAsSumOfAbundants (abundants : List Nat) (n : Nat) : Bool :=
  abundants.any (fun a => a < n && abundants.contains (n - a))

def filterNonAbundantSums (limit : Nat) (abundants : List Nat) : List Nat :=
  List.range limit 
  |> List.filter (fun n => n > 0 && not (canBeWrittenAsSumOfAbundants abundants n))

def sumOfNonAbundantSums (limit : Nat) : Nat :=
  let abundants := generateAbundants limit
  filterNonAbundantSums limit abundants 
  |> List.foldl (· + ·) 0

end Main

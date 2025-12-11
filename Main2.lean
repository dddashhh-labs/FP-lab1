namespace Main2

def sumOfDivisors (n : Nat) : Nat :=
  let rec aux (d : Nat) (acc : Nat) : Nat :=
    if d >= n then acc
    else if n % d == 0 then
      aux (d + 1) (acc + d)
    else
      aux (d + 1) acc
  aux 1 0

def isAbundant (n : Nat) : Bool :=
  sumOfDivisors n > n

def findAbundants (limit : Nat) : List Nat :=
  let rec aux (n : Nat) (acc : List Nat) : List Nat :=
    if n >= limit then acc.reverse
    else if isAbundant n then
      aux (n + 1) (n :: acc)
    else
      aux (n + 1) acc
  aux 1 []

def canBeSum (abundants : List Nat) (n : Nat) : Bool :=
  let rec checkList (lst : List Nat) : Bool :=
    match lst with
    | [] => false
    | a :: rest => 
      if a >= n then false
      else if abundants.contains (n - a) then true
      else checkList rest
  checkList abundants

def sumOfNonAbundantSums (limit : Nat) : Nat :=
  let abundants := findAbundants limit
  let rec aux (n : Nat) (acc : Nat) : Nat :=
    if n >= limit then acc
    else if canBeSum abundants n then
      aux (n + 1) acc
    else
      aux (n + 1) (acc + n)
  aux 1 0

end Main2

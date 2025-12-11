namespace Main3

def sumOfDivisors (n : Nat) : Nat :=
  let rec aux (d : Nat) : Nat :=
    if d >= n then 0
    else if n % d == 0 then
      d + aux (d + 1)
    else
      aux (d + 1)
  aux 1

def isAbundant (n : Nat) : Bool :=
  sumOfDivisors n > n

def findAbundants (limit : Nat) : List Nat :=
  let rec aux (n : Nat) : List Nat :=
    if n >= limit then []
    else if isAbundant n then
      n :: aux (n + 1)
    else
      aux (n + 1)
  aux 1

def canBeSum (abundants : List Nat) (n : Nat) : Bool :=
  match abundants with
  | [] => false
  | a :: rest => 
    if a >= n then false
    else if abundants.contains (n - a) then true
    else canBeSum rest n

def sumOfNonAbundantSums (limit : Nat) : Nat :=
  let abundants := findAbundants limit
  let rec aux (n : Nat) : Nat :=
    if n >= limit then 0
    else if canBeSum abundants n then
      aux (n + 1)
    else
      n + aux (n + 1)
  aux 1

end Main3

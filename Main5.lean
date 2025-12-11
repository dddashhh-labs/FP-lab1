namespace Main5

def sumOfDivisors (n : Nat) : Nat := Id.run do
  let mut sum := 0
  for d in [1:n] do
    if n % d == 0 then
      sum := sum + d
  return sum

def isAbundant (n : Nat) : Bool :=
  sumOfDivisors n > n

def findAbundants (limit : Nat) : List Nat := Id.run do
  let mut abundants := []
  for n in [1:limit] do
    if isAbundant n then
      abundants := n :: abundants
  return abundants.reverse

def canBeSum (abundants : List Nat) (n : Nat) : Bool := Id.run do
  for a in abundants do
    if a >= n then
      break
    if abundants.contains (n - a) then
      return true
  return false

def sumOfNonAbundantSums (limit : Nat) : Nat := Id.run do
  let abundants := findAbundants limit
  let mut sum := 0
  for n in [1:limit] do
    if not (canBeSum abundants n) then
      sum := sum + n
  return sum

end Main5

namespace Problem8Main2

def largeNumber : String :=
  "73167176531330624919225119674426574742355349194934" ++
  "96239578318016984801869478851843" ++
  "85861560789112949495459501737958331952853208805511" ++
  "12540698747158523863050715693290963295227443043557" ++
  "66896648950445244523161731856403098711121722383113" ++
  "62229893423380308135336276614282806444486645238749" ++
  "30440772390713810515859307960866" ++
  "70172427121883998797908792274921901699720888093776" ++
  "65271220235421809751254540594752243" ++
  "52584907711670556013604839586446706324415722155397" ++
  "53697817977846174064955149290862569321978468622482" ++
  "83972241375657056057490414535100474" ++
  "82166370484403199890008895243450658541227588666881" ++
  "16427171479924442928230863465674813919123162824586" ++
  "17866458359124566529476545682848912883142607690042" ++
  "24219022671055626321111109370544217506941658960408" ++
  "07198403850962455445244284909188" ++
  "84580156166097919133875499200524063689912560717606" ++
  "05886116467109405077541002256983155200055935729725" ++
  "71636269561882670428252483600823257530420752963450"

def stringToDigits (s : String) : List Nat :=
  let rec aux (chars : List Char) (acc : List Nat) : List Nat :=
    match chars with
    | [] => acc.reverse
    | c :: rest =>
      match c.toString.toNat? with
      | some n => aux rest (n :: acc)
      | none => aux rest acc
  termination_by chars.length
  aux s.toList []

def productOfWindow (window : List Nat) : Nat :=
  let rec aux (lst : List Nat) (acc : Nat) : Nat :=
    match lst with
    | [] => acc
    | 0 :: _ => 0
    | x :: rest => aux rest (acc * x)
  termination_by lst.length
  aux window 1

def largestProduct (windowSize : Nat) : Nat :=
  let digits := stringToDigits largeNumber
  let maxPos := if digits.length >= windowSize then digits.length - windowSize else 0
  let rec findMax (pos : Nat) (maxProd : Nat) : Nat :=
    if pos > maxPos then 
      maxProd
    else
      let window := digits.drop pos |>.take windowSize
      let prod := productOfWindow window
      findMax (pos + 1) (max maxProd prod)
  termination_by maxPos + 1 - pos
  findMax 0 0

end Problem8Main2

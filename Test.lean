import Main
import Main2
import Main3
import Main4
import Main5
import Main6

def testImplementation (name : String) (impl : Nat → Nat) : IO Bool := do
  let expectedValue := 4179871  
  let actualValue := impl 28123
  if actualValue == expectedValue then
    IO.println s!"✓ {name}: Test passed (result: {actualValue})"
    return true
  else
    IO.eprintln s!"✗ {name}: Test failed: expected {expectedValue}, but got {actualValue}"
    return false

def main : IO Unit := do
  IO.println "╔═══════════════════════════════════════════════════════╗"
  IO.println "║  Testing Multiple Implementations of Project Euler    ║"
  IO.println "║  Problem: Sum of Non-Abundant Sums                    ║"
  IO.println "╚═══════════════════════════════════════════════════════╝\n"
  
  let result1 ← testImplementation "Main  (Modular with filter/fold/map)" Main.sumOfNonAbundantSums
  let result2 ← testImplementation "Main2 (Tail Recursion)" Main2.sumOfNonAbundantSums
  let result3 ← testImplementation "Main3 (Regular Recursion)" Main3.sumOfNonAbundantSums
  let result4 ← testImplementation "Main4 (Map-based Generation)" Main4.sumOfNonAbundantSums
  let result5 ← testImplementation "Main5 (Loop Syntax with do-notation)" Main5.sumOfNonAbundantSums
  let result6 ← testImplementation "Main6 (Lazy Lists / Streams)" Main6.sumOfNonAbundantSums
  
  IO.println "\n╔═══════════════════════════════════════════════════════╗"
  if result1 && result2 && result3 && result4 && result5 && result6 then
    IO.println "║              ✓ All tests passed! ✓                    ║"
    IO.println "╚═══════════════════════════════════════════════════════╝"
  else
    IO.println "║              ✗ Some tests failed! ✗                   ║"
    IO.println "╚═══════════════════════════════════════════════════════╝"
    IO.Process.exit 1

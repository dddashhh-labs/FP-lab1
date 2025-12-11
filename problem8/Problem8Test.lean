import Problem8Main
import Problem8Main2
import Problem8Main3
import Problem8Main4
import Problem8Main5
import Problem8Main6

def main : IO Unit := do
  IO.println "╔════════════════════════════════════════╗"
  IO.println "║   Problem 8: Largest Product Tests     ║"
  IO.println "╚════════════════════════════════════════╝"
  IO.println ""
  
  let windowSize := 13
  
  IO.println s!"Testing Main implementation:"
  let result1 := Problem8Main.largestProduct windowSize
  IO.println s!"Result: {result1}"
  
  IO.println s!"\nTesting Main2 implementation:"
  let result2 := Problem8Main2.largestProduct windowSize
  IO.println s!"Result: {result2}"
  
  IO.println s!"\nTesting Main3 implementation:"
  let result3 := Problem8Main3.largestProduct windowSize
  IO.println s!"Result: {result3}"
  
  IO.println s!"\nTesting Main4 implementation:"
  let result4 := Problem8Main4.largestProduct windowSize
  IO.println s!"Result: {result4}"
  
  IO.println s!"\nTesting Main5 implementation:"
  let result5 := Problem8Main5.largestProduct windowSize
  IO.println s!"Result: {result5}"

  IO.println s!"\nTesting Main6 implementation:"
  let result6 := Problem8Main6.largestProduct windowSize
  IO.println s!"Result: {result6}"
  
  IO.println "\n✓ All tests completed!"

import Test
import Problem8.Test

def main : IO Unit := do
  IO.println "╔════════════════════════════════════════════════════════╗"
  IO.println "║          Running All Project Euler Tests               ║"
  IO.println "╚════════════════════════════════════════════════════════╝\n"
  
  IO.println "═══════════════ Problem 23: Abundant Sums ═══════════════"
  Test.main
  
  IO.println "\n═══════════ Problem 8: Largest Product ══════════════════"
  Problem8.Test.main

import Lake
open Lake DSL

package "lean4Project"

-- Problem 23 (Abundant Sums)
@[default_target]
lean_lib «Main»
lean_lib «Main2»
lean_lib «Main3»
lean_lib «Main4»
lean_lib «Main5»
lean_lib «Main6»

-- Problem 8 (Largest Product)
lean_lib «Problem8Main» where
  srcDir := "problem8"

lean_lib «Problem8Main2» where
  srcDir := "problem8"

lean_lib «Problem8Main3» where
  srcDir := "problem8"

lean_lib «Problem8Main4» where
  srcDir := "problem8"

lean_lib «Problem8Main5» where
  srcDir := "problem8"

lean_lib «Problem8Main6» where
  srcDir := "problem8"

lean_lib «Problem8Test» where
  srcDir := "problem8"

-- Test executables
lean_exe «testProblem23» where
  root := `Test

lean_exe «testProblem8» where
  root := `Problem8Test
  srcDir := "problem8"

-- Общий запуск всех тестов
lean_exe «testAll» where
  root := `TestAll

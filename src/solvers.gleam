import gleam/int

import year2025/day1 as y2025d1
import year2026/day1 as y2026d1
import year2026/day2 as y2026d2

pub type SolverError {
  ModuleNotFoundError(module_name: String)
}

pub type Solver =
  fn(String) -> #(String, String)

pub fn find(year: Int, day: Int) -> Result(Solver, SolverError) {
  case year, day {
    2025, 1 -> Ok(y2025d1.solve)
    2026, 1 -> Ok(y2026d1.solve)
    2026, 2 -> Ok(y2026d2.solve)
    _, _ -> Error(ModuleNotFoundError("year" <> int.to_string(year) <> "/day" <> int.to_string(day)))
  }
}

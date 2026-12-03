import gleeunit
import year2026/day2.{part1, part2, prepare_input}

pub fn main() -> Nil {
  gleeunit.main()
}

pub fn part1_test() {
  assert part1(prepare_input("obbvb")) == "16"
  assert part1(prepare_input("roygbv")) == "11"
  assert part1(prepare_input("vbgyor")) == "30"
  assert part1(prepare_input("vvvvvv")) == "35"
}

pub fn part2_test() {
  assert part2(prepare_input("rybryb")) == "32"
  assert part2(prepare_input("vrvbvg")) == "33"
  assert part2(prepare_input("groovyyoyo")) == "55"
  assert part2(prepare_input("roygbvroygbvroygbv")) == "103"
}

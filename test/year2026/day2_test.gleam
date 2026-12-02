import gleeunit
import year2026/day2.{part1, part2, prepare_input}

pub fn main() -> Nil {
  gleeunit.main()
}


pub fn part1_test() {
  let input: String = "roygbvroygbvroygbvroygbvroygbvroygbvroygbvroygbv"

  assert part1(prepare_input(input)) == "16"
}

pub fn part2_test() {
    let input: String = "roygbvroygbvroygbvroygbvroygbvroygbvroygbvroygbv"

  assert part2(prepare_input(input)) == "todo"
}

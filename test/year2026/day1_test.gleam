import gleeunit
import year2026/day1.{part1, part2, prepare_input}

pub fn main() -> Nil {
  gleeunit.main()
}


pub fn part1_test() {
  let input: String = "57
57
55
57
76
78
57
45
43
78
43
76
43
78
57
45
57
76
43
43
76"

  assert part1(prepare_input(input)) == "186276"
}

pub fn part2_test() {
    let input: String = "57
57
55
57
76
78
57
45
43
78
43
76
43
78
57
45
57
76
43
43
76"

  assert part2(prepare_input(input)) == "193050"
}

import gleam/dict
import gleam/int
import gleam/list
import gleam/option.{None, Some}
import gleam/string

pub fn solve(input: String) -> #(String, String) {
  let prepared_input = input |> prepare_input()
  #(part1(prepared_input), part2(prepared_input))
}

pub fn prepare_input(input: String) -> List(#(String, Int)) {
  let lines = string.split(input, "\n")
  |> list.filter(fn(x) {!string.is_empty(x)})
  list.fold(lines, dict.new(), fn(accumulator, multiplier) {

    dict.upsert(accumulator, multiplier, fn(mlt) {
      case mlt {
        Some(counter) -> counter + 1
        None -> 1
      }
    })
  })
  |> dict.to_list()
}

pub fn part1(data: List(#(String, Int))) -> String {
  data
  |> list.sort(fn(a,b) {int.compare(b.1, a.1)})
  |> list.take(3)
  |> list.fold(1, fn(acc, pair) {
    case int.parse(pair.0) {
    Ok(mlt) -> acc * mlt
    Error(_) -> acc
    }
  })
  |> int.to_string
}

pub fn part2(data: List(#(String, Int))) -> String {
  data
  |> list.sort(fn(a,b) {int.compare(b.1, a.1)})
  |> list.reverse()
  |> list.take(3)
  |> list.fold(1, fn(acc, pair) {
    case int.parse(pair.0) {
    Ok(mlt) -> acc * mlt
    Error(_) -> acc
    }
  })
  |> int.to_string
}

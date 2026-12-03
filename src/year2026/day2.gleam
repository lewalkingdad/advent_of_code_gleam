import gleam/dict
import gleam/int
import gleam/list
import gleam/order
import gleam/string

pub fn solve(input: String) -> #(String, String) {
  let prepared_input = input |> prepare_input()
  #(part1(prepared_input), part2(prepared_input))
}

pub fn prepare_input(input: String) -> #(List(String), dict.Dict(String, Int)) {
  let processed_input =
    input
    |> string.trim()
    |> string.to_graphemes()

  let road: dict.Dict(String, Int) =
    ["r", "o", "y", "g", "b", "v"]
    |> list.index_map(fn(waypoint, index) { #(waypoint, index) })
    |> dict.from_list()

  #(processed_input, road)
}

pub fn part1(data: #(List(String), dict.Dict(String, Int))) -> String {
  let waypoints = hops(data)

  waypoints
  |> list.fold(0, fn(movements, movement) { movements + movement.1 })
  |> int.to_string()
}

pub fn part2(data: #(List(String), dict.Dict(String, Int))) -> String {
  part1(sort_by_max_distance(data))
}

fn forward_distance(from: Int, to: Int, length: Int) -> Int {
  case { to - from + length } % length {
    0 -> length
    d -> d
  }
}

fn sort_by_max_distance(
  data: #(List(String), dict.Dict(String, Int)),
) -> #(List(String), dict.Dict(String, Int)) {
  #(
    list.sort(data.0, fn(a, b) {
      let assert Ok(a_index) = dict.get(data.1, a)
      let assert Ok(b_index) = dict.get(data.1, b)
      int.compare(
        forward_distance(0, b_index, dict.size(data.1)),
        forward_distance(0, a_index, dict.size(data.1)),
      )
    }),
    data.1,
  )
}

fn hops(
  input: #(List(String), dict.Dict(String, Int)),
) -> List(#(String, Int)) {
  input.0
  |> list.fold(
    [#("r", 0)],
    fn(waypoints: List(#(String, Int)), waypoint: String) -> List(
      #(String, Int),
    ) {
      let assert Ok(#(current, _)) = list.last(waypoints)
      list.append(waypoints, [
        #(waypoint, get_distance(input.1, current, waypoint)),
      ])
    },
  )
}

fn get_distance(
  road: dict.Dict(String, Int),
  current: String,
  next: String,
) -> Int {
  let assert Ok(to) = dict.get(road, next)
  let assert Ok(from) = dict.get(road, current)
  case int.compare(to, from) {
    order.Eq -> 6
    order.Gt -> to - from
    order.Lt -> {
      let assert Ok(hops) = int.modulo(to - from, dict.size(road))
      hops
    }
  }
}

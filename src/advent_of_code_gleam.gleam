import gleam/http/request
import gleam/httpc
import gleam/int
import gleam/io
import gleam/result
import gleam/string

import argv
import envoy
import filepath
import simplifile

pub type Command {
  Download(year: Int, day: Int)
  Run(year: Int, day: Int)
}

pub type AppError {
  FileError(simplifile.FileError)
  MissingEnvironmentVariable(environment_variable_name: String)
  EmptyEnvironmentVariable(environment_variable_name: String)
  RequestFailed(httpc.HttpError)
  BadStatus(status: Int, body: String)
}

pub fn main() -> Nil {
  case argv.load().arguments {
    ["download", year, day] -> with_year_day(year, day, Download)
    ["run", year, day] -> with_year_day(year, day, Run)
    ["download", ..] -> io.println("usage: download [year] [day]")
    ["run", ..] -> io.println("usage: run [year] [day]")
    _ -> io.println ("Supported commands: download, run")
  }
}

fn with_year_day(year: String, day: String, to_command: fn(Int, Int) -> Command,) -> Nil {
  case int.parse(year), int.parse(day) {
    Ok(year), Ok(day) ->  command_handler(to_command(year, day))
    _, _ -> io.println("year and day must be integers")
  }
}

fn command_handler(cmd: Command) -> Nil {
  case cmd {
    Download(year, day) -> case run_download(year, day) {
      Ok(Nil) -> io.println("puzzle saved")
      Error(error) -> io.println("download failed: " <> string.inspect(error))
    }
    Run(year, day) -> io.println("will run solution  for year " <> int.to_string(year) <> " and day " <> int.to_string(day))
  }
}

fn run_download(year: Int, day: Int) -> Result(Nil, AppError) {
  use puzzle_path <- result.try(get_env("AOC_PUZZLE_PATH"))

  let dir = filepath.join(puzzle_path, int.to_string(year))
  let file = filepath.join(dir, "day" <> int.to_string(day) <> ".txt")

  //Skip download if the file exists.
  assert Ok(False) == simplifile.exists(file, True) as {"Puzzle input already exists in " <> file }

  use token <- result.try(get_env("AOC_TOKEN"))
  use puzzle <- result.try(download(year, day, token))


  save_puzzle(puzzle, puzzle_path, year, day)
}

fn save_puzzle(puzzle: String, puzzle_path: String, year: Int, day: Int) -> Result(Nil, AppError) {
  let dir = filepath.join(puzzle_path, int.to_string(year))
  let file = filepath.join(dir, "day" <> int.to_string(day) <> ".txt")

  use _ <- result.try(simplifile.create_directory_all(dir) |> result.map_error(FileError),)
  simplifile.write(to: file, contents: puzzle) |> result.map_error(FileError)
}


fn download(year: Int, day: Int, token: String) -> Result(String, AppError) {
  let url =
  "https://adventofcode.com/"
  <> int.to_string(year)
  <> "/day/"
  <> int.to_string(day)
  <> "/input"

  let assert Ok(req) = request.to(url)
  let req = request.set_header(req, "cookie", "session=" <> token)

  use resp <- result.try(
    httpc.send(req) |> result.map_error(RequestFailed),
  )

  case resp.status {
    200 -> Ok(resp.body)
    status -> Error(BadStatus(status, resp.body))
  }
}

fn get_env(name: String) -> Result(String, AppError) {
  case envoy.get(name) {
    Ok("") -> Error(EmptyEnvironmentVariable(name))
    Ok(value) -> Ok(value)
    Error(Nil) -> Error(MissingEnvironmentVariable(name))
  }
}

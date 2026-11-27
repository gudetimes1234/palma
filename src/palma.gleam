import gleam/int
import gleam/io
import gleam/list
import gleam/string
import palma/terminal

pub fn main() -> Nil {
  terminal.enable_raw_mode()
  io.print("palma: press keys, q to quit\r\n")
  loop()
}

fn loop() -> Nil {
  case terminal.read_key() {
    Error(Nil) -> Nil
    Ok("q") -> Nil
    Ok(key) -> {
      io.print(codes(key) <> "\r\n")
      loop()
    }
  }
}

fn codes(key: String) -> String {
  key
  |> string.to_utf_codepoints
  |> list.map(fn(c) { int.to_string(string.utf_codepoint_to_int(c)) })
  |> string.join(" ")
}

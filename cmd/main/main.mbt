///|
/// Statistics collected from a JSON Lines input.
struct Stats {
  records : Int32
  blank_lines : Int32
  malformed_lines : Int32
}

///|
fn is_blank(line : String) -> Bool {
  line.trim() == ""
}

///|
fn looks_like_json_object(line : String) -> Bool {
  let value = line.trim()
  value.has_prefix("{") && value.has_suffix("}")
}

///|
fn scan_lines(lines : Array[String]) -> Stats {
  let mut records = 0
  let mut blank_lines = 0
  let mut malformed_lines = 0
  for line in lines {
    if is_blank(line) {
      blank_lines += 1
    } else if looks_like_json_object(line) {
      records += 1
    } else {
      malformed_lines += 1
    }
  }
  { records, blank_lines, malformed_lines, }
}

///|
test "blank and malformed lines are counted" {
  let result = scan_lines(["{id:1}", "  ", "not json", " {id:2} "])
  assert_eq(result.records, 2)
  assert_eq(result.blank_lines, 1)
  assert_eq(result.malformed_lines, 1)
}

///|
test "empty input is valid" {
  let result = scan_lines([])
  assert_eq(result.records, 0)
  assert_eq(result.blank_lines, 0)
  assert_eq(result.malformed_lines, 0)
}

///|
fn main {
  let sample = scan_lines(["{source:demo}", "", "broken"])
  println(
    "records=\{sample.records} blank=\{sample.blank_lines} malformed=\{sample.malformed_lines}",
  )
}

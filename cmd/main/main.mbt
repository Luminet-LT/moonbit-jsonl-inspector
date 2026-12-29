///|
/// Statistics collected from a JSON Lines input.
struct Stats {
  records : Int32
  blank_lines : Int32
  malformed_lines : Int32
}

///|
/// Return the number of input lines represented by these counters.
fn total_lines(stats : Stats) -> Int32 {
  stats.records + stats.blank_lines + stats.malformed_lines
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
/// Classify one input line as exactly one counter increment.
fn stats_for_line(line : String) -> Stats {
  if is_blank(line) {
    { records: 0, blank_lines: 1, malformed_lines: 0, }
  } else if looks_like_json_object(line) {
    { records: 1, blank_lines: 0, malformed_lines: 0, }
  } else {
    { records: 0, blank_lines: 0, malformed_lines: 1, }
  }
}

///|
fn scan_lines(lines : Array[String]) -> Stats {
  let mut records = 0
  let mut blank_lines = 0
  let mut malformed_lines = 0
  for line in lines {
    let item = stats_for_line(line)
    records += item.records
    blank_lines += item.blank_lines
    malformed_lines += item.malformed_lines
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
test "one line contributes to one bucket" {
  let result = stats_for_line("  {id:3}  ")
  assert_eq(result.records, 1)
  assert_eq(result.blank_lines, 0)
  assert_eq(result.malformed_lines, 0)
  assert_eq(total_lines(result), 1)
}

///|
test "total lines preserves every category" {
  let result = scan_lines(["{id:1}", "", "bad", "{id:2}"])
  assert_eq(total_lines(result), 4)
}

///|
fn main {
  let sample = scan_lines(["{source:demo}", "", "broken"])
  println(
    "records=\{sample.records} blank=\{sample.blank_lines} malformed=\{sample.malformed_lines}",
  )
}

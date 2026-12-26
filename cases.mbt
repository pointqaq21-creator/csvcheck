///|
test "rows" {
  assert_true(audit("a,b\r\n1\n", ',') == ["width@2:1"])
}

///|
test "empty" {
  assert_true(audit("", ',').is_empty())
}

///|
test "quoted" {
  assert_true(audit("a,b\n1,\"x,y\nq\"\"w\"", ',').is_empty())
}

///|
test "bom" {
  assert_true(audit("\uFEFF\"id\";n\r001;牛", ';').is_empty())
}

///|
test "suffix" {
  assert_true(audit("\"abc\"x", ',') == ["suffix@1:1"])
}

///|
test "missing close" {
  assert_true(audit("x,\"y", ',') == ["unclosed@1:2"])
}

///|
test "broken input" {
  assert_true(audit("x\t\uFFFD", '\t') == ["replacement@1:2"])
}

///|
test "trailing cell" {
  assert_true(audit("a,b\n1,", ',').is_empty())
}

///|
test "last line" {
  assert_true(audit("a,b\nx,y,z", ',') == ["width@2:3"])
}

///|
test "unexpected quote" {
  assert_true(audit("a\"b", ',') == ["quote@1:1"])
}

///|
pub fn audit(data : String, sep : Char) -> Array[String] {
  let issues = []
  let mut row = 1
  let mut col = 1
  let mut width = 0
  let mut state = 0
  let mut cr = false
  let mut first = true
  let mut dirty = false
  for ch in data {
    if first {
      first = false
      if ch == '\uFEFF' {
        continue
      }
    }
    if cr && ch == '\n' {
      cr = false
      continue
    }
    cr = false
    dirty = true
    if ch == '\uFFFD' {
      issues.push("replacement@\{row}:\{col}")
    }
    if state == 2 {
      if ch == '"' {
        state = 3
      }
    } else if ch == sep {
      col += 1
      state = 0
    } else if ch == '\n' || ch == '\r' {
      if width == 0 {
        width = col
      }
      if width != col {
        issues.push("width@\{row}:\{col}")
      }
      row += 1
      col = 1
      state = 0
      cr = ch == '\r'
      dirty = false
    } else if ch == '"' {
      if state == 1 {
        issues.push("quote@\{row}:\{col}")
      } else {
        state = 2
      }
    } else {
      if state == 3 {
        issues.push("suffix@\{row}:\{col}")
      }
      state = 1
    }
  }
  if state == 2 {
    issues.push("unclosed@\{row}:\{col}")
  }
  if dirty && width > 0 && col != width {
    issues.push("width@\{row}:\{col}")
  }
  issues
}

///|

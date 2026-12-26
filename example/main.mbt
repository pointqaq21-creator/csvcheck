///|
fn main {
  for issue in @csvcheck.audit("id,name\n001,Alice\n002\n003,Bob,extra", ',') {
    println(issue)
  }
}

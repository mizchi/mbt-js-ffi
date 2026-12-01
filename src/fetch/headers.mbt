///|
pub struct Headers(Map[String, String])

///|
pub fn Headers::new() -> Headers {
  Headers({})
}

///|
pub fn Headers::append(self : Headers, key : String, value : String) -> Unit {
  self.0[key] = value
}

///|
pub fn Headers::to_js(self : Headers) -> @js.Any {
  headers_to_js(self.0)
}

///|
fn headers_to_js(headers : Map[String, String]) -> @js.Any {
  @js.from_entries(
    headers.iter().map(pair => (pair.0, @js.any(pair.1))).collect(),
  )
}

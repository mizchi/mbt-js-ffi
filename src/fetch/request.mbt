///|
/// A JavaScript Fetch API request.
#external
pub type Request

///|
extern "js" fn js_new_request(url : String, init : @js.Any) -> Request =
  #| (url, init) => new Request(url, init)

///|
fn build_request_init(
  http_method~ : String,
  headers~ : Map[String, String],
  body~ : Json?,
) -> @js.Any {
  let fields = [("method", @js.any(http_method))]
  if body is Some(value) {
    fields.push(("body", @js.any(value.stringify())))
  }
  if !headers.is_empty() {
    fields.push(("headers", headers_to_js(headers)))
  }
  @js.from_entries(fields)
}

///|
pub fn Request::new(
  url : String,
  http_method~ : String = "GET",
  headers~ : Map[String, String] = {},
  body~ : Json? = None,
) -> Request {
  js_new_request(url, build_request_init(http_method~, headers~, body~))
}

///|
pub extern "js" fn Request::clone(self : Request) -> Request =
  #| (self) => self.clone()

///|
extern "js" fn Request::js_get_header(
  self : Request,
  key : String,
) -> @js.Nullable[String] =
  #| (self, key) => self.headers.get(key)

///|
pub fn Request::get_header(self : Request, key : String) -> String? {
  self.js_get_header(key).to_option()
}

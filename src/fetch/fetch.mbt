///|
extern "js" fn js_fetch(url : String, init : @js.Any) -> @js.Promise[Response] =
  #| (url, init) => fetch(url, init)

///|
extern "js" fn js_fetch_with_request(
  request : Request,
) -> @js.Promise[Response] =
  #| (request) => fetch(request)

///|
/// Fetch a URL using the host JavaScript Fetch API.
pub async fn fetch(
  url : String,
  http_method~ : String = "GET",
  body~ : Json? = None,
  headers~ : Map[String, String] = {},
) -> Response {
  let init = build_request_init(http_method~, headers~, body~)
  js_fetch(url, init).wait()
}

///|
/// Send an existing JavaScript Request.
pub async fn fetch_with_request(request : Request) -> Response {
  js_fetch_with_request(request).wait()
}

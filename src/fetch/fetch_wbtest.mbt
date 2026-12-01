///|
async test "fetch returns a JS response and decodes JSON" {
  let response = fetch("data:application/json,%7B%22id%22%3A1%7D")
  assert_eq(response.status(), 200)
  assert_true(response.ok())
  assert_false(response.body_used())
  let payload = response.json()
  let id : Int32 = payload["id"].cast()
  assert_eq(id, 1)
  assert_true(response.body_used())
}

///|
async test "a cloned request retains its headers and can be fetched" {
  let request = Request::new("data:text/plain,Hello%20MoonBit", headers={
    "Accept": "text/plain",
  }).clone()
  assert_eq(request.get_header("accept"), Some("text/plain"))
  assert_eq(request.get_header("missing"), None)
  let response = fetch_with_request(request)
  assert_eq(response.text(), "Hello MoonBit")
}

///|
extern "js" fn request_method(request : Request) -> String =
  #| (request) => request.method

///|
extern "js" fn request_text(request : Request) -> @js.Promise[String] =
  #| (request) => request.text()

///|
async test "a POST request serializes its JSON body" {
  let request = Request::new(
    "https://example.invalid/",
    http_method="POST",
    headers={ "Content-Type": "application/json" },
    body=Some({ "title": "MoonBit" }),
  ).clone()
  assert_eq(request_method(request), "POST")
  assert_eq(request.get_header("Content-Type"), Some("application/json"))
  assert_eq(request_text(request).wait(), "{\"title\":\"MoonBit\"}")
}

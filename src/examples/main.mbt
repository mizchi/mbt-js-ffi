///|
async fn run() -> Unit {
  let url = "https://jsonplaceholder.typicode.com/posts"
  let headers = {
    "Accept": "application/json",
    "Content-Type": "application/json",
  }
  let response = @fetch.fetch(url + "/1", headers~)
  println("GET \{response.status()}: \{response.text()}")
  let request = @fetch.Request::new(
    url,
    http_method="POST",
    headers~,
    body=Some({ "userId": 1, "title": "foo", "body": "bar" }),
  )
  let created = @fetch.fetch_with_request(request.clone())
  println("POST \{created.status()}: \{created.text()}")
}

///|
fn main {
  @js.run_async(async fn() noraise {
    run() catch {
      error => abort("Fetch example failed: \{error}")
    }
  })
}

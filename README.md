# MoonBit Fetch

Fetch API bindings for MoonBit's JavaScript target. The host runtime must
provide the standard `fetch` and `Request` APIs.

```bash
moon build --release
deno run --allow-net=jsonplaceholder.typicode.com run.ts
moon test
```

The example sends a GET and a POST to JSONPlaceholder. The tests cover
Fetch API responses and request construction without a network connection.

Import `mizchi/js-ffi/fetch` in your JavaScript-targeted package.

```mbt
async fn get_title() -> String {
  let response = @fetch.fetch("https://jsonplaceholder.typicode.com/posts/1")
  let data = response.json()
  data["title"].cast()
}
```

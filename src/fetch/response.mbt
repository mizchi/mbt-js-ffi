///|
/// A JavaScript Fetch API response.
#external
pub type Response

///|
extern "js" fn Response::js_json(self : Response) -> @js.Promise[@js.Any] =
  #| (self) => self.json()

///|
extern "js" fn Response::js_text(self : Response) -> @js.Promise[String] =
  #| (self) => self.text()

///|
pub extern "js" fn Response::status(self : Response) -> Int32 =
  #| (self) => self.status

///|
pub extern "js" fn Response::body_used(self : Response) -> Bool =
  #| (self) => self.bodyUsed

///|
pub extern "js" fn Response::ok(self : Response) -> Bool =
  #| (self) => self.ok

///|
pub async fn Response::json(self : Response) -> @js.Any {
  self.js_json().wait()
}

///|
pub async fn Response::text(self : Response) -> String {
  self.js_text().wait()
}

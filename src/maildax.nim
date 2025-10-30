import asyncdispatch, httpclient, json

proc new_email*(): Future[JsonNode] {.async.} =
  let client = newAsyncHttpClient()
  try:
    client.headers = newHttpHeaders({"Connection": "keep-alive","origin":"https://maildax.com","host": "api2.maildax.com", "user-agent": "Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36","referer":"https://maildax.com/"})
    let response = await client.post("https://api2.maildax.com/api/email", body = "")
    let body = await response.body
    result = parseJson(body)
  finally:
    client.close()


proc messages_lists*(email:string,secret:string): Future[JsonNode] {.async.} =
  let client = newAsyncHttpClient()
  try:
    client.headers = newHttpHeaders({"Connection": "keep-alive","origin":"https://maildax.com","host": "api2.maildax.com", "user-agent": "Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36","referer":"https://maildax.com/"})
    let link="https://api2.maildax.com/api/email/mails?email=" & email & "&secret=" & secret
    let response = await client.get(link)
    let body = await response.body
    result = parseJson(body)
  finally:
    client.close()

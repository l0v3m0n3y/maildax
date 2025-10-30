# maildax
temp mail web-api maildax.com
# Example
```nim
import asyncdispatch, maildax, json

let data = waitFor new_email()
let email = data["email"].getStr()
let secret = data["secret"].getStr()
echo email
echo secret
```
# Launch (your script)
```
nim c -d:ssl -r  your_app.nim
```

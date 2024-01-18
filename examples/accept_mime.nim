import scorper

when isMainModule:
  proc cb(req: Request) {.async.} =
    acceptMime(req):
      case ext
      of "html": await req.resp("Hello World", {"Content-type": "text/html"}.newHttpHeaders)
      of "txt": await req.resp("Hello World", {"Content-type": "text/plain"}.newHttpHeaders)
      of "json": await req.resp("""{text:"Hello World"}""", {"Content-type": "application/json"}.newHttpHeaders)
      else:
        await req.resp("Hello World", {"Content-type": "text/html"}.newHttpHeaders)

  let address = "127.0.0.1:8888"
  waitFor serve(address, cb)

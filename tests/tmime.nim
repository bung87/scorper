import scorper/http/streamserver

doAssert getExt("text/plain") == "txt"
doAssert getMimetype("txt") == "text/plain"

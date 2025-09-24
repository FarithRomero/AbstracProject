sub init()
  m.top.functionName = "getContent"
end sub

function getContent() as object
    request = CreateObject("roUrlTransfer")
    request.SetCertificatesFile("common:/certs/ca-bundle.crt")
    request.AddHeader("X-Roku-Reserved-Dev-Id", "")
    request.InitClientCertificates()
    request.SetUrl(m.top.endPoint)
    parsedJsonResponse = ParseJson(request.GetToString())

    m.top.response = parsedJsonResponse
end function
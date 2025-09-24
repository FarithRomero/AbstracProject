sub init()
end sub

function setRequest(endPoint as string)
    if isString(endPoint) = true and isNonEmptyString(endPoint)
        m.httpRequestTask = CreateObject("roSGNode", "HttpRequestTask")
        m.httpRequestTask.observeField("response", "onHttpRequestTaskResponseChanged")

        ' Send request to the API
        m.httpRequestTask.endPoint = endPoint
        m.httpRequestTask.control = "run"
    end if
end function

sub onHttpRequestTaskResponseChanged(event as object)
    response = event.getData()

    if isArray(response) and response.count() > 0
        m.httpRequestTask.unobserveField("response")
        m.httpRequestTask.control = "stop"
        m.httpRequestTask = invalid
        m.top.response = response
    else
        ? "[LOG MESSAGE] - ERROR GETTING SHOWS DATA"
    end if
end sub

function parseApiResponseToModel(data as object, modelType as string)
    if modelType = "ShowModelTask"
        m.showModelTask = CreateObject("roSGNode", "ShowModelTask")
        m.showModelTask.observeField("response", "onShowModelTaskResponseChanged")

        ' Send request to the model
        m.showModelTask.data = data
        m.showModelTask.control = "run"
    else if modelType = "SeasonsModelTask"
        m.seasonsModelTask = CreateObject("roSGNode", "SeasonsModelTask")
        m.seasonsModelTask.observeField("response", "onSeasonsModelTaskResponseChanged")

        ' Send request to the model
        m.seasonsModelTask.data = data
        m.seasonsModelTask.control = "run"
    end if
end function

sub onShowModelTaskResponseChanged(event as object)
    response = event.getData()

    if isArray(response) and response.count() > 0
        m.showModelTask.control = "stop"
	    m.showModelTask.unobserveField("response")
	    m.showModelTask = invalid
        m.top.response = response
    else
        ? "[LOG MESSAGE] - ERROR PARSING SHOWS DATA"
    end if
end sub

sub onSeasonsModelTaskResponseChanged(event as object)
    response = event.getData()

    if isArray(response) and response.count() > 0
        m.seasonsModelTask.control = "stop"
	    m.seasonsModelTask.unobserveField("response")
	    m.seasonsModelTask = invalid
        m.top.response = response
    else
        ? "[LOG MESSAGE] - ERROR PARSING SEASONS DATA"
    end if
end sub
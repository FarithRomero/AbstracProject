sub init()
	initVariables()
	initObservers()
    initApiData()
end sub

sub initVariables()
	m.top.addField("data", "array", false)
end sub

sub initObservers()
	m.top.observeField("data", "onDataReceived")
end sub

sub initApiData()
	' Get the data from API
	m.apiFetcher = CreateObject("roSGNode", "DataService")
    m.apiFetcher.observeField("response", "onApiServiceResponseChanged")
	m.apiFetcher.callFunc("setRequest", "https://api.tvmaze.com/shows")
end sub

sub onApiServiceResponseChanged(event as object)
	data = event.getData()

	m.apiFetcher.unobserveField("response")
	m.apiFetcher = invalid

	' Parse data by model type
	m.dataParser = CreateObject("roSGNode", "DataService")
    m.dataParser.observeField("response", "onDataParserResponseChanged")
	m.dataParser.callFunc("parseApiResponseToModel", data, "ShowModelTask")
end sub

sub onDataParserResponseChanged(event as object)
    parsedData = event.getData()

	m.dataParser.unobserveField("response")
	m.dataParser = invalid

	if isArray(parsedData) and IsNonEmptyArray(parsedData)
		m.top.setField("data", parsedData)
	end if
end sub

sub onDataReceived(event as object)
	event = event.getData()

	isDataReceived = isArray(event) and IsNonEmptyArray(event)

	if isDataReceived = true
		' Turning off and delete the splash
		splash = m.top.findNode("splash")
		splash.visible = false
		m.top.removeChild(splash)

		mainBackground = m.top.findNode("mainBackgorund")
		mainBackground.visible = true

		initScreenStack()
	end if
end sub

sub initScreenStack()
	m.global.addField("navigationManager", "node", false)
	m.global.setField("navigationManager", m.top.findNode("NavigationManager"))
	m.global.navigationManager.callFunc("showView", "HomeScreen", m.top.data)
end sub

function handleTransport(eventInfo as object) as object
	?"MS : handleTransport"
	eventResponse = { status: "unhandled" }
	currentView = m.global.navigationManager.callFunc("getCurrentView")

    if currentView <> invalid and currentView.isSubtype("BaseScreen") then
        eventResponse = currentView.callFunc("handleScreenTransport", eventInfo)
    end if

    return eventResponse
end function
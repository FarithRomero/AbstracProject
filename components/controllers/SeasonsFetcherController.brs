sub getSeasonsData(id as object, responseNode as object)
    m.responseNode = responseNode

    ' Get the data from API
    endPoint = "https://api.tvmaze.com/shows/" + id + "/seasons"

    m.apiSeasonsFetcher = CreateObject("roSGNode", "DataService")
    m.apiSeasonsFetcher.observeField("response", "onApiSeasonsFetcherResponseChanged")
    m.apiSeasonsFetcher.callFunc("setRequest", endPoint)
end sub

sub onApiSeasonsFetcherResponseChanged(event as object)
    data = event.getData()

	m.apiSeasonsFetcher.unobserveField("response")

	' Parse data by model type
    m.apiSeasonsFetcher.observeField("response", "onDataParserResponseChanged")
	m.apiSeasonsFetcher.callFunc("parseApiResponseToModel", data, "SeasonsModelTask")
end sub

sub onDataParserResponseChanged(event as object)
    data = event.getData()

    m.responseNode.response = data
end sub
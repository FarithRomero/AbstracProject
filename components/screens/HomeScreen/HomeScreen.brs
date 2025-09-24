sub init()
    _bindComponents()
    _bindObservers()
end sub

sub _bindComponents()
    m.genresLabel = m.top.findNode("generes")
    m.title = m.top.findNode("title")
    m.moviePoster = m.top.findNode("moviePoster")
    m.movieBackground = m.top.findNode("movieBackground")
    m.contentRowList = m.top.findNode("contentRowlist")
    m.rating = m.top.findNode("rating")
    m.network = m.top.findNode("network")
end sub

sub onFocusedChildChange()
    if m.top.hasFocus()
        m.contentRowList.setFocus(true)
    end if
end sub

sub _bindObservers()
    m.top.observeField("data", "onDataChanged")
    m.contentRowList.observeField("rowItemFocused", "onRowItemFocusedChanged")
    m.contentRowList.observeField("rowItemSelected", "onRowItemSelectedChanged")
end sub

sub onDataChanged(event as object)
    data = event.getData()

    m.contentRowList.content = getRowListContentNode(data)
end sub

sub onRowItemFocusedChanged(event as object)
    rowItemFocused = event.getData()

    if isNonEmptyArray(rowItemFocused) and m.contentRowList?.content <> invalid
        focusedItemContentNode = m.contentRowList.content.getChild(rowItemFocused[0]).getChild(rowItemFocused[1])
        updateMetadata(focusedItemContentNode)
    end if
end sub

sub onRowItemSelectedChanged(event as object)
    rowItemSelected = event.getData()

    if isNonEmptyArray(rowItemSelected) and m.contentRowList?.content <> invalid
       goToDetailView(rowItemSelected)
    end if
end sub

sub goToDetailView(rowItemSelected as object)
    m.selectedItemContentNode = m.contentRowList.content.getChild(rowItemSelected[0]).getChild(rowItemSelected[1])

    detailScreenDataResponseNode = CreateObject("roSGNode", "ResponseNode")
    detailScreenDataResponseNode.observeField("response", "onDetailScreenDataResponseChange")

    getSeasonsData(m.selectedItemContentNode.id, detailScreenDataResponseNode)
end sub

sub updateMetadata(focusedItemContentNode as object)
    if focusedItemContentNode <> invalid
        m.genresLabel.text = focusedItemContentNode.categories[0]
        m.moviePoster.uri = focusedItemContentNode.FHD
        m.movieBackground.uri = m.moviePoster.uri
        m.title.text = uCase(focusedItemContentNode.title)
        m.network.text = focusedItemContentNode.network
        m.rating.text = focusedItemContentNode.rating
    end if
end sub

sub onDetailScreenDataResponseChange(event as object)
    data = event.getData()

    showSeasons = data
    detailsScreenData = getShowDetailsParsedData(m.selectedItemContentNode, showSeasons)
    m.global.navigationManager.callFunc("showView", "DetailScreen", detailsScreenData)
end sub

function handleScreenTransport(eventInfo as object)
    command = eventInfo.command
    eventResponse = { status: "unhandled" }

    if command = "play"
        if m.contentRowList?.content <> invalid
            goToDetailView(m.contentRowList.rowItemFocused)
            eventResponse.status = "success"
        end if
    end if

    return eventResponse
end function
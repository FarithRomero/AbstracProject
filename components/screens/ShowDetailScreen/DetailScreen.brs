sub init()
    _bindComponents()
    _bindObservers()
end sub

sub _bindComponents()
	m.image = m.top.findNode("image")
    m.title = m.top.findNode("title")
	m.network = m.top.findNode("network")
	m.rating = m.top.findNode("rating")
	m.genres = m.top.findNode("genres")
	m.description = m.top.findNode("description")
	m.seasonsGrid = m.top.findNode("seasonsGrid")
end sub

sub _bindObservers()
    m.top.observeField("data", "onDataChanged")
end sub

sub onDataChanged(event as object)
    data = event.getData()

	if isNonEmptyArray(data)
		content = data[0]

		if isAssociativeArray(content)
			if isNonEmptyString(content.image.original) = true then	m.image.uri = content.image.original else m.image.uri = content.image.medium

			m.title.text = uCase(content.title)
			m.network.text = content.network
			m.rating.text = content.rating.toStr()
			m.description.text = content.description
			setGenres(content.genres)
			m.seasonsGrid.content = createContentNode(content.seasons)
		end if
	end if
end sub

sub setGenres(genres as object)
	if genres <> invalid and genres.count() > 0
		text = ""
		for i = 0 to genres.count() - 1
			text += genres[i]

			if i <> genres.count() - 1 then text += " · "
		end for
		m.genres.text = text
	end if
end sub

function onKeyEvent(key as String, press as Boolean) as Boolean
	handled = false

    if press then
		if key = "back"
			m.global.navigationManager.callFunc("showView", "HomeScreen")
			handled = true
		else if key = "OK"
			m.global.navigationManager.callFunc("showView", "VideoScreen", getVideoData())
			handled = true
		end if
    end if
	return handled
end function

function createContentNode(seasons) as object
	content = createObject("roSGNode", "ContentNode")

	for each season in seasons
		child = createObject("roSGNode", "ContentNode")
		child.title = season.seasonId
		child.HDGRIDPOSTERURL = season.image.medium
		child.SDGRIDPOSTERURL = season.image.original
		content.appendChild(child)
	end for

	return content
end function

function handleScreenTransport(eventInfo as object)
    command = eventInfo.command
    eventResponse = { status: "unhandled" }

    if command = "play"
		m.global.navigationManager.callFunc("showView", "VideoScreen", getVideoData())
		eventResponse.status = "success"
    end if

    return eventResponse
end function
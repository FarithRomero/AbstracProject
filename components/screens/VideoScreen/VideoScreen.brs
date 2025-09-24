sub init()
    _bindComponents()
    _bindObservers()
end sub

sub _bindComponents()
    m.video = m.top.findNode("video")
end sub

sub _bindObservers()
    m.top.observeField("data", "onDataChanged")
end sub

sub onDataChanged(event as object)
    data = event.getData()

    videoData = data[0].videodata
    videoContent = createObject("roSGNode", "ContentNode")
    videoContent.url = videoData.videoUrl
    videoContent.streamFormat = videoData.streamformat
    videoContent.title = videoData.title

    if videoData?.drmParams <> invalid
        videoContent.drmParams = {
            keySystem: videoData.drmParams.keySystem
            licenseServerURL: videoData.drmParams.licenseServerURL
        }
    end if

    m.video.setFocus(true)
    m.video.loop = true
    m.video.content = videoContent
    m.video.control = "play"
end sub

function onKeyEvent(key as String, press as Boolean) as Boolean
    handled = false
    if press then
       	if key = "back" then
            goToLastView()
			handled = true
        end if
    end if
    return handled
end function

function handleScreenTransport(eventInfo as object)
    command = eventInfo.command
    eventResponse = { status: "unhandled" }

    if command = "play"
        if m.video.state = "stopped"
            m.video.control = "play"
            eventResponse.status = "success"
        else if m.video.state = "paused"
            m.video.control = "resume"
            eventResponse.status = "success"
        end if
    else if command = "pause"
        if m.video.state = "playing"
            m.video.control = "pause"
            eventResponse.status = "success"
        end if
    else if command = "stop"
        if m.video.state = "playing" or m.video.state = "paused"
            goToLastView()
            eventResponse.status = "success"
        end if
    end if

    return eventResponse
end function

sub goToLastView()
    m.video.control = "stop"
    m.video.content = invalid
    m.global.navigationManager.callFunc("showView", "DetailScreen")
end sub
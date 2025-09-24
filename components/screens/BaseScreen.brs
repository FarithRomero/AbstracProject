sub init()
    m.top.observeField("focusedChild", "onFocusedChildChange")
end sub

sub onLoadStatusChanged()
end sub

sub onFocusedChildChange()
end sub

function handleScreenTransport(eventInfo as object) as object
    ?"BaseScreen :: handleScreenTransport"
    command = eventInfo.command
    eventResponse = { status: "unhandled" }

    return eventResponse
end function
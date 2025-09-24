sub init()
    m.viewsContainer = m.top.findNode("viewsContainer")
    m.stackViews = {}
    m.lastVisibleView = invalid
end sub

sub showView(viewName as string, params = invalid as object)
    ' Check if there are any views currently in the views container
    if m.viewsContainer.getChildCount() > 0
        ' Store the currently visible view as the last visible view
        m.lastVisibleView = m.viewsContainer.getChild(0).subtype()

        ' Remove the currently visible view from the container
        m.viewsContainer.removeChildIndex(0)
    end if

    if m.stackViews.doesExist(viewName)
        ' Retrieve the existing view from the stack
        view = m.stackViews[viewName]
    else
        ' Create a new view node if it does not exist in the stack
        view = CreateObject("roSGNode", viewName)

        ' Store the newly created view in the stack for future use
        m.stackViews[viewName] = view
    end if

    if params <> invalid then view.data = params

    m.viewsContainer.appendChild(view)
    view.setFocus(true)
end sub

sub setFocusToCurrentView()
    ' Get the current view from the views container
    currentView = getCurrentView()

    ' If there is a current view, set focus to it
    if currentView <> invalid
        currentView.setFocus(true)
    end if
end sub

function getCurrentView() as object
    ' Initialize currentView to invalid
    currentView = invalid

    ' Check if there are any views in the container and get the first one
    if m.viewsContainer.getChildCount() > 0 then currentView = m.viewsContainer.getChild(0)

    return currentView
end function

sub showLastVisibleView()
    if m.lastVisibleView <> invalid
        ' Show the last visible view again
        showView(m.lastVisibleView)

        ' Set focus to the current view after showing it
        setFocusToCurrentView()
    end if
end sub
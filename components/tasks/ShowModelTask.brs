sub init()
  m.top.functionName = "parseContent"
end sub

function parseContent() as object
    showsContainer = m.top.data
    parsedShows = []

    for i = 0 to showsContainer.Count() - 1
        currentItem = showsContainer[i]

        newShow = {
            id : safeGet(currentItem?.id,"integer", ""),
            title: safeGet(currentItem?.name, "string", ""),
            genres: safeGet(currentItem?.genres, "array", ""),
            network: safeGet(currentItem?.network?.name, "string", ""),
            image: {
                medium: safeGet(currentItem?.image?.medium, "string", invalid),
                original: safeGet(currentItem?.image?.original, "string", invalid),
            },
            description: refineDescription(safeGet(currentItem?.summary, "string", "")),
            rating: safeGet(currentItem?.rating?.average, "float", ""),
            officialSite: safeGet(currentItem?.officialSite, "string", "")
        }
        parsedShows.push(newShow)
    end for

    m.top.response = parsedShows
end function

function refineDescription(description as string) as string
    description = description.replace("<p>", "")
    description = description.replace("<b>", "")
    description = description.replace("</p>", "")
    description = description.replace("</b>", "")
    description = description.replace("<i>", "")
    description = description.replace("</i>", "")

    return description
end function
sub init()
  m.top.functionName = "parseContent"
end sub

function parseContent() as object
    seasonsContainer = m.top.data
    parsedSeasons = []

    for i = 0 to seasonsContainer.Count() - 1
        currentItem = seasonsContainer[i]

        newSeason = {
            seasonId : safeGet(currentItem?.id, "integer", 0),
            episodeOrder: safeGet(currentItem?.episodeorder, "integer", 0)
            network: safeGet(currentItem?.network?.name, "string", ""),
            image: {
                medium: safeGet(currentItem?.image?.medium, "string", invalid),
                original: safeGet(currentItem?.image?.original, "string", invalid),
            },
        }
        parsedSeasons.push(newSeason)
    end for

    m.top.response = parsedSeasons
end function
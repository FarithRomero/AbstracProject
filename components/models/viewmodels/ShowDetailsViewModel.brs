function getShowDetailsParsedData(selectedItemContentNode as object, showSeasons as object)
    return [
        {
            description: selectedItemContentNode.description
            genres: selectedItemContentNode.categories
            id: selectedItemContentNode.id,
            image: {
                medium: selectedItemContentNode.SDPosterUrl
                original: selectedItemContentNode.FHD
            },
            network: selectedItemContentNode.network,
            rating: selectedItemContentNode.rating,
            title: selectedItemContentNode.title,
            seasons : showSeasons
        }
    ]
end function
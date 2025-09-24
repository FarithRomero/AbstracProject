function getRowListContentNode(data as object) as object
    mainContentNode = CreateObject("RoSGNode","ContentNode")
    dataChildContentNode = mainContentNode.createChild("ContentNode")

    for i = 0 to data.count()- 1
        metaDataObject = data[i]

        if metaDataObject.image.medium <> invalid and metaDataObject.image.original <> invalid
            newItemContent = dataChildContentNode.createChild("ContentNode")

            newItemContent.id = metaDataObject.id 
            newItemContent.title = metaDataObject.title
            newItemContent.description = metaDataObject.description
            newItemContent.addField("FHD", "string", false)
            newItemContent.setField("FHD", metaDataObject.image.original)
            newItemContent.HDPOSTERURL = metaDataObject.image.medium
            newItemContent.rating = metaDataObject.rating.toStr()
            newItemContent.categories = metaDataObject.genres
            newItemContent.TextOverlayUL = metaDataObject.title
            newItemContent.addField("network", "string", false)
            newItemContent.setField("network", metaDataObject.network)
        end if
    end for

    return mainContentNode
end function
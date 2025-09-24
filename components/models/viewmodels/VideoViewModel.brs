function getVideoData() as object
    videoUrls = [
        {
            videoUrl: "https://storage.googleapis.com/wvmedia/cenc/h264/tears/tears.mpd"
            streamFormat: "dash"
            title: "Widevine test video"
            drmParams: {
                keySystem: "widevine"
                licenseServerURL: "https://proxy.uat.widevine.com/proxy?provider=widevine_test"
            }
        },
        {
            videoUrl: "http://qthttp.apple.com.edgesuite.net/1010qwoeiuryfg/sl.m3u8"
            streamFormat: "hls"
            title: "HLS test video"
        }
    ]

    getRandomNumber = function()
        result = invalid
        randomNumber = (Rnd(0))
        parsedNumber = randomNumber * 10

        if parsedNumber < 5 then result = 0 else result = 1
        return result
    end function

    randomNumber = getRandomNumber()
    selectedVideoUrl = videoUrls[randomNumber]

    result = {
       videoData : selectedVideoUrl
    }

    return [result]
end function
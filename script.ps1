#### ADJUST SECONDS IN THIS SECTION ###
$SecondsBack    = 10
$SecondsForward = 10
#######################################

$arrFiles = Get-ChildItem "$env:ProgramFiles\Plex\Plex\web-client\js\main*.js"

foreach ($File in $arrFiles) {
    "Checking `"$($File.Name)`""
    $Content = Get-Content -Path $File
    if (($Content -like "*,i=10,s=30,*") -or `
            ($Content -like "*Skip Back 10 Seconds*") -or `
            ($Content -like "*Skip Forward 30 Seconds*")) {
        "Adjusting `"$($File.Name)`""
        $Content = $Content.Replace(',i=10,s=30,', ",i=$SecondsBack,s=$SecondsForward,")
        $Content = $Content.Replace('Skip Back 10 Seconds', "Skip Back $SecondsBack Seconds")
        $Content = $Content.Replace('Skip Forward 30 Seconds', "Skip Forward $SecondsForward Seconds")
        $Content | Set-Content -Path $File
    }
}


$HTMLFile    = "$env:ProgramFiles\Plex\Plex\web-client\index.html"
$HTMLContent = Get-Content -Path $HTMLFile

if ($HTMLContent -like "*integrity=*") {
    "Removing `"integrity`" sections from HTML file"
    foreach ($Line in $HTMLContent) {
        if ($Line -like "*integrity=*") {
            $LineSplit = $Line -split (" ")
            foreach ($Split in $LineSplit) {
                if ($Split -like "*integrity=*") {
                    $HTMLContentNew = $HTMLContent.Replace($Split + " ","")
                    Set-Content -Path $HTMLFile -Value $HTMLContentNew -Force
                    $HTMLContent = $HTMLContentNew
                }
            }
        }
    }
}

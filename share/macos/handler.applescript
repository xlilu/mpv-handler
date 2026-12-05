use framework "Foundation"

using terms from application "/System/Library/ScriptingAdditions/StandardAdditions.osax"
    on open location theURL
        set exe to current application's NSBundle's mainBundle()'s pathForAuxiliaryExecutable:"mpv-handler"
        if theURL starts with "mpv-handler-debug://" then
            set commandText to quoted form of (exe as text) & " " & quoted form of (theURL as text)
            set configHome to system attribute "XDG_CONFIG_HOME"
            if configHome is not "" then set commandText to "/usr/bin/env " & quoted form of ("XDG_CONFIG_HOME=" & configHome) & " " & commandText
            tell application "/System/Applications/Utilities/Terminal.app"
                launch
                -- Leading space avoids shell history when the shell ignores it.
                do script (" /usr/bin/printf '\\033[2J\\033[3J\\033[H'; exec " & commandText)
                activate
            end tell
        else
            current application's NSTask's launchedTaskWithLaunchPath:exe arguments:{theURL}
        end if
        return
    end open location
end using terms from

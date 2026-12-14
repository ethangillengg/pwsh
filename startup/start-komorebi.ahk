#Requires AutoHotkey v2.0
#NoTrayIcon
#SingleInstance Force

logFile := EnvGet("TEMP") "\start-desktop.log"
t0 := A_TickCount
Mark(m) {
    try FileAppend(Format("{}.{} ahk: {} (+{:.1f}s)`n", FormatTime(, "HH:mm:ss"), SubStr(A_MSec, 1, 2), m, (A_TickCount - t0) / 1000), logFile)
}

; komorebi only applies monitors[] config to displays present at startup, so wait for both
while SysGet(80) < 2 && A_TickCount - t0 < 30000
    Sleep 100
Mark("displays=" SysGet(80))

home := EnvGet("USERPROFILE")
cfg := home "\.config\komorebi"
EnvSet("KOMOREBI_CONFIG_HOME", cfg)
kom := '"' home '\scoop\apps\komorebi\current\komorebi.exe" --config "' cfg '\komorebi.json" --clean-state'

Run(kom, , "Hide")
Run('"' home '\scoop\apps\whkd\current\whkd.exe"', , "Hide")
Mark("launched")

; komorebi can die during early logon, so retry until it survives a few seconds
Loop 10 {
    Sleep 3000
    if ProcessExist("komorebi.exe")
        break
    Run(kom, , "Hide")
    Mark("relaunch " A_Index)
}

; Teams last so it can't compete with the core apps
Sleep 2000
Run(EnvGet("LOCALAPPDATA") "\Microsoft\WindowsApps\MSTeams_8wekyb3d8bbwe\ms-teams.exe")
Mark("teams launched")

; Warm gpg daemons and key db so the first git signing doesn't pay a cold-boot delay
gpgBin := home "\scoop\apps\gpg4win\current\GnuPG\bin\"
RunWait('"' gpgBin 'gpgconf.exe" --launch gpg-agent', , "Hide")
RunWait('"' gpgBin 'gpgconf.exe" --launch keyboxd', , "Hide")
RunWait('"' gpgBin 'gpg.exe" --list-secret-keys', , "Hide")
Mark("gpg warmed")

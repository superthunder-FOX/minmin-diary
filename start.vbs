Set WshShell = CreateObject("WScript.Shell")
Set fso = CreateObject("Scripting.FileSystemObject")
scriptDir = fso.GetParentFolderName(WScript.ScriptFullName)
electronPath = scriptDir & "\electron-runtime\electron.exe"

If fso.FileExists(electronPath) Then
    WshShell.Run """" & electronPath & """ """ & scriptDir & """", 1, False
Else
    MsgBox "Electron not found!" & vbCrLf & electronPath, 48, "Error"
End If

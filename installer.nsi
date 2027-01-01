; Build: makensis installer.nsi   (small installer; downloads the official Electron runtime)
Unicode True
!include MUI2.nsh
!include x64.nsh
!define VER "45.8.3"
!define SHA "ecd177071a451c969516cc945187ea1c9dcd5c95804c852081e8d36a994c7600"
!define UNKEY "Software\Microsoft\Windows\CurrentVersion\Uninstall\PemutarVideo"
Name "Video Player"
OutFile "VideoPlayer-Setup.exe"
InstallDir "$LOCALAPPDATA\Programs\PemutarVideo"
RequestExecutionLevel user
!insertmacro MUI_PAGE_INSTFILES
!define MUI_FINISHPAGE_RUN "$INSTDIR\VideoPlayer.exe"
!insertmacro MUI_PAGE_FINISH
!insertmacro MUI_UNPAGE_CONFIRM
!insertmacro MUI_UNPAGE_INSTFILES
!insertmacro MUI_LANGUAGE "Indonesian"

Section
  SetOutPath $INSTDIR
!ifdef TEST
  File /r "${TEST}\*.*"
!else
  InitPluginsDir
  ${DisableX64FSRedirection}
  DetailPrint "Mengunduh mesin aplikasi (100 MB lebih, mohon tunggu)..."
  nsExec::ExecToLog '"$SYSDIR\curl.exe" -fL --no-progress-meter -o "$PLUGINSDIR\e.zip" "https://github.com/electron/electron/releases/download/v${VER}/electron-v${VER}-win32-x64.zip"'
  Pop $0
  StrCmp $0 0 0 gagal
  nsExec::Exec '"$SYSDIR\cmd.exe" /c ""$SYSDIR\certutil.exe" -hashfile "$PLUGINSDIR\e.zip" SHA256 | "$SYSDIR\findstr.exe" /i /c:"${SHA}""'
  Pop $0
  StrCmp $0 0 0 gagal
  DetailPrint "Memasang..."
  nsExec::ExecToLog '"$SYSDIR\tar.exe" -xf "$PLUGINSDIR\e.zip" -C "$INSTDIR"'
  Pop $0
  StrCmp $0 0 0 gagal
  ${EnableX64FSRedirection}
!endif
  ClearErrors
  ; version 2.0 and older: fails here if it is still open
  Delete "$INSTDIR\PemutarVideo.exe"
  IfErrors gagal
  Delete "$DESKTOP\Pemutar Video.lnk"
  Delete "$SMPROGRAMS\Pemutar Video.lnk"
  Delete "$INSTDIR\VideoPlayer.exe"
  Rename "$INSTDIR\electron.exe" "$INSTDIR\VideoPlayer.exe"
  IfErrors gagal
  Delete "$INSTDIR\resources\default_app.asar"
  SetOutPath "$INSTDIR\resources\app"
  File /r /x test.js /x BACA-SAYA.txt "app\*.*"
  SetOutPath $INSTDIR
  WriteUninstaller "$INSTDIR\Uninstall.exe"
  CreateShortcut "$DESKTOP\Video Player.lnk" "$INSTDIR\VideoPlayer.exe"
  CreateShortcut "$SMPROGRAMS\Video Player.lnk" "$INSTDIR\VideoPlayer.exe"
  WriteRegStr HKCU "${UNKEY}" "DisplayName" "Video Player"
  WriteRegStr HKCU "${UNKEY}" "Publisher" "tatssuya0"
  WriteRegStr HKCU "${UNKEY}" "DisplayIcon" "$INSTDIR\VideoPlayer.exe"
  WriteRegStr HKCU "${UNKEY}" "UninstallString" '"$INSTDIR\Uninstall.exe"'
  Return
gagal:
  MessageBox MB_ICONSTOP "Pemasangan gagal. Cek internet dan ruang disk, tutup Video Player kalau sedang terbuka, lalu coba lagi." /SD IDOK
  Abort
SectionEnd

Section "Uninstall"
  Delete "$DESKTOP\Video Player.lnk"
  Delete "$SMPROGRAMS\Video Player.lnk"
  ; if the app is still open its exe is locked: stop before removing half of it
  ClearErrors
  Delete "$INSTDIR\VideoPlayer.exe"
  IfErrors 0 +3
  MessageBox MB_ICONSTOP "Tutup Video Player dulu, lalu coba lagi." /SD IDOK
  Abort
  RMDir /r "$INSTDIR"
  DeleteRegKey HKCU "${UNKEY}"
SectionEnd

; ============================================================================
; Hizli Indirici - Inno Setup installer
; ============================================================================
; Kullanici: kurulum sonunda "Install Location" (hedef klasor) penceresinden
;           kendi bilgisayari icin uygun yeri secebilir.
; ============================================================================
[Setup]
AppName=Hizli Indirici
AppVersion=1.0.0
DefaultDirName={userpf}\Hizli Indirici
DefaultGroupName=Hizli Indirici
OutputDir=installer_output
OutputBaseFilename=HizliIndirici-Setup
Compression=lzma
SolidCompression=yes
ArchitecturesInstallIn64BitMode=x64

[Tasks]
Name: "desktopicon"; Description: "Masaustu kisayolunu ekle"; GroupDescription: "Ekler"

[Files]
Source: "downloader.py"; DestDir: "{app}"; Flags: ignoreversion

[Icons]
Name: "{group}\Hizli Indirici"; Filename: "{app}\downloader.py"; WorkingDir: "{app}"; Flags: runwith
Name: "{autodesktop}\Hizli Indirici"; Filename: "{app}\downloader.py"; Tasks: desktopicon; WorkingDir: "{app}"; Flags: runwith

[Run]
Filename: "{app}\downloader.py"; Description: "Hizli Indirici'yi baslat"; Flags: nowait postinstall

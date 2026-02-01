; Script Inno Setup pour PNJDR – installeur Windows .exe
; L'utilisateur n'a qu'à lancer ce .exe : tout est installé (app, menu Démarrer, option bureau, désinstallateur).
; Prérequis : Flutter build Windows déjà fait (build\windows\x64\runner\Release).
; Lancer depuis la racine du projet : iscc packaging\pnjdr.iss
; Ou : "C:\Program Files (x86)\Inno Setup 6\ISCC.exe" packaging\pnjdr.iss

#define MyAppName "PNJDR"
#define MyAppVersion "1.0.0"
#define MyAppPublisher "DesertYGL"
#define MyAppURL "https://www.gnu.org/licenses/gpl-3.0.html"
#define MyAppExeName "pnjdr.exe"
; Chemin relatif au dossier contenant ce .iss (packaging/) : parent = racine projet
#define BuildRelease "..\build\windows\x64\runner\Release"

[Setup]
AppId={{A1B2C3D4-E5F6-7890-ABCD-EF1234567890}
AppName={#MyAppName}
AppVersion={#MyAppVersion}
AppPublisher={#MyAppPublisher}
AppPublisherURL={#MyAppURL}
AppSupportURL={#MyAppURL}
AppCopyright=GPL-3.0 - {#MyAppPublisher}
DefaultDirName={autopf}\{#MyAppName}
DefaultGroupName={#MyAppName}
DisableProgramGroupPage=yes
OutputDir=..\dist
OutputBaseFilename=pnjdr_{#MyAppVersion}_windows_x64_setup
SetupIconFile=..\windows\runner\resources\app_icon.ico
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
ShowLanguageDialog=no
PrivilegesRequired=admin
ArchitecturesAllowed=x64
ArchitecturesInstallIn64BitMode=x64

[Languages]
Name: "french"; MessagesFile: "compiler:Languages\French.isl"

[Tasks]
Name: "desktopicon"; Description: "Créer une icône sur le bureau"; GroupDescription: "Icônes supplémentaires:"; Flags: unchecked

[Files]
; Tout le dossier Release (pnjdr.exe + DLL Flutter + data)
Source: "{#BuildRelease}\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{group}\{#MyAppName}"; Filename: "{app}\{#MyAppExeName}"
Name: "{group}\Désinstaller {#MyAppName}"; Filename: "{uninstallexe}"
Name: "{autodesktop}\{#MyAppName}"; Filename: "{app}\{#MyAppExeName}"; Tasks: desktopicon

[Run]
Filename: "{app}\{#MyAppExeName}"; Description: "Lancer {#MyAppName}"; Flags: nowait postinstall skipifsilent

[UninstallDelete]
Type: dirandfiles; Name: "{app}"

#define AppName "KI DAS Contrôle"
#define AppVersion "1.0.0"
#define AppExeName "kidas_controle.exe"

[Setup]
AppId={{6A9D43F2-5F4B-4C27-93A7-7A662EB2B991}
AppName={#AppName}
AppVersion={#AppVersion}
AppPublisher="KI DAS"
DefaultDirName={autopf}\KI DAS Contrôle
DefaultGroupName=KI DAS Contrôle
OutputDir=.
OutputBaseFilename=kidas-controle-setup
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
ArchitecturesInstallIn64BitMode=x64
PrivilegesRequired=admin
UninstallDisplayIcon={app}\{#AppExeName}

[Files]
Source: "..\build\windows\x64\runner\Release\*"; DestDir: "{app}"; Flags: recursesubdirs ignoreversion

[Icons]
Name: "{autoprograms}\KI DAS Contrôle"; Filename: "{app}\{#AppExeName}"
Name: "{autodesktop}\KI DAS Contrôle"; Filename: "{app}\{#AppExeName}"; Tasks: desktopicon

[Tasks]
Name: "desktopicon"; Description: "Créer un raccourci sur le bureau"; GroupDescription: "Raccourcis :"

[Run]
Filename: "{app}\{#AppExeName}"; Description: "Lancer KI DAS Contrôle"; Flags: postinstall nowait skipifsilent

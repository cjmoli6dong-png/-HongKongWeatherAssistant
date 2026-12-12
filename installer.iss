#define MyAppName "香港天气助手"
#define MyAppVersion "0.1.0"
#define MyAppExeName "HongKongWeatherAssistant.exe"

[Setup]
AppId={{E3D23E90-6C6B-4C54-A0D1-1A2D33A2D4B1}
AppName={#MyAppName}
AppVersion={#MyAppVersion}
DefaultDirName={autopf}\HongKongWeatherAssistant
DefaultGroupName={#MyAppName}
OutputDir=release
OutputBaseFilename=HongKongWeatherAssistant_Setup
Compression=lzma
SolidCompression=yes
WizardStyle=modern
ArchitecturesInstallIn64BitMode=x64
UninstallDisplayIcon={app}\{#MyAppExeName}

[Files]
Source: "dist\{#MyAppExeName}"; DestDir: "{app}"; Flags: ignoreversion

[Icons]
Name: "{autoprograms}\{#MyAppName}"; Filename: "{app}\{#MyAppExeName}"
Name: "{autodesktop}\{#MyAppName}"; Filename: "{app}\{#MyAppExeName}"; Tasks: desktopicon

[Tasks]
Name: "desktopicon"; Description: "创建桌面快捷方式"; GroupDescription: "附加快捷方式："; Flags: unchecked

[Run]
Filename: "{app}\{#MyAppExeName}"; Description: "启动{#MyAppName}"; Flags: nowait postinstall skipifsilent

[Setup]
AppId={{9F4D7B65-18A2-4F5B-A2E9-2C5B7B6E7A10}
AppName=GENSET AI DESK 4.0 TEST
AppVersion=4.0.0-test
DefaultDirName={autopf}\GENSET AI DESK 4.0
DefaultGroupName=GENSET AI DESK 4.0
OutputDir=installer_output
OutputBaseFilename=GENSET_AI_DESK_4_Setup
Compression=lzma
SolidCompression=yes
ArchitecturesInstallIn64BitMode=x64
[Files]
Source: "dist\GENSET_AI_DESK\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs
[Icons]
Name: "{group}\GENSET AI DESK 4.0 TEST"; Filename: "{app}\GENSET_AI_DESK.exe"
Name: "{autodesktop}\GENSET AI DESK 4.0 TEST"; Filename: "{app}\GENSET_AI_DESK.exe"
[Run]
Filename: "{app}\GENSET_AI_DESK.exe"; Description: "Launch GENSET AI DESK 4.0 TEST"; Flags: postinstall nowait skipifsilent

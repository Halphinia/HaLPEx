[Setup]
AppName=HaLPEx
AppVersion=1.0
DefaultDirName={autopf}\HaLPEx
DefaultGroupName=HaLPEx
OutputDir=Output
OutputBaseFilename=HaLPEx_Setup

[Files]
Source: "C:\Users\hforb\OneDrive\Documents\Projects\HaLPEx\dist\halpex.exe"; DestDir: "{app}"; Flags: ignoreversion

[Registry]
Root: HKCU; Subkey: "Software\Classes\*\shell\HaLPEx"; ValueType: string; ValueName: ""; ValueData: "[HaLPEx] Copy Unix Path"; Flags: uninsdeletekey
Root: HKCU; Subkey: "Software\Classes\*\shell\HaLPEx"; ValueType: string; ValueName: "Position"; ValueData: "Top"; Flags: uninsdeletekey
Root: HKCU; Subkey: "Software\Classes\*\shell\HaLPEx\command"; ValueType: string; ValueName: ""; ValueData: """{app}\HaLPEx.exe"" ""%1"""; Flags: uninsdeletekey

Root: HKCU; Subkey: "Software\Classes\Directory\shell\HaLPEx"; ValueType: string; ValueName: ""; ValueData: "[HaLPEx] Copy Unix Path"; Flags: uninsdeletekey
Root: HKCU; Subkey: "Software\Classes\Directory\shell\HaLPEx"; ValueType: string; ValueName: "Position"; ValueData: "Top"; Flags: uninsdeletekey
Root: HKCU; Subkey: "Software\Classes\Directory\shell\HaLPEx\command"; ValueType: string; ValueName: ""; ValueData: """{app}\HaLPEx.exe"" ""%1"""; Flags: uninsdeletekey

Root: HKCU; Subkey: "Software\Classes\Directory\Background\shell\HaLPEx"; ValueType: string; ValueName: ""; ValueData: "[HaLPEx] Copy Unix Path"; Flags: uninsdeletekey
Root: HKCU; Subkey: "Software\Classes\Directory\Background\shell\HaLPEx"; ValueType: string; ValueName: "Position"; ValueData: "Top"; Flags: uninsdeletekey
Root: HKCU; Subkey: "Software\Classes\Directory\Background\shell\HaLPEx\command"; ValueType: string; ValueName: ""; ValueData: """{app}\HaLPEx.exe"" ""%V"""; Flags: uninsdeletekey
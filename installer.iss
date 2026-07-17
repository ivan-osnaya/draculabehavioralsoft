#define MyAppName "Behavioral Analysis Suite"
#define MyAppVersion "0.2"
#define MyAppExeName "BehavioralAnalysisSuite.exe"

[Setup]
AppId={{7D485230-B55E-42E9-9846-8E998D68B473}
AppName={#MyAppName}
AppVersion={#MyAppVersion}
DefaultDirName={autopf}\Behavioral Analysis Suite
DefaultGroupName=Behavioral Analysis Suite
DisableProgramGroupPage=yes
OutputDir=installer_output
OutputBaseFilename=BehavioralAnalysisSuiteSetup
Compression=lzma
SolidCompression=yes
WizardStyle=modern
ArchitecturesInstallIn64BitMode=x64compatible
PrivilegesRequired=lowest
UninstallDisplayIcon={app}\{#MyAppExeName}

[Tasks]
Name: "desktopicon"; Description: "Create a desktop shortcut"; Flags: unchecked

[Files]
Source: "dist\BehavioralAnalysisSuite\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{autoprograms}\Behavioral Analysis Suite"; Filename: "{app}\{#MyAppExeName}"
Name: "{autodesktop}\Behavioral Analysis Suite"; Filename: "{app}\{#MyAppExeName}"; Tasks: desktopicon

[Run]
Filename: "{app}\{#MyAppExeName}"; Description: "Launch Behavioral Analysis Suite"; Flags: nowait postinstall skipifsilent

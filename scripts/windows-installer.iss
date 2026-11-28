#ifndef AppVersion
  #error AppVersion must be supplied by the build workflow
#endif
#ifndef SourceDir
  #error SourceDir must be supplied by the build workflow
#endif
#ifndef OutputDir
  #error OutputDir must be supplied by the build workflow
#endif
#ifndef OutputName
  #error OutputName must be supplied by the build workflow
#endif

[Setup]
AppId={{D453EF44-F8AA-477D-8E4A-5062B915477A}
AppName=Zeedle
AppVersion={#AppVersion}
AppPublisher=Zeedle
DefaultDirName={localappdata}\Programs\Zeedle
DefaultGroupName=Zeedle
DisableProgramGroupPage=yes
PrivilegesRequired=lowest
PrivilegesRequiredOverridesAllowed=dialog
OutputDir={#OutputDir}
OutputBaseFilename={#OutputName}
Compression=lzma2/ultra64
SolidCompression=yes
WizardStyle=modern
UninstallDisplayIcon={app}\zeedle-qt.exe
ArchitecturesInstallIn64BitMode=x64

[Tasks]
Name: "desktopicon"; Description: "Create a desktop shortcut"; GroupDescription: "Additional shortcuts:"; Flags: unchecked

[Files]
Source: "{#SourceDir}\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{autoprograms}\Zeedle"; Filename: "{app}\zeedle-qt.exe"
Name: "{autodesktop}\Zeedle"; Filename: "{app}\zeedle-qt.exe"; Tasks: desktopicon

[Run]
Filename: "{app}\zeedle-qt.exe"; Description: "Launch Zeedle"; Flags: postinstall nowait skipifsilent

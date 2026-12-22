#define AppName "Revcord"
#define AppVersion "1.0.0"
#define AppPublisher "Revcord"

[Setup]
AppId={{A4D7B3E1-6C22-4F91-9B9B-4E5643524431}
AppName={#AppName}
AppVersion={#AppVersion}
AppPublisher={#AppPublisher}
DefaultDirName={localappdata}\Programs\Revcord
DefaultGroupName=Revcord
OutputDir=..\..\dist-installer
OutputBaseFilename=Revcord-Setup
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
PrivilegesRequired=lowest
ArchitecturesInstallIn64BitMode=x64
UninstallDisplayIcon={app}\RevcordInstaller.exe

[Files]
Source: "..\..\dist\*"; DestDir: "{app}\Revcord\dist"; Flags: recursesubdirs ignoreversion
Source: "..\..\dist\Installer\VencordInstallerCli.exe"; DestDir: "{app}"; DestName: "RevcordInstaller.exe"; Flags: ignoreversion

[Icons]
Name: "{group}\Revcord Installer"; Filename: "{app}\Install-Revcord.cmd"
Name: "{group}\Uninstall Revcord"; Filename: "{uninstallexe}"

[Run]
Filename: "{app}\Install-Revcord.cmd"; Description: "Install Revcord into Discord"; Flags: postinstall nowait skipifsilent

[UninstallRun]
Filename: "{app}\RevcordInstaller.exe"; Parameters: "--uninstall"; Flags: runhidden

[Code]
procedure CurStepChanged(CurStep: TSetupStep);
var
  Cmd: string;
begin
  if CurStep = ssPostInstall then
  begin
    Cmd := 'set "VENCORD_USER_DATA_DIR=' + ExpandConstant('{app}\Revcord') + '" && set "VENCORD_DEV_INSTALL=1" && "' + ExpandConstant('{app}\RevcordInstaller.exe') + '" --install';
    SaveStringToFile(ExpandConstant('{app}\Install-Revcord.cmd'), Cmd + #13#10, False);
  end;
end;

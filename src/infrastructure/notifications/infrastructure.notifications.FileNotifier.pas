unit infrastructure.notifications.FileNotifier;

interface

uses
  domain.interfaces.INotifier;

type
  TFileNotifier = class(TInterfacedObject, INotifier)
  public
    procedure Notify(const AMessage: string);
  end;

implementation

uses
  System.SysUtils,
  System.Classes;

procedure TFileNotifier.Notify(const AMessage: string);
var
  LFile: TextFile;
  LLine: string;
  LDirectory: string;
  LFileName: string;
begin
  LDirectory := ExtractFilePath(ParamStr(0)) + 'logs';
  LFileName := Concat(LDirectory, '\caixaeletronico.log');
  ForceDirectories(LDirectory);
  AssignFile(LFile, LFileName);

  if FileExists(LFileName) then
    Append(LFile)
  else
    Rewrite(LFile);

  try
    LLine := FormatDateTime('yyyy-mm-dd hh:nn:ss', Now)
      + ' - ' + AMessage;
    Writeln(LFile, LLine);
  finally
    CloseFile(LFile);
  end;
end;

end.

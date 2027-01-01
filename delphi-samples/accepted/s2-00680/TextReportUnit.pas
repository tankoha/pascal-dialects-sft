unit TextReportUnit;

interface

uses
  System.SysUtils, System.Classes, System.Generics.Collections;

type
  TextReport = class
  private
    FLines: TList<string>;
  public
    constructor Create(Lines: TList<string>);
    function BuildReport: string;
  end;

implementation

{ TextReport }

constructor TextReport.Create(Lines: TList<string>);
begin
  FLines := Lines;
end;

function TextReport.BuildReport: string;
var
  i: Integer;
  Line: string;
begin
  Result := '';
  for i := 0 to FLines.Count - 1 do
  begin
    Line := Format('%2d: %s', [i + 1, FLines[i]]);
    if Result <> '' then
      Result := Result + sLineBreak;
    Result := Result + Line;
  end;
end;

end.

unit ReportGenerator;

interface

uses
  System.SysUtils, System.Generics.Collections;

type
  TReportGenerator<T> = class
  public
    function GenerateReport(Items: TList<T>; Separator: string): string;
  end;

implementation

function TReportGenerator<T>.GenerateReport(Items: TList<T>; Separator: string): string;
var
  ResultLines: TList<string>;
  Line: string;
  i: Integer;
begin
  ResultLines := TList<string>.Create;
  try
    for i := 0 to Items.Count - 1 do
    begin
      Line := Format('Line %d: %s', [i + 1, Items[i]]);
      ResultLines.Add(Line);
    end;
    Result := String.Join(Separator, ResultLines.ToArray);
  finally
    ResultLines.Free;
  end;
end;

end.

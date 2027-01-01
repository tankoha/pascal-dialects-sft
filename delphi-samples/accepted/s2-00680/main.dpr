program TestTextReport;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Collections, TextReportUnit;

var
  Report: TextReport;
  Lines: TList<string>;
begin
  Lines := TList<string>.Create;
  try
    Lines.Add('First');
    Lines.Add('Second');
    Lines.Add('Third');

    Report := TextReport.Create(Lines);
    try
      Writeln(Report.BuildReport);
    finally
      Report.Free;
    end;
  finally
    Lines.Free;
  end;
end.

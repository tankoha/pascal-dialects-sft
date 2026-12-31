program TestReportGenerator;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections, ReportGenerator;

var
  Generator: TReportGenerator<string>;
  Colors: TList<string>;
  Report: string;
begin
  Generator := TReportGenerator<string>.Create;
  try
    Colors := TList<string>.Create;
    try
      Colors.Add('Red');
      Colors.Add('Green');
      Colors.Add('Blue');
      Report := Generator.GenerateReport(Colors, ' | ');
      Writeln(Report);
    finally
      Colors.Free;
    end;
  finally
    Generator.Free;
  end;
end.

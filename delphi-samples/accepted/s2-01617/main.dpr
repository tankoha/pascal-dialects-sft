program DateFormatting;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.DateUtils;

type
  TDateFormatter = class
  public
    function FormatDate(D: TDateTime): string;
  end;

function TDateFormatter.FormatDate(D: TDateTime): string;
begin
  Result := DateToStr(D) + ' ' + TimeToStr(D);
end;

var
  F: TDateFormatter;
  D: TDateTime;
begin
  F := TDateFormatter.Create;
  try
    D := EncodeDate(2024, 1, 15);
    Writeln(F.FormatDate(D));
  finally
    F.Free;
  end;
end.

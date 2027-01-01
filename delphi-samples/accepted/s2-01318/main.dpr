program DateFormatter;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.DateUtils;

type
  IDateFormatter = interface
    ['{858B8E3F-667B-4A5D-812A-2B7C9D1F2E3A}']
    function FormatDate(const ADate: TDateTime): string;
  end;

  TMyDateFormatter = class(TInterfacedObject, IDateFormatter)
  public
    function FormatDate(const ADate: TDateTime): string;
  end;

function TMyDateFormatter.FormatDate(const ADate: TDateTime): string;
begin
  try
    Result := FormatDateTime('yyyy-mm-dd', ADate);
  except
    on E: Exception do
      Result := 'Error: ' + E.Message;
  end;
end;

var
  Formatter: IDateFormatter;
  D: TDateTime;
begin
  Formatter := TMyDateFormatter.Create;
  try
    D := EncodeDate(2023, 10, 15);
    Writeln(Formatter.FormatDate(D));
  finally
    Formatter := nil;
  end;
end.

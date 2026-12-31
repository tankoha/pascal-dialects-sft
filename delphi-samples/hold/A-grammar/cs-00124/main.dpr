program DaysBetweenDates;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.DateUtils;

type
  TUtils<T> = class
  public
    class function DaysBetween(Date1, Date2: string): Integer;
  end;

{ TUtils<T> }

class function TUtils<T>.DaysBetween(Date1, Date2: string): Integer;
var
  D1, D2: TDateTime;
  F: TFormatSettings;
begin
  F := DefaultFormatSettings;
  F.ShortDateFormat := 'yyyy-mm-dd';
  D1 := StrToDateTime(Date1, F);
  D2 := StrToDateTime(Date2, F);
  Result := DaysBetween(D1, D2);
end;

begin
  Writeln(TUtils<string>.DaysBetween('2023-01-01', '2023-01-10'));
end.

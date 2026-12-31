unit MyDateUtils;

interface

type
  TDateHelper = record
  class function DaysBetween(Date1, Date2: TDate): Integer; static;
  end;

implementation

uses
  System.SysUtils, System.DateUtils;

class function TDateHelper.DaysBetween(Date1, Date2: TDate): Integer; static;
begin
  Result := Abs(Round(Date2 - Date1));
end;

end.

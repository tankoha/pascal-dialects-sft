unit Days;

interface

uses
  System.SysUtils, System.TypInfo;

type
  TDayOfWeek = (Mon, Tue, Wed, Thu, Fri, Sat, Sun);

  EInvalidDayException = class(Exception);

  function ParseDay(const S: string): TDayOfWeek;

implementation

function ParseDay(const S: string): TDayOfWeek;
var
  Lower: string;
begin
  Lower := S;
  Lower := Lower.ToLower;
  if (Lower = 'monday') or (Lower = 'mon') then
    Result := Mon
  else if (Lower = 'tuesday') or (Lower = 'tue') then
    Result := Tue
  else if (Lower = 'wednesday') or (Lower = 'wed') then
    Result := Wed
  else if (Lower = 'thursday') or (Lower = 'thu') then
    Result := Thu
  else if (Lower = 'friday') or (Lower = 'fri') then
    Result := Fri
  else if (Lower = 'saturday') or (Lower = 'sat') then
    Result := Sat
  else if (Lower = 'sunday') or (Lower = 'sun') then
    Result := Sun
  else
    raise EInvalidDayException.CreateFmt('Invalid day: %s', [S]);
end;

end.

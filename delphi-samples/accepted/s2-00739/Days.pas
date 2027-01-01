unit Days;

interface

uses
  System.SysUtils;

type
  TDay = (Monday, Tuesday, Wednesday, Thursday, Friday, Saturday, Sunday);

function IsWeekendDay(ADay: TDay): Boolean;
procedure TestWeekendDay;

implementation

function IsWeekendDay(ADay: TDay): Boolean;
begin
  if (ADay = Saturday) or (ADay = Sunday) then
    Result := True
  else if ADay in [Monday, Tuesday, Wednesday, Thursday, Friday] then
    Result := False
  else
    raise Exception.Create('Invalid day');
end;

procedure TestWeekendDay;
begin
  try
    if IsWeekendDay(TDay.Sunday) then
      Writeln('Today is a weekend day')
    else
      Writeln('Today is not a weekend day');
  except
    on E: Exception do
      Writeln('Error: ', E.Message);
  end;
end;

end.

program ImportantDays;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.TypInfo;

type
  TDay = (Monday, Tuesday, Wednesday, Thursday, Friday, Saturday, Sunday);
  TImportance = (Low, Medium, High);
  TAppointment = record
    Day: TDay;
    Importance: TImportance;
  end;

var
  ImportantDays: set of TDay;
  App: TAppointment;
  D: TDay;
begin
  ImportantDays := [Monday, Wednesday, Friday];

  for D := Monday to Sunday do
  begin
    App.Day := D;
    App.Importance := Low;

    if D in ImportantDays then
    begin
      App.Importance := Medium;
      WriteLn('Day: ', GetEnumName(TypeInfo(TDay), Ord(D)), '; Importance: ', GetEnumName(TypeInfo(TImportance), Ord(App.Importance)));
    end;
  end;
end.

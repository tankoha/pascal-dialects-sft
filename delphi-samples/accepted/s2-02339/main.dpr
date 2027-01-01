program TextStatsTest;

{$APPTYPE CONSOLE}

uses
  TextStatsUnit, System.SysUtils;

var
  Stats: TTextStats<Integer>;
begin
  Stats := GetTextStats('Hello123!');
  Writeln('lowercase: ', Stats.Lowercase, ', uppercase: ', Stats.Uppercase, ', digits: ', Stats.Digits, ', other: ', Stats.Other);
end.

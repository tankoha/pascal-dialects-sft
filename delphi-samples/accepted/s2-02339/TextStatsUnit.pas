unit TextStatsUnit;

interface

uses
  System.SysUtils;

type
  TTextStats<T> = record
    Lowercase, Uppercase, Digits, Other: T;
  end;

function GetTextStats(const Text: string): TTextStats<Integer>; overload;
function GetTextStats(const Text: string; var Stats: TTextStats<Integer>): TTextStats<Integer>; overload;

implementation

function GetTextStats(const Text: string): TTextStats<Integer>;
var
  Stats: TTextStats<Integer>;
begin
  Stats := GetTextStats(Text, Stats);
  Result := Stats;
end;

function GetTextStats(const Text: string; var Stats: TTextStats<Integer>): TTextStats<Integer>;
var
  I: Integer;
  C: Char;
begin
  Stats.Lowercase := 0;
  Stats.Uppercase := 0;
  Stats.Digits := 0;
  Stats.Other := 0;

  for I := 1 to Text.Length do
  begin
    C := Text[I];
    if (C >= 'a') and (C <= 'z') then
      Inc(Stats.Lowercase)
    else if (C >= 'A') and (C <= 'Z') then
      Inc(Stats.Uppercase)
    else if (C >= '0') and (C <= '9') then
      Inc(Stats.Digits)
    else
      Inc(Stats.Other);
  end;

  Result := Stats;
end;

end.

program SubsetCount;
{$APPTYPE CONSOLE}

uses
  System.SysUtils;

function CountSubsets(const Numbers: array of Integer; Target: Integer; Start: Integer): Integer;
begin
  if Target = 0 then
    Result := 1
  else if (Target < 0) or (Start >= Length(Numbers)) then
    Result := 0
  else
    Result := CountSubsets(Numbers, Target, Start + 1) +
              CountSubsets(Numbers, Target - Numbers[Start], Start + 1);
end;

var
  Target: Integer;
  N, I: Integer;
  Numbers: array of Integer;
begin
  Target := 5;
  SetLength(Numbers, 3);
  Numbers[0] := 2;
  Numbers[1] := 3;
  Numbers[2] := 6;

  Writeln('Result: ', CountSubsets(Numbers, Target, 0));
end.

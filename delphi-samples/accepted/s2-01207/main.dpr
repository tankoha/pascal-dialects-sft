program EvenOdd;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes;

type
  TParity = (pEven, pOdd);

function GetParity(Value: Integer): TParity;
begin
  if Value mod 2 = 0 then
    Result := pEven
  else
    Result := pOdd;
end;

var
  InputLine: string;
  Parity: TParity;
  Number: Integer;
  Tokens: TArray<string>;
  I: Integer;
begin
  InputLine := '2 3 4 5 6 7 8 9 10 11';
  Tokens := InputLine.Split([' ']);
  for I := 0 to High(Tokens) do
  begin
    if not TryStrToInt(Tokens[I], Number) then
      Continue;
    Parity := GetParity(Number);
    case Parity of
      pEven: Writeln('even');
      pOdd: Writeln('odd');
    end;
  end;
end.

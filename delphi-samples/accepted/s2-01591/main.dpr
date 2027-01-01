program ParseNumbers;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes;

type
  TSign = (spPositive, spNegative, spZero);

var
  Input: string;
  Tokens: TArray<string>;
  Counts: array[TSign] of Integer;
  i: Integer;
  Token: string;
  Sign: TSign;
  Value: Double;
begin
  Input := '1.5, -2.3, 0, 4.7';
  Tokens := Input.Split([',']);
  FillChar(Counts, SizeOf(Counts), 0);

  for var i := 0 to High(Tokens) do
  begin
    Token := Tokens[i];
    if TryStrToFloat(Token, Value) then
    begin
      if Value > 0 then
        Sign := spPositive
      else if Value < 0 then
        Sign := spNegative
      else
        Sign := spZero;

      Inc(Counts[Sign]);
    end;
  end;

  Writeln('Positive: ', Counts[spPositive]);
  Writeln('Negative: ', Counts[spNegative]);
  Writeln('Zero: ', Counts[spZero]);
end.

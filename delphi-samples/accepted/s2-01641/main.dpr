program CurrencyFormatterDemo;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Math;

type
  TFormatter = class
  public
    function FormatValue(Value: Double): string; virtual;
  end;

  TCurrencyFormatter = class(TFormatter)
  public
    function FormatValue(Value: Double): string; override;
  end;

{ TFormatter }

function TFormatter.FormatValue(Value: Double): string;
begin
  Result := FloatToStr(Value);
end;

{ TCurrencyFormatter }

function TCurrencyFormatter.FormatValue(Value: Double): string;
var
  Sign: string;
  Amount: string;
begin
  if Value < 0 then
  begin
    Sign := '-';
    Amount := FloatToStr(-Value);
  end
  else
  begin
    Sign := '';
    Amount := FloatToStr(Value);
  end;

  // Remove trailing zeros and decimal point if unnecessary
  if Pos('.', Amount) > 0 then
  begin
    while (Amount[Length(Amount)] = '0') and (Length(Amount) > Pos('.', Amount) + 1) do
      Delete(Amount, Length(Amount), 1);
    if Amount[Length(Amount)] = '.' then
      Delete(Amount, Length(Amount), 1);
  end;

  Result := Sign + '$' + Amount;
end;

var
  currencyFormatter: TCurrencyFormatter;
  Values: array[0..2] of Double;
begin
  currencyFormatter := TCurrencyFormatter.Create;
  try
    Values[0] := 123.456;
    Values[1] := -987.654;
    Values[2] := 1000.00;

    for var i := 0 to High(Values) do
      Writeln(currencyFormatter.FormatValue(Values[i]));
  finally
    currencyFormatter.Free;
  end;
end.

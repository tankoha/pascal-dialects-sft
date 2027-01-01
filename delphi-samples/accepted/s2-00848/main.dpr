program FractionDemo;
{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TFraction = class
  private
    FNumerator: Double;
    FDenominator: Double;
  public
    constructor Create(Numerator, Denominator: Double);
    function ToDouble: Double;
    function Describe: string;
  end;

{ TFraction }

constructor TFraction.Create(Numerator, Denominator: Double);
begin
  FNumerator := Numerator;
  FDenominator := Denominator;
end;

function TFraction.ToDouble: Double;
begin
  Result := FNumerator / FDenominator;
end;

function TFraction.Describe: string;
begin
  Result := Format('%d/%d', [Round(FNumerator), Round(FDenominator)]);
end;

var
  Fraction: TFraction;
begin
  Fraction := TFraction.Create(1.0, 2.0);
  try
    Writeln(Format('%.1f', [Fraction.ToDouble]));
    Writeln(Fraction.Describe);
  finally
    Fraction.Free;
  end;
end.

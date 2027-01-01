program UnitConverter;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Math;

type
  TUnit = (muMeter, muCentimeter, muInch, muFoot);

  TConversionFactors = record
    ToMeter, ToCentimeter, ToInch, ToFoot: Double;
  end;

  TConverter = record
    Factors: TConversionFactors;
    class function Convert<T>(Value: Double; Factor: Double): T; static;
  end;

class function TConverter.Convert<T>(Value: Double; Factor: Double): T; static;
begin
  Result := T(Value * Factor);
end;

var
  Factors: TConversionFactors;
  Converter: TConverter;
  Meters: Double;
begin
  Factors.ToMeter := 1.0;
  Factors.ToCentimeter := 100.0;
  Factors.ToInch := 39.3701;
  Factors.ToFoot := 3.28084;

  Converter.Factors := Factors;

  Meters := 100.0;

  Writeln('100 meters =');
  Writeln(TConverter.Convert<Double>(Meters, Factors.ToCentimeter):0:2, ' centimeters');
  Writeln(TConverter.Convert<Double>(Meters, Factors.ToInch):0:2, ' inches');
  Writeln(TConverter.Convert<Double>(Meters, Factors.ToFoot):0:2, ' feet');
end.

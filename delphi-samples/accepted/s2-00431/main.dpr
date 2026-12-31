program SphereVolume;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Math;

type
  TSphereResult = record
    Radius: Double;
    Volume: Double;
  end;

  TUtils = class
  public
    class function CalculateSphereVolume<T>(Radius: T): TSphereResult;
  end;

class function TUtils.CalculateSphereVolume<T>(Radius: T): TSphereResult;
var
  r: Double;
begin
  r := Radius;
  Result.Radius := r;
  Result.Volume := (4.0 / 3.0) * Pi * r * r * r;
end;

var
  Result: TSphereResult;
begin
  Result := TUtils.CalculateSphereVolume<Double>(2.5);
  WriteLn(Format('Volume of sphere with radius %.1f is %.2f', [Result.Radius, Result.Volume]));
end.

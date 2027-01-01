program CircleAndSphere;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Math;

type
  TCircleData<T> = record
    Radius: T;
  end;

  TUtils = class
  public
    class function CalculateCircleArea<T>(Data: TCircleData<T>): Double;
    class function CalculateSphereVolume<T>(Data: TCircleData<T>): Double;
  end;

class function TUtils.CalculateCircleArea<T>(Data: TCircleData<T>): Double;
begin
  Result := Pi * Sqr(Data.Radius);
end;

class function TUtils.CalculateSphereVolume<T>(Data: TCircleData<T>): Double;
begin
  Result := (4.0 / 3.0) * Pi * Sqr(Data.Radius) * Data.Radius;
end;

var
  CircleData: TCircleData<Double>;
  Area, Volume: Double;
begin
  CircleData.Radius := 5.0;
  Area := TUtils.CalculateCircleArea<Double>(CircleData);
  Volume := TUtils.CalculateSphereVolume<Double>(CircleData);

  WriteLn('Area: ', Format('%.2f', [Area]));
  WriteLn('Volume: ', Format('%.2f', [Volume]));
end.

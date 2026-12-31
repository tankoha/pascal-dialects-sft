program TrafficLightTest;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Types;

type
  TTrafficLightColor = (tlRed, tlYellow, tlGreen);

  TrafficLight = class
  public
    class function CanProceed<TCurrentColor>(const Allowed: TSet<TCurrentColor>; Current: TCurrentColor): Boolean; static;
  end;

{ TrafficLight }

class function TrafficLight.CanProceed<TCurrentColor>(const Allowed: TSet<TCurrentColor>; Current: TCurrentColor): Boolean;
begin
  Result := Current in Allowed;
end;

var
  AllowedForGo: TSet<TTrafficLightColor>;
  AllowedForStop: TSet<TTrafficLightColor>;
begin
  AllowedForGo := [tlGreen];
  AllowedForStop := [tlRed, tlYellow];

  Writeln('Can proceed when light is green? ', TrafficLight.CanProceed<TTrafficLightColor>(AllowedForGo, tlGreen));
  Writeln('Can proceed when light is red? ', TrafficLight.CanProceed<TTrafficLightColor>(AllowedForGo, tlRed));
  Writeln('Can stop when light is yellow? ', TrafficLight.CanProceed<TTrafficLightColor>(AllowedForStop, tlYellow));
  Writeln('Can stop when light is green? ', TrafficLight.CanProceed<TTrafficLightColor>(AllowedForStop, tlGreen));
end.

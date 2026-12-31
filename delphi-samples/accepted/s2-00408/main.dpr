program TrafficLightTest;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Types;

type
  TTrafficLightColor = (tlRed, tlYellow, tlGreen);
  TColorSet = set of TTrafficLightColor;

  TrafficLight = class
  public
    class function CanProceed<TCurrentColor>(const Allowed: TColorSet; Current: TCurrentColor): Boolean; static;
  end;

{ TrafficLight }

class function TrafficLight.CanProceed<TCurrentColor>(const Allowed: TColorSet; Current: TCurrentColor): Boolean;
begin
  Result := Current in Allowed;
end;

var
  AllowedForGo: TColorSet;
  AllowedForStop: TColorSet;
begin
  AllowedForGo := [tlGreen];
  AllowedForStop := [tlRed, tlYellow];

  Writeln('Can proceed when light is green? ', TrafficLight.CanProceed<TTrafficLightColor>(AllowedForGo, tlGreen));
  Writeln('Can proceed when light is red? ', TrafficLight.CanProceed<TTrafficLightColor>(AllowedForGo, tlRed));
  Writeln('Can stop when light is yellow? ', TrafficLight.CanProceed<TTrafficLightColor>(AllowedForStop, tlYellow));
  Writeln('Can stop when light is green? ', TrafficLight.CanProceed<TTrafficLightColor>(AllowedForStop, tlGreen));
end.

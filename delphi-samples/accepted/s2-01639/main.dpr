program TestVendingMachine;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, VendingMachine;

var
  availableDrinks: TDrinkSet;
begin
  availableDrinks := [dtCoke, dtWater];
  Writeln('Coke available: ', BoolToStr(IsDrinkAvailable(availableDrinks, dtCoke), True));
  Writeln('Water available: ', BoolToStr(IsDrinkAvailable(availableDrinks, dtWater), True));
  Writeln('Juice available: ', BoolToStr(IsDrinkAvailable(availableDrinks, dtJuice), True));
end.

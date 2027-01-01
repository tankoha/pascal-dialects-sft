unit VendingMachine;

interface

uses
  System.SysUtils;

type
  TDrinkType = (dtCoke, dtWater, dtJuice);
  TDrinkSet = set of TDrinkType;

function IsDrinkAvailable(AvailableDrinks: TDrinkSet; SelectedDrink: TDrinkType): Boolean;

implementation

function IsDrinkAvailable(AvailableDrinks: TDrinkSet; SelectedDrink: TDrinkType): Boolean;
begin
  Result := SelectedDrink in AvailableDrinks;
end;

end.

program VendingMachine;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.TypInfo, System.Generics.Collections;

type
  TVendingMachineState = (Idle, InsertedMoney, DispensingItem);

var
  states: TList<TVendingMachineState>;
  currentState: TVendingMachineState;
begin
  states := TList<TVendingMachineState>.Create;
  try
    currentState := Idle;
    Writeln('Current state: ', GetEnumName(TypeInfo(TVendingMachineState), Ord(currentState)));

    // Insert coin: transition from Idle to InsertedMoney
    states.Add(InsertedMoney);
    currentState := InsertedMoney;
    Writeln('Current state: ', GetEnumName(TypeInfo(TVendingMachineState), Ord(currentState)));

    // Select item: transition from InsertedMoney to DispensingItem
    states.Add(DispensingItem);
    currentState := DispensingItem;
    Writeln('Current state: ', GetEnumName(TypeInfo(TVendingMachineState), Ord(currentState)));

    // Dispense item: transition from DispensingItem to Idle
    states.Add(Idle);
    currentState := Idle;
    Writeln('Current state: ', GetEnumName(TypeInfo(TVendingMachineState), Ord(currentState)));
  finally
    states.Free;
  end;
end.

program VendingMachine;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TVendingState = (vsIdle, vsInsertedMoney, vsDispensingItem);

  EVendingException = class(Exception);

  TVendingMachine = record
  private
    FState: TVendingState;
  public
    class function Make: TVendingMachine; static;
    procedure InsertMoney;
    procedure Dispense;
    property State: TVendingState read FState;
    class function CheckTransition(CurrentState, NewState: TVendingState): Boolean; static;
  end;

{ TVendingMachine }

class function TVendingMachine.Make: TVendingMachine;
begin
  Result.FState := vsIdle;
end;

procedure TVendingMachine.InsertMoney;
begin
  if FState <> vsIdle then
    raise EVendingException.Create('Invalid state for InsertMoney');
  FState := vsInsertedMoney;
  Writeln('Money inserted.');
end;

procedure TVendingMachine.Dispense;
begin
  if FState <> vsInsertedMoney then
    raise EVendingException.Create('Invalid state for Dispense');
  FState := vsDispensingItem;
  Writeln('Dispensing item...');
  FState := vsIdle;
end;

class function TVendingMachine.CheckTransition(CurrentState, NewState: TVendingState): Boolean;
begin
  Result := True;
  case CurrentState of
    vsIdle: Result := (NewState = vsInsertedMoney);
    vsInsertedMoney: Result := (NewState = vsDispensingItem);
    vsDispensingItem: Result := (NewState = vsIdle);
  end;
end;

var
  Machine: TVendingMachine;
begin
  Machine := TVendingMachine.Make;
  try
    try
      Machine.InsertMoney;
      Machine.Dispense;
      Machine.InsertMoney;
    except
      on E: EVendingException do
        Writeln('Error: ', E.Message);
    end;
  end;
end.

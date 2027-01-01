program VendingMachine;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TVendingState = (vsIdle, vsInsertedMoney, vsDispensing);

  TStateChangeHandler = reference to procedure(const State: TVendingState);

  TVendingMachine<T> = class
  private
    FState: TVendingState;
    FOnStateChange: TStateChangeHandler;
  public
    constructor Create;
    procedure SetState(NewState: TVendingState);
    procedure InsertMoney;
    procedure SelectItem;
    procedure Cancel;
    property State: TVendingState read FState;
  end;

constructor TVendingMachine<T>.Create;
begin
  FState := vsIdle;
end;

procedure TVendingMachine<T>.SetState(NewState: TVendingState);
begin
  FState := NewState;
  if Assigned(FOnStateChange) then
    FOnStateChange(FState);
end;

procedure TVendingMachine<T>.InsertMoney;
begin
  case FState of
    vsIdle:
      SetState(vsInsertedMoney);
    vsInsertedMoney:
      raise Exception.Create('Money already inserted');
    vsDispensing:
      raise Exception.Create('Cannot insert money while dispensing');
  end;
end;

procedure TVendingMachine<T>.SelectItem;
begin
  case FState of
    vsIdle:
      raise Exception.Create('No money inserted');
    vsInsertedMoney:
      SetState(vsDispensing);
    vsDispensing:
      raise Exception.Create('Already dispensing');
  end;
end;

procedure TVendingMachine<T>.Cancel;
begin
  case FState of
    vsIdle:
      raise Exception.Create('Nothing to cancel');
    vsInsertedMoney:
      SetState(vsIdle);
    vsDispensing:
      raise Exception.Create('Cannot cancel while dispensing');
  end;
end;

var
  Machine: TVendingMachine<Integer>;
  StateNames: array[TVendingState] of string = ('Idle', 'InsertedMoney', 'Dispensing');
begin
  Machine := TVendingMachine<Integer>.Create;
  Machine.FOnStateChange := procedure(const S: TVendingState)
    begin
      WriteLn('State changed to: ', StateNames[S]);
    end;

  try
    Machine.InsertMoney;
    Machine.SelectItem;
    Machine.Cancel;
  except
    on E: Exception do
      WriteLn('Error: ', E.Message);
  end;

  Machine.Free;
end.

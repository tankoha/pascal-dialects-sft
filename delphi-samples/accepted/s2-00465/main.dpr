program VendingMachine;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.TypInfo;

type
  TVendingState = (Idle, InsertedMoney, Dispensing);

  TVendingMachine = class
  private
    FState: TVendingState;
    procedure TransitionToNewState(NewState: TVendingState);
  public
    constructor Create;
    procedure InsertMoney;
    procedure SelectProduct;
    procedure PrintState;
  end;

{ TVendingMachine }

constructor TVendingMachine.Create;
begin
  FState := Idle;
end;

procedure TVendingMachine.TransitionToNewState(NewState: TVendingState);
begin
  FState := NewState;
  PrintState;
end;

procedure TVendingMachine.InsertMoney;
begin
  if FState = Idle then
    TransitionToNewState(InsertedMoney);
end;

procedure TVendingMachine.SelectProduct;
begin
  if FState = InsertedMoney then
  begin
    Writeln('Dispensing product');
    TransitionToNewState(Dispensing);
    TransitionToNewState(Idle);
  end;
end;

procedure TVendingMachine.PrintState;
begin
  Writeln('Current state: ' + GetEnumName(TypeInfo(TVendingState), Ord(FState)));
end;

var
  Machine: TVendingMachine;
begin
  Machine := TVendingMachine.Create;
  try
    Machine.PrintState; // Idle
    Machine.InsertMoney;
    Machine.SelectProduct;
  finally
    Machine.Free;
  end;
end.

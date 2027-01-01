program VendingMachine;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.TypInfo;

type
  TVendingState = (vsIdle, vsInserted, vsDispensed);

  TVendingMachine = class
  private
    FState: TVendingState;
    FBalance: Integer;
  public
    constructor Create;
    procedure InsertCoin;
    procedure PressButton;
    function GetState: TVendingState;
    function GetBalance: Integer;
  end;

constructor TVendingMachine.Create;
begin
  FState := vsIdle;
  FBalance := 0;
end;

procedure TVendingMachine.InsertCoin;
begin
  if FState = vsIdle then
    FState := vsInserted
  else if FState = vsInserted then
    FBalance := FBalance + 10;
end;

procedure TVendingMachine.PressButton;
begin
  if FState = vsInserted then
  begin
    FBalance := FBalance - 10;
    FState := vsDispensed;
  end;
end;

function TVendingMachine.GetState: TVendingState;
begin
  Result := FState;
end;

function TVendingMachine.GetBalance: Integer;
begin
  Result := FBalance;
end;

var
  Machine: TVendingMachine;
begin
  Machine := TVendingMachine.Create;
  try
    Machine.InsertCoin;
    Machine.InsertCoin;
    Machine.PressButton;
    Machine.InsertCoin;
    Machine.PressButton;

    WriteLn('State: ', GetEnumName(TypeInfo(TVendingState), Ord(Machine.GetState)));
    WriteLn('Balance: ', Machine.GetBalance);
  finally
    Machine.Free;
  end;
end.

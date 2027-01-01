program VendingMachineSimulator;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  VendingMachine = class
  public
    function InsertCoin(Coin: Integer): Integer; virtual;
    function Dispense(Item: Integer): string; virtual;
  end;

  SnackMachine = class(VendingMachine)
  private
    FBalance: Integer;
    procedure AddToBalance(Coin: Integer);
  public
    function InsertCoin(Coin: Integer): Integer; override;
    function Dispense(Item: Integer): string; override;
  end;

{ VendingMachine }

function VendingMachine.InsertCoin(Coin: Integer): Integer;
begin
  Result := 0;
end;

function VendingMachine.Dispense(Item: Integer): string;
begin
  Result := 'Unknown item';
end;

{ SnackMachine }

procedure SnackMachine.AddToBalance(Coin: Integer);
begin
  FBalance := FBalance + Coin;
end;

function SnackMachine.InsertCoin(Coin: Integer): Integer;
begin
  AddToBalance(Coin);
  Result := FBalance;
end;

function SnackMachine.Dispense(Item: Integer): string;
begin
  if FBalance >= 10 then
  begin
    FBalance := FBalance - 10;
    case Item of
      1: Result := 'Chips';
      2: Result := 'Candy';
      3: Result := 'Cookie';
    else
      Result := 'Invalid item';
    end;
  end
  else
    Result := 'Insufficient balance';
end;

var
  machine: SnackMachine;
begin
  machine := SnackMachine.Create;
  try
    Writeln('Balance after inserting 5 coins: ', machine.InsertCoin(5));
    Writeln('Balance after inserting 10 coins: ', machine.InsertCoin(10));
    Writeln('Dispensing item 1: ', machine.Dispense(1));
    Writeln('Dispensing item 2: ', machine.Dispense(2));
    Writeln('Balance after dispensing: ', machine.InsertCoin(0));
  finally
    machine.Free;
  end;
end.

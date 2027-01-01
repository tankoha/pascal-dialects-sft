program VendingMachine;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes;

type
  IVendingMachine = interface
    procedure InsertCoin(value: Integer);
    procedure DispenseItem(item: Integer);
    function GetBalance: Integer;
  end;

  TVendingMachine = class(TInterfacedObject, IVendingMachine)
  private
    FBalance: Integer;
  public
    procedure InsertCoin(value: Integer);
    procedure DispenseItem(item: Integer);
    function GetBalance: Integer;
  end;

{ TVendingMachine }

procedure TVendingMachine.InsertCoin(value: Integer);
begin
  FBalance := FBalance + value;
end;

procedure TVendingMachine.DispenseItem(item: Integer);
begin
  if FBalance < 100 then
    raise Exception.Create('Insufficient balance!');
  FBalance := FBalance - 100;
end;

function TVendingMachine.GetBalance: Integer;
begin
  Result := FBalance;
end;

var
  Machine: IVendingMachine;
  Balance: Integer;
begin
  Machine := TVendingMachine.Create;
  try
    Machine.InsertCoin(50);
    Machine.InsertCoin(50);
    try
      Machine.DispenseItem(1);
      Balance := Machine.GetBalance;
      Writeln('Balance: ', Balance);
    except
      on E: Exception do
        Writeln('Error: ', E.Message);
    end;
  finally
    Machine := nil;
  end;
end.

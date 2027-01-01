unit VendingMachineUnit;

interface

uses
  System.SysUtils;

type
  TTransitionHandler = reference to procedure(State: string);
  TVendingMachine = class
  private
    FState: string;
    FOnTransition: TTransitionHandler;
  public
    constructor Create;
    procedure InsertCoin;
    procedure SelectProduct;
    procedure Dispense;
    property State: string read FState;
  end;

implementation

{ TVendingMachine }

constructor TVendingMachine.Create;
begin
  FState := 'Idle';
  FOnTransition := procedure(S: string)
    begin
      FState := S;
    end;
end;

procedure TVendingMachine.InsertCoin;
begin
  if FState = 'Idle' then
    FOnTransition('Inserted');
end;

procedure TVendingMachine.SelectProduct;
begin
  if FState = 'Inserted' then
    FOnTransition('Dispensing');
end;

procedure TVendingMachine.Dispense;
begin
  if FState = 'Dispensing' then
    FOnTransition('Idle');
end;

end.

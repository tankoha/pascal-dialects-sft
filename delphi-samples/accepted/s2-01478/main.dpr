program VendingMachine;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes;

type
  TVendingState = class
  public
    procedure InsertCoin; virtual;
    procedure PressButton; virtual;
    function GetStateName: string; virtual;
  end;

  TIdleState = class(TVendingState)
  public
    procedure InsertCoin; override;
    procedure PressButton; override;
    function GetStateName: string; override;
  end;

  THasCoinState = class(TVendingState)
  public
    procedure InsertCoin; override;
    procedure PressButton; override;
    function GetStateName: string; override;
  end;

  TVendingMachine = class
  private
    FState: TVendingState;
    procedure ChangeState(NewState: TVendingState);
  public
    constructor Create;
    destructor Destroy; override;
    procedure InsertCoin;
    procedure PressButton;
    procedure PrintState;
  end;

{ TVendingState }

procedure TVendingState.InsertCoin;
begin
  Writeln('Please wait, already inserted a coin.');
end;

procedure TVendingState.PressButton;
begin
  Writeln('Please insert a coin first.');
end;

function TVendingState.GetStateName: string;
begin
  Result := 'Unknown';
end;

{ TIdleState }

procedure TIdleState.InsertCoin;
begin
  Writeln('Coin inserted.');
end;

procedure TIdleState.PressButton;
begin
  Writeln('Please insert a coin first.');
end;

function TIdleState.GetStateName: string;
begin
  Result := 'Idle';
end;

{ THasCoinState }

procedure THasCoinState.InsertCoin;
begin
  Writeln('Please wait, already inserted a coin.');
end;

procedure THasCoinState.PressButton;
begin
  Writeln('Dispensing item...');
end;

function THasCoinState.GetStateName: string;
begin
  Result := 'HasCoin';
end;

{ TVendingMachine }

procedure TVendingMachine.ChangeState(NewState: TVendingState);
begin
  FState.Free;
  FState := NewState;
end;

constructor TVendingMachine.Create;
begin
  FState := TIdleState.Create;
end;

destructor TVendingMachine.Destroy;
begin
  FState.Free;
  inherited;
end;

procedure TVendingMachine.InsertCoin;
begin
  FState.InsertCoin;
  if FState is TIdleState then
    ChangeState(THasCoinState.Create);
end;

procedure TVendingMachine.PressButton;
begin
  FState.PressButton;
  if FState is THasCoinState then
    ChangeState(TIdleState.Create);
end;

procedure TVendingMachine.PrintState;
begin
  Writeln('Current state: ', FState.GetStateName);
end;

var
  Machine: TVendingMachine;
begin
  Machine := TVendingMachine.Create;
  try
    Machine.PrintState;
    Machine.InsertCoin;
    Machine.PrintState;
    Machine.InsertCoin;
    Machine.PressButton;
    Machine.PrintState;
  finally
    Machine.Free;
  end;
end.

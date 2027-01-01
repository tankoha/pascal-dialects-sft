program CalculatorSimulator;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TOperation = (opAdd, opSubtract);
  TCalculatorState = class
  private
    FValue: Integer;
    FOperations: TList<TOperation>;
  public
    constructor Create;
    procedure AddOperation(Op: TOperation);
    function GetResult: Integer;
    destructor Destroy; override;
  end;

{ TCalculatorState }

constructor TCalculatorState.Create;
begin
  FValue := 0;
  FOperations := TList<TOperation>.Create;
end;

procedure TCalculatorState.AddOperation(Op: TOperation);
begin
  FOperations.Add(Op);
  case Op of
    opAdd: FValue := FValue + 1;
    opSubtract: FValue := FValue - 1;
  end;
end;

function TCalculatorState.GetResult: Integer;
begin
  Result := FValue;
end;

destructor TCalculatorState.Destroy;
begin
  FOperations.Free;
  inherited;
end;

var
  Calc: TCalculatorState;
begin
  Calc := TCalculatorState.Create;
  try
    Calc.AddOperation(opAdd);
    Calc.AddOperation(opAdd);
    Calc.AddOperation(opSubtract);
    Calc.AddOperation(opAdd);
    Writeln(Calc.GetResult);
  finally
    Calc.Free;
  end;
end.

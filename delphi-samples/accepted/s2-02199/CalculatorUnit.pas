unit CalculatorUnit;

interface

type
  TOperation = reference to function(A, B: Integer): Integer;

  ICalculator = interface
    function Compute(A, B: Integer): Integer;
  end;

  SimpleCalculator = class(TInterfacedObject, ICalculator)
  private
    FOperation: TOperation;
  public
    constructor Create(Operation: TOperation);
    function Compute(A, B: Integer): Integer;
  end;

implementation

{ SimpleCalculator }

constructor SimpleCalculator.Create(Operation: TOperation);
begin
  FOperation := Operation;
end;

function SimpleCalculator.Compute(A, B: Integer): Integer;
begin
  Result := FOperation(A, B);
end;

end.

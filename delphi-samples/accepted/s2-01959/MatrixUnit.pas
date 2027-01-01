unit MatrixUnit;

interface

type
  IMatrix = interface
    function Multiply(const A, B: TArray<TArray<Double>>): TArray<TArray<Double>>;
    procedure Print(const M: TArray<TArray<Double>>);
  end;

implementation

end.

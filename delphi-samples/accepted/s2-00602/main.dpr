program FloatingAverage;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Math, System.Generics.Collections;

type
  DataSet = class
  public
    function ComputeAverage: Double; virtual;
  end;

  FloatingDataSet = class(DataSet)
  private
    FNumbers: TList<Double>;
  public
    constructor Create;
    destructor Destroy; override;
    procedure AddNumber(Value: Double);
    function ComputeAverage: Double; override;
  end;

{ DataSet }

function DataSet.ComputeAverage: Double;
begin
  Result := 0;
end;

{ FloatingDataSet }

constructor FloatingDataSet.Create;
begin
  inherited Create;
  FNumbers := TList<Double>.Create;
end;

destructor FloatingDataSet.Destroy;
begin
  FNumbers.Free;
  inherited Destroy;
end;

procedure FloatingDataSet.AddNumber(Value: Double);
begin
  FNumbers.Add(Value);
end;

function FloatingDataSet.ComputeAverage: Double;
var
  Sum: Double;
  i: Integer;
begin
  Sum := 0;
  for i := 0 to FNumbers.Count - 1 do
    Sum := Sum + FNumbers[i];
  Result := Sum / FNumbers.Count;
end;

var
  Data: FloatingDataSet;
begin
  Data := FloatingDataSet.Create;
  try
    Data.AddNumber(1.5);
    Data.AddNumber(2.5);
    Data.AddNumber(3.5);
    Writeln(Format('%.2f', [Data.ComputeAverage]));
  finally
    Data.Free;
  end;
end.

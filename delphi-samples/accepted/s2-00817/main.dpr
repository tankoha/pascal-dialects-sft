program VectorSum;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TVector = class
    Values: TArray<Integer>;
    constructor Create(Values: TArray<Integer>);
    function Sum: Integer;
  end;

constructor TVector.Create(Values: TArray<Integer>);
begin
  Self.Values := Values;
end;

function TVector.Sum: Integer;
var
  Total: Integer;
begin
  Total := 0;
  for var V in Values do
    Total += V;
  WriteLn('Sum: ', Total);
end;

var
  Vectors: TList<TVector>;
  V: TVector;
begin
  Vectors := TList<TVector>.Create;
  try
    Vectors.Add(TVector.Create([1, 2, 3]));
    Vectors.Add(TVector.Create([4, 5, 6]));
    Vectors.Add(TVector.Create([7, 8, 9]));

    for var I := 0 to Vectors.Count - 1 do
    begin
      V := Vectors[I];
      try
        V.Sum;
      finally
        V.Free;
      end;
    end;
  finally
    Vectors.Free;
  end;
end.

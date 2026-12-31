program SortVectorsByMagnitude;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TVector3D = record
    X, Y, Z: Integer;
    function Magnitude: Double;
  end;

function TVector3D.Magnitude: Double;
begin
  Result := Sqrt(X * X + Y * Y + Z * Z);
end;

var
  Vectors: TList<TVector3D>;
begin
  Vectors := TList<TVector3D>.Create;
  try
    with Vectors do
    begin
      Add(TVector3D.Create(X: 1; Y: 2; Z: 3));
      Add(TVector3D.Create(X: 0; Y: 0; Z: 1));
      Add(TVector3D.Create(X: 2; Y: 2; Z: 2));
      Add(TVector3D.Create(X: 3; Y: 3; Z: 3));

      Sort(TComparer<TVector3D>.Construct(
        function(const A, B: TVector3D): Integer
        begin
          if A.Magnitude < B.Magnitude then Result := -1
          else if A.Magnitude > B.Magnitude then Result := 1
          else Result := 0;
        end));

      for var V in Vectors do
        Writeln('Vector3D(', V.X, ', ', V.Y, ', ', V.Z, ')');
    end;
  finally
    Vectors.Free;
  end;
end.

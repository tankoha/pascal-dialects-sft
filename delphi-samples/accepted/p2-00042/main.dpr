program SortVectorsByMagnitude;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections, System.Generics.Defaults;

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
  V: TVector3D;
begin
  Vectors := TList<TVector3D>.Create;
  try
    with Vectors do
    begin
      V.X := 1; V.Y := 2; V.Z := 3; Add(V);
      V.X := 0; V.Y := 0; V.Z := 1; Add(V);
      V.X := 2; V.Y := 2; V.Z := 2; Add(V);
      V.X := 3; V.Y := 3; V.Z := 3; Add(V);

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

unit VectorMath;

interface

uses
  System.SysUtils;

type
  TVector = record
    X, Y: Integer;
  end;

  TVectorOps = class
  public
    class function Add(A, B: TVector): TVector;
    class function DotProduct(A, B: TVector): Integer;
  end;

implementation

{ TVectorOps }

class function TVectorOps.Add(A, B: TVector): TVector;
begin
  Result.X := A.X + B.X;
  Result.Y := A.Y + B.Y;
end;

class function TVectorOps.DotProduct(A, B: TVector): Integer;
begin
  Result := A.X * B.X + A.Y * B.Y;
end;

end.

unit Geometry;

interface

uses
  System.SysUtils, System.Math;

type
  TUtils = class
  public
    class function Distance<T>(A, B: array of T): string;
  end;

implementation

class function TUtils.Distance<T>(A, B: array of T): string;
begin
  Result := Format('%.2f', [Sqrt(Sqr(Float(A[1]) - Float(B[1])) + Sqr(Float(A[0]) - Float(B[0])))]); // x² + y²
end;

end.

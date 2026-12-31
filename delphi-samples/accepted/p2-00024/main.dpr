program MatrixDeterminant;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  MatrixHelper = class
  public
    class function CalculateDeterminant(a, b, c, d: Integer): Integer;
  end;

{ MatrixHelper }

class function MatrixHelper.CalculateDeterminant(a, b, c, d: Integer): Integer;
begin
  Result := a * d - b * c;
end;

var
  a, b, c, d: Integer;
begin
  a := 1;
  b := 2;
  c := 3;
  d := 4;
  Writeln(MatrixHelper.CalculateDeterminant(a, b, c, d));
end.

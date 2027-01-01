program MaxOfArray;
{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TArrayHelper = class
  public
    class function MaxOf(A: array of Integer): Integer;
  end;

class function TArrayHelper.MaxOf(A: array of Integer): Integer;
var
  MaxVal: Integer;
begin
  MaxVal := Low(A);
  for var I := Low(A) to High(A) do
    if A[I] > MaxVal then
      MaxVal := A[I];
  Result := MaxVal;
end;

var
  A: array[0..4] of Integer = (10, 20, 30, 40, 50);
begin
  try
    Writeln(TArrayHelper.MaxOf(A));
  except
    on E: Exception do
      Writeln(E.ClassName, ': ', E.Message);
  end;
end.

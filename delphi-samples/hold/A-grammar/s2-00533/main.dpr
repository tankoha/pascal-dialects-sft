program GCDDemo;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TGCDHelper = record
  public
    class function GCD<T>(A, B: T): T; static;
  end;

{ TGCDHelper }

class function TGCDHelper.GCD<T>(A, B: T): T; static;
var
  X, Y: Integer;
begin
  if A < T(0) or B < T(0) then
    raise Exception.Create('Negative numbers are not allowed');
  X := Integer(A);
  Y := Integer(B);
  while Y <> 0 do
  begin
    X := Y;
    Y := X mod Y;
  end;
  Result := T(X);
end;

var
  Pairs: array[0..3] of array of Integer;
  I, J: Integer;
begin
  Pairs[0] := [48, 18];
  Pairs[1] := [0, 5];
  Pairs[2] := [-3, 9];
  Pairs[3] := [17, 17];

  for I := 0 to High(Pairs) do
  begin
    try
      J := TGCDHelper.GCD<Integer>(Pairs[I][0], Pairs[I][1]);
      Writeln('GCD(', Pairs[I][0], ', ', Pairs[I][1], ') = ', J);
    except
      on E: Exception do
        Writeln('Error for (', Pairs[I][0], ', ', Pairs[I][1], '): ', E.Message);
    end;
  end;
end.

program FloatingPointDemo;
{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TMathHelper = class
  public
    function Sum(A, B: Double): Double;
    class function Average<T>(A, B: T): T;
  end;

function TMathHelper.Sum(A, B: Double): Double;
begin
  Result := A + B;
end;

class function TMathHelper.Average<T>(A, B: T): T;
begin
  Result := (Double(A) + Double(B)) / 2;
end;

var
  A, B: Double;
  Helper: TMathHelper;
begin
  A := 3.5;
  B := 2.7;
  Helper := TMathHelper.Create;
  try
    Writeln('Sum: ', Helper.Sum(A, B):0:2);
    Writeln('Average: ', Helper.Average<Double>(A, B):0:2);
  finally
    Helper.Free;
  end;
end.

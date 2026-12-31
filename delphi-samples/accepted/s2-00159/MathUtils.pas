unit MathUtils;

interface

uses
  System.SysUtils;

type
  IMathOperation = interface
    function Apply(X: Integer): Integer;
  end;

function Calculate(N: Integer; Op: IMathOperation): Integer;

implementation

function Calculate(N: Integer; Op: IMathOperation): Integer;
var
  Sum: Integer;
  I: Integer;
begin
  Sum := 0;
  for I := 1 to N do
    Sum := Sum + Op.Apply(I);
  Result := Sum;
end;

end.

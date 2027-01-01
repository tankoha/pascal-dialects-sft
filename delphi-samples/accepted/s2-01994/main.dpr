program SumProgram;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TNumber = class
  public
    Value: Integer;
    constructor Create(Val: Integer);
  end;

  NegativeNumberException = class(Exception)
  end;

constructor TNumber.Create(Val: Integer);
begin
  Value := Val;
end;

function Sum(A, B: TNumber): Integer;
begin
  if (A.Value < 0) or (B.Value < 0) then
    raise NegativeNumberException.Create('Negative number not allowed');
  Result := A.Value + B.Value;
end;

var
  A, B: TNumber;
begin
  A := TNumber.Create(5);
  B := TNumber.Create(3);
  try
    Writeln(Sum(A, B));
  except
    on E: NegativeNumberException do
      Writeln('Negative number not allowed');
  end;
  A.Free;
  B.Free;
end.

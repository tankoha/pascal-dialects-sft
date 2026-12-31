program GCDCalculator;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  InvalidInputException = class(Exception)
  private
    FInput: Integer;
  public
    constructor Create(Input: Integer);
  end;

{ InvalidInputException }

constructor InvalidInputException.Create(Input: Integer);
begin
  inherited Create('Input ' + IntToStr(Input) + ' is not a positive integer');
  FInput := Input;
end;

function CalculateGCD(A, B: Integer): Integer;
begin
  while B <> 0 do
  begin
    var Temp := B;
    B := A mod B;
    A := Temp;
  end;
  Result := A;
end;

var
  A, B: Integer;
begin
  A := 48;
  B := 18;

  if (A <= 0) or (B <= 0) then
  begin
    raise InvalidInputException.Create(A);
  end;

  Writeln('GCD of ', A, ' and ', B, ' is ', CalculateGCD(A, B));
end.

program GCDCalculator;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  InvalidInputException = class(IException)
  private
    FInput: Integer;
    FMessage: string;
  public
    constructor Create(Input: Integer);
    procedure Raise;
  end;

{ InvalidInputException }

constructor InvalidInputException.Create(Input: Integer);
begin
  FInput := Input;
  FMessage := 'Input ' + IntToStr(Input) + ' is not a positive integer';
end;

procedure InvalidInputException.Raise;
begin
  raise Exception.Create(FMessage);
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
    var E := InvalidInputException.Create(A);
    E.Raise;
  end;

  Writeln('GCD of ', A, ' and ', B, ' is ', CalculateGCD(A, B));
end.

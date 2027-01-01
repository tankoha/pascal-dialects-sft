program ExceptionHandling;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TDivideByZeroError = class(Exception)
  public
    constructor Create(const Msg: string);
  end;

  TMath = class
  public
    class function Divide<T>(A, B: Integer): Integer;
  end;

constructor TDivideByZeroError.Create(const Msg: string);
begin
  inherited Create(Msg);
end;

class function TMath.Divide<T>(A, B: Integer): Integer;
begin
  if B = 0 then
    raise TDivideByZeroError.Create('Division by zero')
  else
    Result := A div B;
end;

procedure Main;
var
  Result: Integer;
begin
  try
    Result := TMath.Divide<Integer>(10, 2);
    Writeln('Result: ', Result);
  except
    on E: Exception do
      Writeln('Error: ', E.Message);
  end;

  try
    Result := TMath.Divide<Integer>(10, 0);
    Writeln('Result: ', Result);
  except
    on E: Exception do
      Writeln('Error: ', E.Message);
  end;
end;

begin
  Main;
end.

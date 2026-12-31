program MatrixDeterminant;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  MatrixHelper = class
  class method CalculateDeterminant(a, b, c, d: Integer): Integer;
  end;

{ MatrixHelper }

class method MatrixHelper.CalculateDeterminant(a, b, c, d: Integer): Integer;
begin
  Result := a * d - b * c;
end;

var
  a, b, c, d: Integer;
begin
  if ParamCount < 4 then
  begin
    Writeln('Usage: MatrixDeterminant a b c d');
    Exit;
  end;
  try
    a := StrToInt(ParamStr(1));
    b := StrToInt(ParamStr(2));
    c := StrToInt(ParamStr(3));
    d := StrToInt(ParamStr(4));
  except
    on E: Exception do
    begin
      Writeln('Error: ', E.Message);
      Exit;
    end;
  end;
  Writeln(MatrixHelper.CalculateDeterminant(a, b, c, d));
end.

program DivisionByZeroDemo;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

var
  Numbers: TList<Integer>;
  I: Integer;
begin
  Numbers := TList<Integer>.Create;
  try
    Numbers.Add(2);
    Numbers.Add(0);
    Numbers.Add(5);
    Numbers.Add(0);
    Numbers.Add(10);

    for I in Numbers do
    begin
      try
        WriteLn('10 / ', I, ' = ', 10 div I);
      except
        on E: Exception do
          WriteLn('10 / ', I, ' = ', E.Message);
      end;
    end;
  finally
    Numbers.Free;
  end;
end.

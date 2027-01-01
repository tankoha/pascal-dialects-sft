program ExceptionDemo;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TProc<T> = reference to procedure(const value: T);
  Processor = class
  public
    class procedure Process<T>(values: TList<T>; const Check: TProc<T>);
  end;

class procedure Processor.Process<T>(values: TList<T>; const Check: TProc<T>);
var
  i: Integer;
begin
  for i := 0 to values.Count - 1 do
  begin
    Check(values[i]);
  end;
end;

var
  proc: Processor;
  numbers: TList<Integer>;
  isNegative: TProc<Integer>;
begin
  proc := Processor.Create;
  try
    numbers := TList<Integer>.Create;
    try
      numbers.Add(1);
      numbers.Add(2);
      numbers.Add(-3); // This will cause an exception

      isNegative := procedure(const value: Integer)
        begin
          if value < 0 then
            raise Exception.Create('Negative value found: ' + IntToStr(value));
        end;

      try
        proc.Process<Integer>(numbers, isNegative);
      except
        on E: Exception do
          Writeln('Error: ', E.Message);
      end;
    finally
      numbers.Free;
    end;
  finally
    proc.Free;
  end;
end.

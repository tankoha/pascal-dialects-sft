program TestFunctional;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, Functional;

var
  Processor: IProcessor;
  Values: array of Integer;
  Sum: Integer;
begin
  Processor := TProcessor.Create;
  try
    Values := [1, 2, 3, 4, 5];
    Sum := Processor.Process(Values, procedure(Value: Integer)
    begin
      Value := Value * Value;
    end, function(A, B: Integer): Integer
    begin
      Result := A + B;
    end);
    Writeln('Sum of squares: ', Sum);
  finally
    Processor.Free;
  end;
end.

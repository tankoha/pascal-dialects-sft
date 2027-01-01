program TestGenericProcessor;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, GenericProcessor, System.Generics.Collections;

var
  Processor: IProcessor<Integer>;
  Numbers: TList<Integer>;
  Count: Integer;
begin
  Processor := TProcessor<Integer>.Create;
  Numbers := TList<Integer>.Create([1, 2, 3, 4, 5, 6]);
  try
    Count := Processor.Process(Numbers, function(const N: Integer): Boolean
      begin
        Result := (N mod 2 = 0);
      end);
    Writeln('Even numbers count: ', Count);
  finally
    Numbers.Free;
  end;
end.

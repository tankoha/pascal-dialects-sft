program GenericInterfaceDemo;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes;

type
  IProcessor<T> = interface
    function Process(const Value: T): T;
  end;

  EEmptyString = class(Exception)
  end;

  StringProcessor = class(TInterfacedObject, IProcessor<String>)
  public
    function Process(const Value: String): String;
  end;

function StringProcessor.Process(const Value: String): String;
begin
  if Value = '' then
    raise EEmptyString.Create('Empty string');
  Result := '';
  for var i := High(Value) downto Low(Value) do
    Result := Result + Value[i];
end;

var
  Processor: IProcessor<String>;
begin
  Processor := StringProcessor.Create;
  try
    Writeln(Processor.Process('hello')); // Valid input
    try
      Writeln(Processor.Process(''));   // Invalid input
    except
      on E: EEmptyString do
        Writeln('Error: Empty string');
    end;
  finally
    Processor := nil;
  end;
end.

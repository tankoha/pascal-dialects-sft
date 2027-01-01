program StringProcessorDemo;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes;

type
  IStringProcessor = interface
    function Process(const S: string): string;
  end;

  EEmptyString = class(Exception);

  StringProcessor = class(TInterfacedObject, IStringProcessor)
  public
    function Process(const S: string): string;
  end;

function StringProcessor.Process(const S: string): string;
begin
  if S = '' then
    raise EEmptyString.Create('Empty string not allowed');
  Result := 'Processed: ' + S;
end;

var
  Processor: IStringProcessor;
  Result: string;
begin
  Processor := StringProcessor.Create;
  try
    try
      Result := Processor.Process('Hello');
      Writeln(Result);
    except
      on E: Exception do
        Writeln('Exception: ', E.Message);
    end;

    try
      Result := Processor.Process('');
      Writeln(Result);
    except
      on E: Exception do
        Writeln('Exception: ', E.Message);
    end;
  finally
    Processor := nil;
  end;
end.

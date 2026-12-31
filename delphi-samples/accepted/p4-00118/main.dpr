program StringProcessor;
{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  IStringProcessor = interface
    function Process(const S: string): string;
  end;

  TStringProcessor = class(TInterfacedObject, IStringProcessor)
  public
    function Process(const S: string): string;
  end;

function TStringProcessor.Process(const S: string): string;
begin
  if S = '' then
    raise Exception.Create('Input string is empty');
  Result := 'Processed: ' + S;
end;

var
  Processor: IStringProcessor;
begin
  Processor := TStringProcessor.Create;
  try
    try
      Writeln(Processor.Process('Hello'));
      Writeln(Processor.Process(''));
    except
      on E: Exception do
        Writeln('Error: ', E.Message);
    end;
  finally
    Processor := nil;
  end;
end.

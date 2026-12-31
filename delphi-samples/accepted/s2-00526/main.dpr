program StringProcessors;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  ITextProcessor = interface
    function Process(const Text: string): string;
  end;

  UpperCaseProcessor = class(TInterfacedObject, ITextProcessor)
  public
    function Process(const Text: string): string;
  end;

  LowerCaseProcessor = class(TInterfacedObject, ITextProcessor)
  public
    function Process(const Text: string): string;
  end;

{ UpperCaseProcessor }

function UpperCaseProcessor.Process(const Text: string): string;
begin
  Result := Text.ToUpper;
end;

{ LowerCaseProcessor }

function LowerCaseProcessor.Process(const Text: string): string;
begin
  Result := Text.ToLower;
end;

var
  Input: string;
  Processor: ITextProcessor;
begin
  Input := 'Hello World';
  try
    Processor := UpperCaseProcessor.Create;
    try
      Writeln(Processor.Process(Input));
    finally
      Processor := nil;
    end;
    Processor := LowerCaseProcessor.Create;
    try
      Writeln(Processor.Process(Input));
    finally
      Processor := nil;
    end;
  except
    on E: Exception do
      Writeln('Error: ', E.Message);
  end;
end.

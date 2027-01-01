program StringProcessorDemo;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  StringProcessor = class
  public
    function Process(const Input: string): string; virtual;
  end;

  UpperCaseProcessor = class(StringProcessor)
  public
    function Process(const Input: string): string; override;
  end;

{ StringProcessor }

function StringProcessor.Process(const Input: string): string;
begin
  Result := Input;
end;

{ UpperCaseProcessor }

function UpperCaseProcessor.Process(const Input: string): string;
begin
  Result := UpperCase(Input);
end;

var
  Processor: UpperCaseProcessor;
begin
  Processor := UpperCaseProcessor.Create;
  try
    Writeln(Processor.Process('hello world'));
  finally
    Processor.Free;
  end;
end.

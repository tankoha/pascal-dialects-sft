program FunctionalInterface;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  IProcessor = interface
    ['{667A19B5-770A-4D4E-857C-2B3F722F6B65}']
    function Process(const A, B: string): string;
  end;

  TStringConcatenator = reference to function(const A, B: string): string;

  StringProcessor = class(TInterfacedObject, IProcessor)
  private
    FConcatenator: TStringConcatenator;
  public
    constructor Create(const AConcatenator: TStringConcatenator);
    function Process(const A, B: string): string;
  end;

{ StringProcessor }

constructor StringProcessor.Create(const AConcatenator: TStringConcatenator);
begin
  inherited Create;
  FConcatenator := AConcatenator;
end;

function StringProcessor.Process(const A, B: string): string;
begin
  Result := FConcatenator(A, B);
end;

var
  Processor: IProcessor;
  Result: string;
begin
  Processor := StringProcessor.Create(
    function(const A, B: string): string
    begin
      Result := A + ' ' + B;
    end);
  try
    Result := Processor.Process('Hello', 'World');
    Writeln(Result);
  finally
    Processor := nil;
  end;
end.

program StringProcessors;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TextProcessor = class
  public
    function Process(const Text: string): string; virtual;
  end;

  UpperCaseProcessor = class(TextProcessor)
  public
    function Process(const Text: string): string; override;
  end;

  LowerCaseProcessor = class(TextProcessor)
  public
    function Process(const Text: string): string; override;
  end;

{ TextProcessor }

function TextProcessor.Process(const Text: string): string;
begin
  Result := Text;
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
  Upper: UpperCaseProcessor;
  Lower: LowerCaseProcessor;
begin
  Upper := UpperCaseProcessor.Create;
  Lower := LowerCaseProcessor.Create;
  try
    Writeln(Upper.Process('Hello World!'));
    Writeln(Lower.Process('Hello World!'));
  finally
    Upper.Free;
    Lower.Free;
  end;
end.

program TextProcessors;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TextProcessor = class
  public
    function Process(const Input: string): string; virtual;
  end;

  UpperCaseProcessor = class(TextProcessor)
  public
    function Process(const Input: string): string; override;
  end;

  LowerCaseProcessor = class(TextProcessor)
  public
    function Process(const Input: string): string; override;
  end;

{ TextProcessor }

function TextProcessor.Process(const Input: string): string;
begin
  Result := Input;
end;

{ UpperCaseProcessor }

function UpperCaseProcessor.Process(const Input: string): string;
begin
  Result := Input.ToUpper;
end;

{ LowerCaseProcessor }

function LowerCaseProcessor.Process(const Input: string): string;
begin
  Result := Input.ToLower;
end;

var
  Upper: UpperCaseProcessor;
  Lower: LowerCaseProcessor;
  Sample: string;
begin
  Sample := 'Hello World';
  Upper := UpperCaseProcessor.Create;
  try
    Writeln('Uppercase: ', Upper.Process(Sample));
  finally
    Upper.Free;
  end;

  Lower := LowerCaseProcessor.Create;
  try
    Writeln('Lowercase: ', Lower.Process(Sample));
  finally
    Lower.Free;
  end;
end.

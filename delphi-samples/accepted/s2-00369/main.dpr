program TextProcessing;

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
  UpperProcessor: UpperCaseProcessor;
  LowerProcessor: LowerCaseProcessor;
begin
  UpperProcessor := UpperCaseProcessor.Create;
  try
    Writeln(UpperProcessor.Process('Hello World'));
  finally
    UpperProcessor.Free;
  end;

  LowerProcessor := LowerCaseProcessor.Create;
  try
    Writeln(LowerProcessor.Process('Hello World'));
  finally
    LowerProcessor.Free;
  end;
end.

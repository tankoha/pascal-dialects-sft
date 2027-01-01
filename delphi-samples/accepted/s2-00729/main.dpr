program StringProcessing;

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
  OriginalText: string;
  UpperProcessor: UpperCaseProcessor;
  LowerProcessor: LowerCaseProcessor;
begin
  OriginalText := 'Hello, World!';
  UpperProcessor := UpperCaseProcessor.Create;
  try
    Writeln('Original: ', OriginalText);
    Writeln('Uppercase: ', UpperProcessor.Process(OriginalText));
  finally
    UpperProcessor.Free;
  end;

  LowerProcessor := LowerCaseProcessor.Create;
  try
    Writeln('Lowercase: ', LowerProcessor.Process(OriginalText));
  finally
    LowerProcessor.Free;
  end;
end.

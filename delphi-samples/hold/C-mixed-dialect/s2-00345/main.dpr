program TextProcessing;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.StrUtils;

type
  TextProcessor = class
  public
    function Process(const Input: string): string; virtual;
  end;

  UpperCaseProcessor = class(TextProcessor)
  public
    function Process(const Input: string): string; override;
  end;

  TitleCaseProcessor = class(UpperCaseProcessor)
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

{ TitleCaseProcessor }

function TitleCaseProcessor.Process(const Input: string): string;
var
  Words: TStringArray;
  I: Integer;
begin
  Words := Input.Split([' ']);
  for I := 0 to Words.Count - 1 do
  begin
    if Words[I] <> '' then
      Words[I] := FirstCharToUpper(Words[I]) + RestCharsToLower(Words[I]);
  end;
  Result := String.Join(' ', Words);
end;

var
  upper: UpperCaseProcessor;
  title: TitleCaseProcessor;
  testStr: string;
begin
  testStr := 'hello world';
  upper := UpperCaseProcessor.Create;
  try
    Writeln('Uppercase: ', upper.Process(testStr));
  finally
    upper.Free;
  end;

  title := TitleCaseProcessor.Create;
  try
    Writeln('Title case: ', title.Process(testStr));
  finally
    title.Free;
  end;
end.

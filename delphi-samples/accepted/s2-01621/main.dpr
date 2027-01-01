program TextProcessorDemo;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Collections;

type
  TextProcessor = class
  public
    function Process(const Input: string): string;
  end;

{ TextProcessor }

function TextProcessor.Process(const Input: string): string;
var
  ResultString: string;
  I: Integer;
begin
  ResultString := '';
  for I := 1 to Length(Input) do
  begin
    if Input[I] in ['a'..'z'] then
      ResultString := ResultString + UpperCase(Input[I])
    else if Input[I] in ['A'..'Z'] then
      ResultString := ResultString + Input[I];
  end;
  Result := ResultString;
end;

var
  Processor: TextProcessor;
begin
  Processor := TextProcessor.Create;
  try
    Writeln(Processor.Process('Hello 123 World!'));
  finally
    Processor.Free;
  end;
end.

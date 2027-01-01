program TextProcessorDemo;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TStringCallback = reference to function(const S: string): string;

  TextProcessor = class
  public
    procedure Process(const Input: string; Callback: TStringCallback);
  end;

procedure TextProcessor.Process(const Input: string; Callback: TStringCallback);
begin
  Writeln('Original: ', Input);
  Writeln('Processed: ', Callback(Input));
end;

function ToUpperCase(const S: string): string;
begin
  Result := S.ToUpper;
end;

function ReverseString(const S: string): string;
begin
  Result := '';
  for var I := High(S) downto Low(S) do
    Result += S[I];
end;

function RemoveSpaces(const S: string): string;
var
  ResultStr: string;
begin
  ResultStr := '';
  for var Ch in S do
    if Ch <> ' ' then
      ResultStr += Ch;
  Result := ResultStr;
end;

var
  Processor: TextProcessor;
  TestString: string;
begin
  Processor := TextProcessor.Create;
  try
    TestString := 'Hello World';

    Processor.Process(TestString, ToUpperCase);
    Processor.Process(TestString, ReverseString);
    Processor.Process(TestString, RemoveSpaces);
  finally
    Processor.Free;
  end;
end.

program WordCountDemo;
{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TStringProc = reference to procedure(const S: string);
  TTextProcessor = class
  public
    function Process(const Text: string; Proc: TStringProc): Integer; virtual;
  end;

  TWordCounter = class(TTextProcessor)
  public
    function Process(const Text: string; Proc: TStringProc): Integer; override;
  end;

{ TTextProcessor }

function TTextProcessor.Process(const Text: string; Proc: TStringProc): Integer;
begin
  Result := 0;
  if Assigned(Proc) then
    Proc(Text);
end;

{ TWordCounter }

function TWordCounter.Process(const Text: string; Proc: TStringProc): Integer;
var
  Words: TArray<string>;
  WordCount: Integer;
begin
  WordCount := 0;
  Words := Text.Split([' ']);
  for var Word in Words do
  begin
    if Word <> '' then
    begin
      WordCount := WordCount + 1;
      if Assigned(Proc) then
        Proc(Word);
    end;
  end;
  Result := WordCount;
end;

var
  Counter: TWordCounter;
  WordCount: Integer;
begin
  Counter := TWordCounter.Create;
  try
    WordCount := Counter.Process('Hello world Delphi', procedure(const S: string)
    begin
      // This lambda just increments the count; no action needed here
    end);
    Writeln('Word count: ', WordCount);
  finally
    Counter.Free;
  end;
end.

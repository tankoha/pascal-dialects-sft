program StringProcessorDemo;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes;

type
  StringProcessor = class
  public
    function TrimAndUpper(const S: string): string;
    function Process(const Strings: TArray<string>): TArray<string>; virtual;
  end;

  AdvancedStringProcessor = class(StringProcessor)
  public
    function Process(const Strings: TArray<string>): TArray<string>; override;
  end;

{ StringProcessor }

function StringProcessor.TrimAndUpper(const S: string): string;
begin
  Result := S.Trim.ToUpper;
end;

function StringProcessor.Process(const Strings: TArray<string>): TArray<string>;
var
  ResultStrings: TArray<string>;
  I: Integer;
begin
  SetLength(ResultStrings, Length(Strings));
  for I := 0 to High(Strings) do
    ResultStrings[I] := TrimAndUpper(Strings[I]);
  Result := ResultStrings;
end;

{ AdvancedStringProcessor }

function AdvancedStringProcessor.Process(const Strings: TArray<string>): TArray<string>;
var
  BaseResult: TArray<string>;
  I, J: Integer;
begin
  BaseResult := inherited Process(Strings);
  J := 0;
  for I := 0 to High(BaseResult) do
  begin
    if BaseResult[I] <> '' then
    begin
      if J < I then
        BaseResult[J] := BaseResult[I];
      Inc(J);
    end;
  end;
  SetLength(BaseResult, J);
  Result := BaseResult;
end;

var
  Processor: AdvancedStringProcessor;
  InputStrings: TArray<string>;
  OutputStrings: TArray<string>;
  I: Integer;
begin
  SetLength(InputStrings, 5);
  InputStrings[0] := '  Hello  ';
  InputStrings[1] := '  world  ';
  InputStrings[2] := '  ';
  InputStrings[3] := '  Delphi  ';
  InputStrings[4] := '  ';

  Processor := AdvancedStringProcessor.Create;
  try
    OutputStrings := Processor.Process(InputStrings);
    for I := 0 to High(OutputStrings) do
      Writeln(OutputStrings[I]);
  finally
    Processor.Free;
  end;
end.

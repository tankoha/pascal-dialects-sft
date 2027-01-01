program CommaSeparatedIntegers;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes;

type
  EInvalidToken = class(Exception);

  TParser = class
  public
    class function ParseIntegers<T>(const Text: string): TArray<T>; static;
  end;

class function TParser.ParseIntegers<T>(const Text: string): TArray<T>;
var
  Tokens: TArray<string>;
  Values: TArray<T>;
  I, Value: Integer;
begin
  Tokens := Text.Split([',']);
  SetLength(Values, Length(Tokens));
  for I := 0 to High(Tokens) do
  begin
    if not TryStrToInt(Tokens[I], Value) then
      raise EInvalidToken.CreateFmt('Invalid token: %s', [Tokens[I]]);
    Values[I] := Value;
  end;
  Result := Values;
end;

var
  Input: string;
  Numbers: TArray<Integer>;
begin
  Input := '1,2,3,4,5,abc,6';
  try
    Numbers := TParser.ParseIntegers<Integer>(Input);
    for var N in Numbers do
      Writeln(N);
  except
    on E: EInvalidToken do
      Writeln('Error: ', E.Message);
  end;
end.

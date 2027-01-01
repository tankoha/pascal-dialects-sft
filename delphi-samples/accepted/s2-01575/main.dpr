program TextAnalysis;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Collections;

type
  IStringCounter = interface
    function CountChars(const Strings: TList<string>): Integer;
  end;

  TStringCounterImpl = class(TInterfacedObject, IStringCounter)
  public
    function CountChars(const Strings: TList<string>): Integer;
  end;

  TStringAnalyzer = class
  public
    class procedure PrintStringInfo(const Strings: TList<string>);
  end;

function TStringCounterImpl.CountChars(const Strings: TList<string>): Integer;
var
  S: string;
  Total: Integer;
begin
  Total := 0;
  for S in Strings do
  begin
    for var i := 1 to S.Length do
      if S[i] <> ' ' then
        Inc(Total);
  end;
  Result := Total;
end;

class procedure TStringAnalyzer.PrintStringInfo(const Strings: TList<string>);
var
  S: string;
  Counter: IStringCounter;
begin
  for S in Strings do
    WriteLn('String: ', S, ' (', S.Length, ' characters)');

  Counter := TStringCounterImpl.Create;
  WriteLn('Total characters: ', Counter.CountChars(Strings));
end;

var
  Strings: TList<string>;
begin
  Strings := TList<string>.Create;
  try
    Strings.Add('Hello');
    Strings.Add('World');
    Strings.Add('Delphi');

    TStringAnalyzer.PrintStringInfo(Strings);
  finally
    Strings.Free;
  end;
end.

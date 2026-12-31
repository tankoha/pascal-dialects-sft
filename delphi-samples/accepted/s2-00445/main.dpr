program VowelCounter;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Collections;

type
  VowelCounter = class
  public
    function CountVowels(const Input: string): Integer;
  end;

{ VowelCounter }

function VowelCounter.CountVowels(const Input: string): Integer;
var
  i: Integer;
begin
  Result := 0;
  for i := 1 to Input.Length do
  begin
    case Input[i] of
      'a', 'e', 'i', 'o', 'u', 'A', 'E', 'I', 'O', 'U':
        Inc(Result);
    end;
  end;
end;

var
  Counter: VowelCounter;
begin
  Counter := VowelCounter.Create;
  try
    Writeln(Counter.CountVowels('Hello World'));
  finally
    Counter.Free;
  end;
end.

program StringCounterDemo;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Collections;

type
  TCounterResult = record
    Vowels, Consonants: Integer;
  end;

  StringCounter = class
  public
    function Count(const Input: string): TCounterResult;
  end;

{ StringCounter }

function StringCounter.Count(const Input: string): TCounterResult;
var
  VowelCount, ConsonantCount: Integer;
  I: Integer;
begin
  VowelCount := 0;
  ConsonantCount := 0;
  for I := 1 to Input.Length do
  begin
    if Input[I] in ['a', 'e', 'i', 'o', 'u', 'A', 'E', 'I', 'O', 'U'] then
      Inc(VowelCount)
    else if Input[I] in ['a'..'z', 'A'..'Z'] then
      Inc(ConsonantCount);
  end;
  Result.Vowels := VowelCount;
  Result.Consonants := ConsonantCount;
end;

var
  Counter: StringCounter;
  Result: TCounterResult;
begin
  Counter := StringCounter.Create;
  try
    Result := Counter.Count('Hello World');
    Writeln('Vowels: ', Result.Vowels, ', Consonants: ', Result.Consonants);
  finally
    Counter.Free;
  end;
end.

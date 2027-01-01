program SortDigits;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections, System.Generics.Defaults;

type
  TDigit = record
    Value: Integer;
  end;

var
  N: Integer;
  Digits: TList<TDigit>;
  D: TDigit;
  I: Integer;
begin
  ReadLn(N);
  Digits := TList<TDigit>.Create;
  try
    for I := 1 to N do
    begin
      Read(D.Value);
      Digits.Add(D);
    end;
    Digits.Sort(TComparer<TDigit>.Construct(
      function(const A, B: TDigit): Integer
      begin
        Result := A.Value - B.Value;
      end));
    for var Digit in Digits do
      WriteLn(Digit.Value);
  finally
    Digits.Free;
  end;
end.

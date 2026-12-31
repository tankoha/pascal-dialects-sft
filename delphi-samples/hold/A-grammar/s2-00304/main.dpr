program ReverseDigits;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TIntFunc<T> = function(const S: string): T;

function ReverseDigits<T>(Value: T; ToString: TIntFunc<string>; FromString: TIntFunc<T>): string;
var
  S: string;
begin
  S := ToString(Value);
  Result := S.Insert(0, S[Length(S)], Length(S)) + S.Delete(Length(S), Length(S) - 1);
end;

function IntToStr(Value: Integer): string;
begin
  Result := IntToStr(Value);
end;

function StrToInt(const S: string): Integer;
begin
  Result := StrToInt(S);
end;

var
  N: Integer;
  Reversed: string;
begin
  Write('Enter a positive integer: ');
  ReadLn(N);
  Reversed := ReverseDigits<Integer>(N, IntToStr, StrToInt);
  WriteLn('Reversed: ', Reversed);
end.

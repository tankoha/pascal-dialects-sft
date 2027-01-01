program CountCharsDemo;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Defaults;

type
  TCharCounter<T> = record
  public
    class function CountChars(const S: string; Ch: T): Integer; static;
  end;

class function TCharCounter<T>.CountChars(const S: string; Ch: T): Integer;
var
  Count: Integer;
  C: T;
begin
  Count := 0;
  for C in S do
  begin
    if TComparer<T>.Default.Compare(C, Ch) = 0 then
      Inc(Count);
  end;
  Result := Count;
end;

var
  S: string;
  Count: Integer;
begin
  S := 'Hello, World!';
  Count := TCharCounter<Char>.CountChars(S, 'e');
  WriteLn('Number of ''e'' in "', S, '": ', Count);
end.

program ReverseStringDemo;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TStringReverser<T> = record
  public
    class function ReverseString(S: string): string; static;
  end;

class function TStringReverser<T>.ReverseString(S: string): string;
var
  reversed: string;
  i: Integer;
begin
  reversed := '';
  for i := Length(S) downto 1 do
    reversed := reversed + S[i];
  Result := reversed;
end;

var
  inputStr: string;
  reversedStr: string;
begin
  inputStr := 'Hello, World!';
  reversedStr := TStringReverser<string>.ReverseString(inputStr);
  Writeln(reversedStr);
end.

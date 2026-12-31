program ReverseStringDemo;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System;

function ReverseString<T>(const S: T): T;
begin
  Result := S;
  TStringHelper(Result).Reverse;
end;

var
  Input: string;
  Output: string;
begin
  Input := 'Hello, world!';
  Output := ReverseString<string>(Input);
  Writeln(Output);
end.

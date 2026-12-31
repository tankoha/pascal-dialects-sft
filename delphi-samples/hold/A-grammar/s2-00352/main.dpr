program ReverseStringDemo;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TStringHelper = class helper for string
    function Reverse: string;
  end;

function TStringHelper.Reverse: string;
var
  chars: array of Char;
begin
  chars := ToCharArray;
  Array.Reverse(chars);
  Result := String.Join('', chars);
end;

var
  original, reversed: string;
begin
  original := 'Hello, World!';
  reversed := original.Reverse;
  Writeln(reversed);
end.

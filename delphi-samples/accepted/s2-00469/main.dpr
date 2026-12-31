program StringReverser;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Collections;

type
  StringReverser = class
  public
    function Reverse(const Input: string): string;
  end;

function StringReverser.Reverse(const Input: string): string;
var
  Reversed: string;
  I: Integer;
begin
  Reversed := '';
  for I := Length(Input) downto 1 do
    Reversed := Reversed + Input[I];
  Result := Reversed;
end;

var
  Reverser: StringReverser;
begin
  Reverser := StringReverser.Create;
  try
    Writeln('Reversed: ', Reverser.Reverse('Hello world'));
  finally
    Reverser.Free;
  end;
end.

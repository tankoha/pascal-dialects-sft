program SubstringCounter;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

function CountOccurrences(const Text, Sub: string): Integer;
begin
  Result := 0;
  if Sub = '' then Exit;
  var Remaining := Text;
  while Pos(Sub, Remaining) > 0 do
  begin
    Inc(Result);
    Delete(Remaining, Pos(Sub, Remaining), Length(Sub));
  end;
end;

var
  Test1, Test2: string;
begin
  Test1 := 'abababab';
  Test2 := 'hello world hello';
  Writeln('Occurrences of "ab" in "abababab": ', CountOccurrences(Test1, 'ab'));
  Writeln('Occurrences of "hello" in "hello world hello": ', CountOccurrences(Test2, 'hello'));
end.

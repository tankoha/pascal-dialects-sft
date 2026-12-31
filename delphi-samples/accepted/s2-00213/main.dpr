program UppercaseStrings;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  ELongString = class(Exception)
  end;

var
  Lines: array of string;
  S: string;
begin
  Lines := ['Hello World', 'This is a test', 'Another line'];
  for S in Lines do
  begin
    if Length(S) > 100 then
      raise ELongString.Create('String exceeds 100 characters');

    Writeln(S.ToUpper);
  end;
end.

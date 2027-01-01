program SplitStringDemo;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TStringArray = array of String;

function SplitString(const S: String; Delimiter: Char): TStringArray;
begin
  Result := S.Split([Delimiter]);
end;

var
  Parts: TStringArray;
  I: Integer;
begin
  Parts := SplitString('Hello,World,Delphi', ',');
  for I := Low(Parts) to High(Parts) do
    Writeln(Parts[I]);
end.

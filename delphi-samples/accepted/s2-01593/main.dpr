program CSVParser;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes;

var
  Line: string;
  Parts: TArray<string>;
  i: Integer;
begin
  Line := '"First","Second","Third"';
  Parts := Line.Split([',']);
  for i := 0 to High(Parts) do
  begin
    if Parts[i].StartsWith('''') and Parts[i].EndsWith('''') then
      WriteLn(Parts[i].Substring(1, Parts[i].Length - 2))
    else
      WriteLn(Parts[i]);
  end;
end.

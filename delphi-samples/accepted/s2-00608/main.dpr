program TextCipher;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes;

var
  Lines: TStringList;
  I: Integer;
  S: string;
begin
  Lines := TStringList.Create;
  try
    while not Eof do
    begin
      ReadLn(S);
      Lines.Add(S);
    end;
    for I := 0 to Lines.Count - 1 do
      Writeln(Lines.Strings[I].ToUpper);
  finally
    Lines.Free;
  end;
end.

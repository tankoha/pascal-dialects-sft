program ReverseStrings;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes;

var
  InputList: TStringList;
begin
  InputList := TStringList.Create;
  try
    InputList.Add('Hello');
    InputList.Add('World');
    InputList.Add('Delphi');

    Writeln('Strings in reverse order:');
    for var I := InputList.Count - 1 downto 0 do
      Writeln(InputList[I]);
  finally
    InputList.Free;
  end;
end.

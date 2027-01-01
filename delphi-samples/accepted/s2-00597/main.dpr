program StringListDemo;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

var
  Words: TList<String>;
  S: string;
begin
  Words := TList<String>.Create;
  try
    Words.Add('Hello');
    Words.Add('World');
    Words.Add('Delphi');

    for S in Words do
      WriteLn(S.ToUpper);

    for S in Words do
      if S.StartsWith('D') then
        WriteLn(S);
  finally
    Words.Free;
  end;
end.

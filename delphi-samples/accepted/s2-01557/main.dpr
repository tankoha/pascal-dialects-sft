program StringListWithSubstring;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

var
  Words: TList<string>;
  S: string;
  Count: Integer;
begin
  Words := TList<string>.Create;
  try
    Words.Add('apple');
    Words.Add('banana');
    Words.Add('cherry');
    Words.Add('date');

    Count := 0;
    for S in Words do
      if Pos('a', S) > 0 then
        Inc(Count);

    WriteLn(Count);
  finally
    Words.Free;
  end;
end.

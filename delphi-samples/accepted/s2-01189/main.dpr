program SplitString;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

var
  Input: string;
  Parts: TList<String>;
  I: Integer;
begin
  Input := 'apple,orange,banana';
  Parts := TList<String>.Create;
  try
    Parts.AddRange(Input.Split([',']));
    for I := 0 to Parts.Count - 1 do
      Writeln(Parts[I]);
  finally
    Parts.Free;
  end;
end.

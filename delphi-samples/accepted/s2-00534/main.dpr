program ListExtension;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

var
  List: TList<Integer>;
  I: Integer;
begin
  List := TList<Integer>.Create;
  try
    List.Add(10);
    List.Add(20);
    List.Add(30);

    for I := List.Count - 1 downto 0 do
      Writeln(List[I]);
  finally
    List.Free;
  end;
end.

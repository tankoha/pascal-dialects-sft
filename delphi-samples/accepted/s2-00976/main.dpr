program StringListDemo;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes;

var
  List: TStringList;
  Items: array[0..2] of string;
begin
  List := TStringList.Create;
  try
    Items[0] := 'Short';
    Items[1] := 'ThisIsALongStringThatExceedsTwentyCharacters';
    Items[2] := 'Another';

    for var I := Low(Items) to High(Items) do
    begin
      if Length(Items[I]) > 20 then
        Writeln('Error: String too long')
      else
      begin
        try
          List.Add(Items[I]);
        except
          on E: EStringListError do
            Writeln('Error: String too long');
        end;
      end;
    end;

    for var I := 0 to List.Count - 1 do
      Writeln('Added: ', List[I]);
  finally
    List.Free;
  end;
end.

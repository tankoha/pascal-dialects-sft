program LongestString;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

function LongestString(strings: TList<string>): string;
var
  longest: string;
  i: Integer;
begin
  if strings.Count = 0 then
    Result := ''
  else
  begin
    longest := strings[0];
    for i := 1 to strings.Count - 1 do
      if strings[i].Length > longest.Length then
        longest := strings[i];
    Result := longest;
  end;
end;

var
  list1, list2: TList<string>;
begin
  list1 := TList<string>.Create;
  try
    list1.Add('apple');
    list1.Add('banana');
    list1.Add('cherry');
    Writeln('List 1: ', LongestString(list1));

    list2 := TList<string>.Create;
    try
      list2.Add('dog');
      list2.Add('elephant');
      list2.Add('fish');
      Writeln('List 2: ', LongestString(list2));
    finally
      list2.Free;
    end;
  finally
    list1.Free;
  end;
end.

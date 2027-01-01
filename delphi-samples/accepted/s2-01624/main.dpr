program FindMaxString;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TStringList = TList<string>;

function Max(List: TStringList): string;
var
  MaxStr: string;
  i: Integer;
begin
  if List.Count = 0 then
    raise Exception.Create('リストは空です。');

  MaxStr := List[0];
  for i := 1 to List.Count - 1 do
  begin
    if List[i] > MaxStr then
      MaxStr := List[i];
  end;

  Result := MaxStr;
end;

var
  Strings: TStringList;
  MaxString: string;
begin
  Strings := TStringList.Create;
  try
    Strings.Add('apple');
    Strings.Add('banana');
    Strings.Add('cherry');
    Strings.Add('date');

    MaxString := Max(Strings);
    Writeln(MaxString);
  finally
    Strings.Free;
  end;
end.

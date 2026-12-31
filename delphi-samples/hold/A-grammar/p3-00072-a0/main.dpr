program CountUniqueStrings;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  StringUtils = record
    class function CountUnique(strings: TList<string>): Integer;
  end;

class function StringUtils.CountUnique(strings: TList<string>): Integer;
var
  unique: TStringDynArray;
  i: Integer;
begin
  unique := strings.ToArray;
  Result := Length(unique);
  for i := 0 to High(strings) do
    for var j := i + 1 to High(strings) do
      if strings[i] = strings[j] then
      begin
        Result := Result - 1;
        Break;
      end;
end;

var
  strings: TList<string>;
  count: Integer;
begin
  strings := TList<string>.Create;
  try
    strings.Add('apple');
    strings.Add('banana');
    strings.Add('apple');
    strings.Add('orange');
    strings.Add('banana');

    count := StringUtils.CountUnique(strings);
    Writeln(count);
  finally
    strings.Free;
  end;
end.

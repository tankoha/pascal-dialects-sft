program CountUniqueStrings;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  StringUtils = record
    class function CountUnique(strings: TList<string>): Integer; static;
  end;

class function StringUtils.CountUnique(strings: TList<string>): Integer;
var
  i, j: Integer;
  uniqueCount: Integer;
  isUnique: Boolean;
begin
  uniqueCount := 0;
  for i := 0 to strings.Count - 1 do
  begin
    isUnique := True;
    for j := 0 to i - 1 do
    begin
      if strings[i] = strings[j] then
      begin
        isUnique := False;
        Break;
      end;
    end;
    if isUnique then
      Inc(uniqueCount);
  end;
  Result := uniqueCount;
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

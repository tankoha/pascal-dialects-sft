unit Utils;

interface

uses
  System.SysUtils, System.Generics.Collections;

function SplitIntoLines(const Input: string): TList<string>;
implementation

function SplitIntoLines(const Input: string): TList<string>;
var
  Lines: TArray<string>;
begin
  Lines := Input.Split([sLineBreak]);
  Result := TList<string>.Create;
  try
    for var Line in Lines do
      Result.Add(Line);
  except
    Result.Free;
    raise;
  end;
end;

end.

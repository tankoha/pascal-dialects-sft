unit CSVParser;

interface

uses
  System.SysUtils, System.Generics.Collections;

type
  TCSVParser = class
  public
    class function ParseCSV(const Input: string): TList<string>;
  end;

implementation

{ TCSVParser }

class function TCSVParser.ParseCSV(const Input: string): TList<string>;
var
  Parts: TArray<string>;
  I: Integer;
begin
  Parts := Input.Split([',']);
  Result := TList<string>.Create;
  try
    for I := 0 to High(Parts) do
    begin
      var Part := Parts[I].Trim;
      if Part <> '' then
        Result.Add(Part);
    end;
  except
    Result.Free;
    raise;
  end;
end;

end.

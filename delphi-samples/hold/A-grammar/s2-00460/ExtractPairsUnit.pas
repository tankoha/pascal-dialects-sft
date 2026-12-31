unit ExtractPairsUnit;

interface

uses
  System.SysUtils, System.Generics.Collections;

type
  TPair = record
    Number: Integer;
    Letter: Char;
  end;

function ExtractPairs(const Input: string): TList<TPair>;

implementation

function ExtractPairs(const Input: string): TList<TPair>;
var
  Parts: TArray<string>;
  Pairs: TList<TPair>;
  Part: string;
  Number: Integer;
  Letter: Char;
  NewPair: TPair;
begin
  Pairs := TList<TPair>.Create;
  try
    Parts := Input.Split([',']);
    for Part in Parts do
    begin
      if Part.Length >= 2 then
      begin
        Number := StrToIntDef(Part[1], 0);
        Letter := Part[2];
        NewPair.Number := Number;
        NewPair.Letter := Letter;
        Pairs.Add(NewPair);
      end;
    end;
    Result := Pairs;
  except
    Pairs.Free;
    raise;
  end;
end;

end.

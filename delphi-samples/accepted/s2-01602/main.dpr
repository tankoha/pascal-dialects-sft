program SquareRecords;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TIntRec = record
    Value, Square: Integer;
  end;

var
  Recs: TList<TIntRec>;
  Nums: array of Integer;
  I: Integer;
  R: TIntRec;
begin
  Nums := [1, 2, 3];
  Recs := TList<TIntRec>.Create;
  try
    for I := 0 to High(Nums) do
    begin
      R.Value := Nums[I];
      R.Square := Nums[I] * Nums[I];
      Recs.Add(R);
    end;
    for R in Recs do
      Writeln(R.Value, ' ', R.Square);
  finally
    Recs.Free;
  end;
end.

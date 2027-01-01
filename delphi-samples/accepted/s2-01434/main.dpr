program RecordCollection;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TRecord = record
    Key: Integer;
    Value: string;
    class function Find(const Records: TList<TRecord>; Key: Integer): Integer; static;
  end;

class function TRecord.Find(const Records: TList<TRecord>; Key: Integer): Integer;
var
  R: TRecord;
begin
  Result := -1;
  for var I := 0 to Records.Count - 1 do
  begin
    R := Records[I];
    if R.Key = Key then
    begin
      Result := I;
      Exit;
    end;
  end;
end;

var
  Records: TList<TRecord>;
  R: TRecord;
begin
  Records := TList<TRecord>.Create;
  try
    R.Key := 10; R.Value := 'First'; Records.Add(R);
    R.Key := 20; R.Value := 'Second'; Records.Add(R);
    R.Key := 30; R.Value := 'Third'; Records.Add(R);

    for R in Records do
      WriteLn('Key: ', R.Key, ', Value: ', R.Value);

    WriteLn('Index of key 20: ', TRecord.Find(Records, 20));
    WriteLn('Index of key 99: ', TRecord.Find(Records, 99));
  finally
    Records.Free;
  end;
end.

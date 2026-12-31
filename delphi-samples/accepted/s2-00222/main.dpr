program IntRecordList;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TIntRecord = record
    Value: Integer;
  end;

var
  Records: TList<TIntRecord>;
  R: TIntRecord;
begin
  Records := TList<TIntRecord>.Create;
  try
    R.Value := 10; Records.Add(R);
    R.Value := 20; Records.Add(R);
    R.Value := 30; Records.Add(R);

    for R in Records do
      Writeln(R.Value);
  finally
    Records.Free;
  end;
end.

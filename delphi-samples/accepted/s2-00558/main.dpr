program RecordWithException;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TData = record
    Value: Integer;
  end;

var
  DataList: TList<TData>;
  D: TData;
begin
  DataList := TList<TData>.Create;
  try
    D.Value := 10; DataList.Add(D);
    D.Value := 20; DataList.Add(D);
    D.Value := 30; DataList.Add(D);

    for D in DataList do
      try
        if D.Value < 0 then
          raise Exception.Create('Negative value');
        WriteLn('Value:', D.Value);
      except
        on E: Exception do
          WriteLn('Error:', E.Message);
      end;
  finally
    DataList.Free;
  end;
end.

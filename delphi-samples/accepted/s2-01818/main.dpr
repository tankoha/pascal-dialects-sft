program RecordListWithException;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TData = record
    Value: Integer;
  end;

  EInvalidData = class(Exception)
  end;

var
  DataList: TList<TData>;
  D: TData;
begin
  DataList := TList<TData>.Create;
  try
    D.Value := 10; DataList.Add(D);
    D.Value := 20; DataList.Add(D);
    D.Value := 0; DataList.Add(D);

    for D in DataList do
    begin
      if D.Value = 0 then
        raise EInvalidData.CreateFmt('Invalid data: %d', [D.Value]);
      Writeln('Data: ', D.Value);
    end;
  except
    on E: Exception do
      Writeln('Exception: ', E.ClassName, ' ', E.Message);
  end;
  DataList.Free;
end.

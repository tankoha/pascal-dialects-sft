program AverageCalculator;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Collections;

type
  TData = record
    Name: string;
    Value: Double;
  end;

var
  DataList: TList<TData>;
  Data: TData;
  Sum, Avg: Double;
begin
  DataList := TList<TData>.Create;
  try
    Data.Name := 'Alice'; Data.Value := 10.5; DataList.Add(Data);
    Data.Name := 'Bob'; Data.Value := 25.0; DataList.Add(Data);
    Data.Name := 'Charlie'; Data.Value := 35.5; DataList.Add(Data);

    Sum := 0;
    for Data in DataList do
      Sum := Sum + Data.Value;

    if DataList.Count > 0 then
      Avg := Sum / DataList.Count
    else
      Avg := 0;

    WriteLn('Average: ', Format('%.2f', [Avg]));
  finally
    DataList.Free;
  end;
end.

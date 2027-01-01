program CSVParser;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TData = record
    A, B, C: Integer;
  end;

var
  DataList: TList<TData>;
  Line: string;
  Values: TArray<string>;
  Data: TData;
begin
  DataList := TList<TData>.Create;
  try
    // CSV lines from the source
    Line := '1,2,3'; Values := Line.Split([',']);
    Data.A := StrToInt(Values[0]); Data.B := StrToInt(Values[1]); Data.C := StrToInt(Values[2]); DataList.Add(Data);

    Line := '4,5,6'; Values := Line.Split([',']);
    Data.A := StrToInt(Values[0]); Data.B := StrToInt(Values[1]); Data.C := StrToInt(Values[2]); DataList.Add(Data);

    Line := '7,8,9'; Values := Line.Split([',']);
    Data.A := StrToInt(Values[0]); Data.B := StrToInt(Values[1]); Data.C := StrToInt(Values[2]); DataList.Add(Data);

    // Print all records
    for var Item in DataList do
      Writeln('A=', Item.A, ', B=', Item.B, ', C=', Item.C);
  finally
    DataList.Free;
  end;
end.

program DataProcessorProgram;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Collections;

type
  IDataProcessor = interface
    procedure Initialize;
    function ProcessData(const Data: TList<Integer>): Integer;
    function Search(const Data: TList<Integer>; Value: Integer): Integer;
  end;

  DataProcessor = class(TInterfacedObject, IDataProcessor)
  public
    procedure Initialize;
    function ProcessData(const Data: TList<Integer>): Integer;
    function Search(const Data: TList<Integer>; Value: Integer): Integer;
  end;

{ DataProcessor }

procedure DataProcessor.Initialize;
begin
  Writeln('DataProcessor initialized');
end;

function DataProcessor.ProcessData(const Data: TList<Integer>): Integer;
begin
  Result := 0;
end;

function DataProcessor.Search(const Data: TList<Integer>; Value: Integer): Integer;
begin
  if Data = nil then
    Exit(-1);

  for var i := 0 to Data.Count - 1 do
  begin
    if Data[i] = Value then
    begin
      Result := i;
      Exit;
    end;
  end;
  Result := -1;
end;

var
  Processor: IDataProcessor;
  DataList: TList<Integer>;
begin
  Processor := DataProcessor.Create;
  try
    Processor.Initialize;
    DataList := TList<Integer>.Create([10, 20, 30, 40, 50]);
    try
      Result := Processor.Search(DataList, 42);
      Writeln(Result);
    finally
      DataList.Free;
    end;
  finally
    Processor := nil;
  end;
end.

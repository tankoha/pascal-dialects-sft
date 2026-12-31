program GenericListProcessor;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  ENegativeValue = class(Exception);

  ListProcessor = class
  public
    class function SumList(Items: TList<Integer>): Integer; static;
  end;

{ ListProcessor }

class function ListProcessor.SumList(Items: TList<Integer>): Integer;
var
  Total: Integer;
  I: Integer;
begin
  Total := 0;
  for I := 0 to Items.Count - 1 do
  begin
    if Items[I] < 0 then
      raise ENegativeValue.Create('Negative value found');
    Total := Total + Items[I];
  end;
  Result := Total;
end;

var
  Processor: ListProcessor;
  Numbers: TList<Integer>;
  Sum: Integer;
begin
  Numbers := TList<Integer>.Create;
  try
    Numbers.Add(5);
    Numbers.Add(-3);
    Numbers.Add(10);

    try
      Sum := ListProcessor.SumList(Numbers);
      Writeln('Sum: ', Sum);
    except
      on E: ENegativeValue do
        Writeln('Error: ', E.Message);
    end;
  finally
    Numbers.Free;
  end;
end.

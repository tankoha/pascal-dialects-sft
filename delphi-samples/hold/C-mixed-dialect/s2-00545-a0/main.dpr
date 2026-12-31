program GenericListProcessor;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  ENegativeValue = class(Exception);

  ListProcessor<T> = class
  public
    class method SumList(Items: TList<T>): T; static;
  end;

{ ListProcessor<T> }

class method ListProcessor<T>.SumList(Items: TList<T>): T;
var
  Total: T;
  I: Integer;
begin
  Total := Default(T);
  for I := 0 to Items.Count - 1 do
  begin
    if T = Integer and Items[I] < 0 then
      raise ENegativeValue.Create('Negative value found');
    Total := Total + T(Items[I]);
  end;
  Result := Total;
end;

var
  Processor: ListProcessor<Integer>;
  Numbers: TList<Integer>;
  Sum: Integer;
begin
  Numbers := TList<Integer>.Create;
  try
    Numbers.Add(5);
    Numbers.Add(-3);
    Numbers.Add(10);

    try
      Sum := ListProcessor<Integer>.SumList(Numbers);
      Writeln('Sum: ', Sum);
    except
      on E: ENegativeValue do
        Writeln('Error: ', E.Message);
    end;
  finally
    Numbers.Free;
  end;
end.

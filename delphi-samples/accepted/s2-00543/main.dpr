program GenericInterface;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TIntFunc = reference to function(const X: Integer): Integer;

  IListProcessor = interface
    procedure Process(const List: TList<Integer>; const Func: TIntFunc);
  end;

  ListProcessor = class(TInterfacedObject, IListProcessor)
  public
    procedure Process(const List: TList<Integer>; const Func: TIntFunc);
  end;

{ ListProcessor }

procedure ListProcessor.Process(const List: TList<Integer>; const Func: TIntFunc);
var
  i: Integer;
begin
  for i := 0 to List.Count - 1 do
    List[i] := Func(List[i]);
end;

var
  List: TList<Integer>;
  Processor: IListProcessor;
  DoubleFunc: TIntFunc;
begin
  List := TList<Integer>.Create;
  try
    List.Add(1);
    List.Add(2);
    List.Add(3);

    DoubleFunc := function(const Value: Integer): Integer
      begin
        Result := Value * 2;
      end;

    Processor := ListProcessor.Create;
    Processor.Process(List, DoubleFunc);

    for var Item in List do
      Writeln(Item);
  finally
    List.Free;
  end;
end.

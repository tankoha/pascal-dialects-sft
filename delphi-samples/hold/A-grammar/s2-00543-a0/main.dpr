program GenericInterface;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  IListProcessor = interface
    procedure Process(const List: TList<Integer>; const Func: TFunc<Integer, Integer>);
  end;

  ListProcessor = class(TInterfacedObject, IListProcessor)
  public
    procedure Process(const List: TList<Integer>; const Func: TFunc<Integer, Integer>);
  end;

{ ListProcessor }

procedure ListProcessor.Process(const List: TList<Integer>; const Func: TFunc<Integer, Integer>);
var
  i: Integer;
begin
  for i := 0 to List.Count - 1 do
    List[i] := Func(List[i]);
end;

var
  List: TList<Integer>;
  Processor: IListProcessor;
begin
  List := TList<Integer>.Create;
  try
    List.Add(1);
    List.Add(2);
    List.Add(3);

    Processor := ListProcessor.Create;
    Processor.Process(List, function(const Value: Integer): Integer
      begin
        Result := Value * 2;
      end);

    for var Item in List do
      Writeln(Item);
  finally
    List.Free;
  end;
end.

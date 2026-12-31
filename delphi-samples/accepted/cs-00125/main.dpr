program GenericProcessor;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TFunc<T, R> = reference to function(Arg: T): R;
  TProcessor<T> = class
  public
    class function Process(List: TList<T>; Func: TFunc<T, T>): TList<T>;
  end;

class function TProcessor<T>.Process(List: TList<T>; Func: TFunc<T, T>): TList<T>;
var
  ResultList: TList<T>;
  Item: T;
begin
  if not Assigned(Func) then
    raise Exception.Create('Function cannot be nil');
  ResultList := TList<T>.Create;
  try
    for Item in List do
      ResultList.Add(Func(Item));
    Result := ResultList;
  except
    ResultList.Free;
    raise;
  end;
end;

var
  Numbers: TList<Integer>;
  Processor: TProcessor<Integer>;
  SquaredNumbers: TList<Integer>;
begin
  Numbers := TList<Integer>.Create;
  try
    Numbers.Add(2);
    Numbers.Add(3);
    Numbers.Add(4);

    Processor := TProcessor<Integer>.Create;
    try
      SquaredNumbers := TProcessor<Integer>.Process(Numbers,
        function(Val: Integer): Integer
        begin
          Result := Val * Val;
        end);
      try
        for var Number in SquaredNumbers do
          Writeln(Number);
      finally
        SquaredNumbers.Free;
      end;
    finally
      Processor.Free;
    end;
  finally
    Numbers.Free;
  end;
end.

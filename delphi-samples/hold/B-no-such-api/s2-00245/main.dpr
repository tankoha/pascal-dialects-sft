program GenericListFunction;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TIntFunc = reference to function(X: Integer): Integer;

  ListHelper = record
    function ApplyFunc<T>(const List: TList<T>; const Func: TIntFunc): TList<T>;
  end;

  DivideByException = class(Exception);

function ListHelper.ApplyFunc<T>(const List: TList<T>; const Func: TIntFunc): TList<T>;
var
  ResultList: TList<T>;
  E: Exception;
begin
  ResultList := TList<T>.Create;
  try
    for var Item in List do
    begin
      try
        ResultList.Add(Func(Item));
      except
        on E: Exception do
          Writeln('Error processing element: ', E.Message);
      end;
    end;
    Result := ResultList;
  finally
    ResultList.Free;
  end;
end;

var
  Helper: ListHelper;
  Numbers: TList<Integer>;
  Divisor: Integer;
  ResultList: TList<Integer>;
begin
  Helper := ListHelper.Create;
  Numbers := TList<Integer>.Create;
  try
    Numbers.Add(10);
    Numbers.Add(20);
    Numbers.Add(0); // Will cause division by zero
    Numbers.Add(30);
    Numbers.Add(40);

    Divisor := 5;

    ResultList := Helper.ApplyFunc<Integer>(Numbers,
      function(const X: Integer): Integer
      begin
        if X = 0 then
          raise DivideByException.Create('Division by zero');
        Result := X div Divisor;
      end);

    for var Num in ResultList do
      Writeln('Result: ', Num);
  finally
    Numbers.Free;
    ResultList.Free;
  end;
end.

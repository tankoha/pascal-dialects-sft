program FilterEvenNumbers;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TIntBoolFunc = reference to function(const Value: Integer): Boolean;

  TFilter = class
  public
    class function Filter(const List: TList<Integer>; Predicate: TIntBoolFunc): TList<Integer>;
  end;

{ TFilter }

class function TFilter.Filter(const List: TList<Integer>; Predicate: TIntBoolFunc): TList<Integer>;
var
  ResultList: TList<Integer>;
  i: Integer;
begin
  ResultList := TList<Integer>.Create;
  try
    for i := 0 to List.Count - 1 do
      if Predicate(List[i]) then
        ResultList.Add(List[i]);
    Result := ResultList;
  except
    ResultList.Free;
    raise;
  end;
end;

var
  Numbers: TList<Integer>;
  FilteredNumbers: TList<Integer>;
begin
  Numbers := TList<Integer>.Create;
  try
    Numbers.Add(1);
    Numbers.Add(2);
    Numbers.Add(3);
    Numbers.Add(4);
    Numbers.Add(5);
    Numbers.Add(6);

    FilteredNumbers := TFilter.Filter(Numbers, function(const Value: Integer): Boolean
      begin
        Result := (Value mod 2 = 0);
      end);
    try
      for var Number in FilteredNumbers do
        Writeln(Number);
    finally
      FilteredNumbers.Free;
    end;
  finally
    Numbers.Free;
  end;
end.

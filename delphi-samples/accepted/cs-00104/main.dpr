program FindMaxWithAnonymous;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TComparerFunc = reference to function(A, B: Integer): Integer;

function FindMax(List: TList<Integer>; Comparer: TComparerFunc): Integer;
var
  MaxValue: Integer;
  I: Integer;
begin
  MaxValue := List[0];
  for I := 1 to List.Count - 1 do
  begin
    if Comparer(List[I], MaxValue) > 0 then
      MaxValue := List[I];
  end;
  Result := MaxValue;
end;

var
  Numbers: TList<Integer>;
begin
  Numbers := TList<Integer>.Create;
  try
    Numbers.Add(10);
    Numbers.Add(5);
    Numbers.Add(20);
    Numbers.Add(15);

    Writeln(FindMax(Numbers, function(A, B: Integer): Integer
      begin
        Result := A - B;
      end));
  finally
    Numbers.Free;
  end;
end.

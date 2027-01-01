program CountInArray;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Defaults;

type
  TDummyClass = class
  public
    class function CountInArray<T>(Value: T; Arr: array of T; Comparer: IEqualityComparer<T>): Integer; static;
  end;

class function TDummyClass.CountInArray<T>(Value: T; Arr: array of T; Comparer: IEqualityComparer<T>): Integer;
var
  Count: Integer;
begin
  Count := 0;
  for var Elem in Arr do
  begin
    if Comparer.Equals(Elem, Value) then
      Count := Count + 1;
  end;
  Result := Count;
end;

var
  IntArr: array of Integer;
  CharArr: array of Char;
begin
  SetLength(IntArr, 5);
  IntArr[0] := 1; IntArr[1] := 3; IntArr[2] := 5; IntArr[3] := 1; IntArr[4] := 7;

  SetLength(CharArr, 5);
  CharArr[0] := 'A'; CharArr[1] := 'B'; CharArr[2] := 'C'; CharArr[3] := 'A'; CharArr[4] := 'D';

  Writeln('Count of 1 in IntArr: ', TDummyClass.CountInArray<Integer>(1, IntArr, TEqualityComparer<Integer>.Default));
  Writeln('Count of ''A'' in CharArr: ', TDummyClass.CountInArray<Char>('A', CharArr, TEqualityComparer<Char>.Default));
end.

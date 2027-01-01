program BinarySearchTest;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Defaults;

type
  EValueNotFound = class(Exception);
  TBinarySearch<T> = class
  public
    class function Search(const Arr: array of T; Value: T; Low, High: Integer): Integer;
  end;

{ TBinarySearch<T> }

class function TBinarySearch<T>.Search(const Arr: array of T; Value: T; Low, High: Integer): Integer;
var
  Mid: Integer;
begin
  if Low > High then
    raise EValueNotFound.Create('Value not found');
  Mid := (Low + High) div 2;
  if TComparer<T>.Default.Compare(Arr[Mid], Value) = 0 then
    Result := Mid
  else if TComparer<T>.Default.Compare(Arr[Mid], Value) > 0 then
    Result := Search(Arr, Value, Low, Mid - 1)
  else
    Result := Search(Arr, Value, Mid + 1, High);
end;

var
  Data: array of Integer;
  Index: Integer;
begin
  Data := [1, 3, 5, 7, 9];
  try
    Index := TBinarySearch<Integer>.Search(Data, 5, 0, High(Data));
    Writeln('Found at index: ', Index);
  except
    on E: EValueNotFound do
      Writeln('Error: ', E.Message);
  end;

  try
    Index := TBinarySearch<Integer>.Search(Data, 4, 0, High(Data));
    Writeln('Found at index: ', Index);
  except
    on E: EValueNotFound do
      Writeln('Error: ', E.Message);
  end;
end.

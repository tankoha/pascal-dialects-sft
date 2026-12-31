program FindElement;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  ElementNotFoundException = class(Exception);

type
  TArrayHelper = class
  class method Find<T>(arr: TArray<T>; value: T): Integer;
  end;

{ TArrayHelper }

class method TArrayHelper.Find<T>(arr: TArray<T>; value: T): Integer;
var
  i: Integer;
begin
  for i := Low(arr) to High(arr) do
  begin
    if arr[i] = value then
      Exit(i);
  end;
  raise ElementNotFoundException.Create('要素が見つかりません');
end;

var
  N, V: Integer;
  arr: TArray<Integer>;
  i, pos: Integer;
begin
  ReadLn(N, V);
  SetLength(arr, N);
  for i := 0 to N - 1 do
    ReadLn(arr[i]);

  try
    pos := TArrayHelper.Find<Integer>(arr, V);
    Writeln(pos);
  except
    on E: ElementNotFoundException do
      Writeln(E.Message);
  end;
end.

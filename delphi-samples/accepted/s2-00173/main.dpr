program FindElement;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Defaults;

type
  ElementNotFoundException = class(Exception);

type
  TArrayHelper = class
  public
    class function Find<T>(arr: TArray<T>; value: T): Integer;
  end;

{ TArrayHelper }

class function TArrayHelper.Find<T>(arr: TArray<T>; value: T): Integer;
var
  i: Integer;
begin
  for i := Low(arr) to High(arr) do
  begin
    if TComparer<T>.Default.Compare(arr[i], value) = 0 then
      Exit(i);
  end;
  raise ElementNotFoundException.Create('要素が見つかりません');
end;

var
  arr: TArray<Integer>;
  pos: Integer;
begin
  SetLength(arr, 3);
  arr[0] := 1;
  arr[1] := 4;
  arr[2] := 2;

  try
    pos := TArrayHelper.Find<Integer>(arr, 4);
    Writeln(pos);
  except
    on E: ElementNotFoundException do
      Writeln(E.Message);
  end;
end.

program GenericFind;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections, System.Generics.Defaults;

type
  Container<T> = class
  public
    class function Find(AList: TList<T>; Value: T): Integer;
  end;

{ Container<T> }

class function Container<T>.Find(AList: TList<T>; Value: T): Integer;
var
  i: Integer;
begin
  for i := 0 to AList.Count - 1 do
  begin
    if TComparer<T>.Default.Compare(AList[i], Value) = 0 then
      Exit(i);
  end;
  raise Exception.Create('Value not found');
end;

var
  list: TList<Integer>;
  index: Integer;
begin
  list := TList<Integer>.Create;
  try
    list.Add(1);
    list.Add(2);
    list.Add(3);
    list.Add(4);

    index := Container<Integer>.Find(list, 3);
    Writeln('Found at index: ', index);
  except
    on E: Exception do
      Writeln(E.Message);
  end;
  list.Free;
end.

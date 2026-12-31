program FindMaxInList;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections, System.Classes;

type
  EEmptyList = class(Exception);

  TListHelper = class
  public
    class function FindMax<T>(List: TList<T>): T;
  end;

var
  List: TList<Integer>;
  MaxValue: Integer;
begin
  List := TList<Integer>.Create;
  try
    List.Add(5);
    List.Add(10);
    List.Add(3);

    try
      MaxValue := TListHelper.FindMax<Integer>(List);
      WriteLn('最大値: ', MaxValue);
    except
      on E: EEmptyList do
        WriteLn('リストが空です');
    end;
  finally
    List.Free;
  end;
end.

class function TListHelper.FindMax<T>(List: TList<T>): T;
var
  I: Integer;
begin
  if List.Count = 0 then
    raise EEmptyList.Create('リストが空です');

  Result := List[0];
  for I := 1 to List.Count - 1 do
    if List[I] > Result then
      Result := List[I];
end;

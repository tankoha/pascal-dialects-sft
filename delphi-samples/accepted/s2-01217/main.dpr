program FindValue;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections, System.Generics.Defaults;

type
  TNotFound = class(Exception)
  end;

  THelper = class
  public
    class function Find<T>(L: TList<T>; Value: T): Integer;
  end;

class function THelper.Find<T>(L: TList<T>; Value: T): Integer;
var
  I: Integer;
begin
  for I := 0 to L.Count - 1 do
  begin
    if TComparer<T>.Default.Compare(L[I], Value) = 0 then
      Exit(I);
  end;
  raise TNotFound.Create('Value not found');
end;

var
  List: TList<Integer>;
begin
  List := TList<Integer>.Create;
  try
    List.Add(10);
    List.Add(20);
    List.Add(30);

    try
      Writeln('Found at index: ', THelper.Find<Integer>(List, 20));
      Writeln('Found at index: ', THelper.Find<Integer>(List, 50));
    except
      on E: TNotFound do
        WriteLn('Error: ', E.Message);
    end;
  finally
    List.Free;
  end;
end.

program FindMax;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections, System.Generics.Defaults;

type
  TMaxFinder<T> = class
  public
    class function FindMax(List: TList<T>; Comparer: IComparer<T>): T;
  end;

{ TMaxFinder<T> }

class function TMaxFinder<T>.FindMax(List: TList<T>; Comparer: IComparer<T>): T;
var
  Max: T;
  I: Integer;
begin
  if List.Count = 0 then
    raise Exception.Create('List is empty');
  Max := List[0];
  for I := 1 to List.Count - 1 do
  begin
    if Comparer.Compare(List[I], Max) > 0 then
      Max := List[I];
  end;
  Result := Max;
end;

var
  IntList: TList<Integer>;
  StrList: TList<string>;
begin
  IntList := TList<Integer>.Create;
  try
    IntList.Add(5);
    IntList.Add(10);
    IntList.Add(3);
    try
      Writeln('Max integer: ', TMaxFinder<Integer>.FindMax(IntList, TComparer<Integer>.Construct(function(const A, B: Integer): Integer begin Result := A - B; end)));
    except
      on E: Exception do
        Writeln('Error: ', E.Message);
    end;
  finally
    IntList.Free;
  end;

  StrList := TList<string>.Create;
  try
    StrList.Add('apple');
    StrList.Add('banana');
    StrList.Add('cherry');
    try
      Writeln('Max string: ', TMaxFinder<string>.FindMax(StrList, TComparer<string>.Construct(function(const A, B: string): Integer begin Result := CompareStr(A, B); end)));
    except
      on E: Exception do
        Writeln('Error: ', E.Message);
    end;
  finally
    StrList.Free;
  end;
end.

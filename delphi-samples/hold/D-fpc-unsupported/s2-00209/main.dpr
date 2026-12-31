program GenericSum;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections, System.Generics.Defaults;

type
  EEmptyList = class(Exception);
  TContainer<T> = class
  public
    class function Sum(List: TList<T>; AddFunc: TFunc<T, T, T>): T;
  end;

{ TContainer<T> }

class function TContainer<T>.Sum(List: TList<T>; AddFunc: TFunc<T, T, T>): T;
var
  Sum: T;
  i: Integer;
begin
  if List.Count = 0 then
    raise EEmptyList.Create('The list is empty.');

  Sum := Default(T);
  for i := 0 to List.Count - 1 do
    Sum := AddFunc(Sum, List[i]);
  Result := Sum;
end;

var
  Numbers: TList<Double>;
  Sum: Double;
begin
  Numbers := TList<Double>.Create;
  try
    Numbers.Add(1.5);
    Numbers.Add(2.5);
    Numbers.Add(4.0);

    try
      Sum := TContainer<Double>.Sum(Numbers, function(A, B: Double): Double
        begin
          Result := A + B;
        end);
      Writeln('Sum: ', Sum:0:1);
    except
      on E: EEmptyList do
        Writeln('Error: ', E.Message);
    end;
  finally
    Numbers.Free;
  end;
end.

program FunctionalReduce;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  ENoItems = class(Exception)
  end;

  TFunctional = class
  public
    type
      TCombine<T> = reference to function(const A, B: T): T;
    class function Reduce<T>(const Arr: TArray<T>; Combine: TCombine<T>): T;
  end;

class function TFunctional.Reduce<T>(const Arr: TArray<T>; Combine: TCombine<T>): T;
begin
  if Length(Arr) = 0 then
    raise ENoItems.Create('nothing to reduce');
  Result := Arr[0];
  for var i := 1 to High(Arr) do
    Result := Combine(Result, Arr[i]);
end;

var
  Integers: TArray<Integer>;
  Strings: TArray<string>;
begin
  Integers := [2, 3, 7];
  try
    Writeln('Product: ', TFunctional.Reduce<Integer>(Integers,
      function(const A, B: Integer): Integer
      begin
        Result := A * B;
      end));
  except
    on E: ENoItems do
      Writeln('Error: ', E.Message);
  end;

  Strings := ['a', 'b', 'c'];
  try
    Writeln('Joined: ', TFunctional.Reduce<string>(Strings,
      function(const A, B: string): string
      begin
        Result := A + '+' + B;
      end));
  except
    on E: ENoItems do
      Writeln('Error: ', E.Message);
  end;

  Integers := [];
  try
    Writeln(TFunctional.Reduce<Integer>(Integers,
      function(const A, B: Integer): Integer
      begin
        Result := A * B;
      end));
  except
    on E: ENoItems do
      Writeln('Error: ', E.Message);
  end;
end.

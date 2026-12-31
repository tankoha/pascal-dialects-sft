program FunctionalReduce;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes;

type
  ENoItems = class(Exception);

  TCombiner<T> = reference to function(A, B: T): T;

  TFunctional = class
  public
    class function Reduce<T>(const Values: TArray<T>; const Combine: TCombiner<T>): T;
  end;

class function TFunctional.Reduce<T>(const Values: TArray<T>; const Combine: TCombiner<T>): T;
begin
  if Length(Values) = 0 then
    raise ENoItems.Create('nothing to reduce');

  Result := Values[0];
  for var I := 1 to High(Values) do
    Result := Combine(Result, Values[I]);
end;

var
  Numbers: TArray<Integer>;
  Words: TArray<string>;
begin
  Numbers := [2, 3, 7];
  Words := ['a', 'b', 'c'];

  try
    Writeln('Product: ', TFunctional.Reduce<Integer>(Numbers, function(A, B: Integer): Integer
      begin Result := A * B; end));
    Writeln('Joined: ', TFunctional.Reduce<string>(Words, function(A, B: string): string
      begin Result := A + '+' + B; end));

    Numbers := [];
    TFunctional.Reduce<Integer>(Numbers, function(A, B: Integer): Integer
      begin Result := A * B; end);
  except
    on E: ENoItems do
      Writeln('Error: ', E.Message);
  end;
end.

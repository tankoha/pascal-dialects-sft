program FunctionalReduce;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes;

type
  ENoItems = class(Exception);

  TFunctional = class
  public
    class function Reduce<T>(const Values: array of T; const Combine: TFunc<T, T, T>): T;
  end;

class function TFunctional.Reduce<T>(const Values: array of T; const Combine: TFunc<T, T, T>): T;
begin
  if Length(Values) = 0 then
    raise ENoItems.Create('nothing to reduce');

  Result := Values[0];
  for var I := 1 to High(Values) do
    Result := Combine(Result, Values[I]);
end;

var
  Numbers: array of Integer;
  Words: array of string;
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

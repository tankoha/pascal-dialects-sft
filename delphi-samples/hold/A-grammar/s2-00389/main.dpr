program GenericContainerDemo;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Collections;

type
  ENullValue = class(Exception);
  TFunc<T, Boolean> = reference to function(const Value: T): Boolean;
  TContainer<T> = class
  public
    class function CreateAndProcess(const List: TList<T>; const Predicate: TFunc<T, Boolean>): Integer;
  end;

{ TContainer<T> }

class function TContainer<T>.CreateAndProcess(const List: TList<T>; const Predicate: TFunc<T, Boolean>): Integer;
var
  ResultCount: Integer;
  Current: T;
begin
  ResultCount := 0;
  for Current in List do
  begin
    if (T = string) and (Current = '') then
      raise ENullValue.Create('Null value encountered');
    if Predicate(Current) then
      Inc(ResultCount);
  end;
  Result := ResultCount;
end;

var
  Strings: TList<string>;
  Count: Integer;
begin
  Strings := TList<string>.Create;
  try
    Strings.Add('Apple');
    Strings.Add('Banana');
    Strings.Add('Avocado');
    Strings.Add('Orange');

    Count := TContainer<string>.CreateAndProcess(Strings, function(const S: string): Boolean
      begin
        Result := S.StartsWith('A');
      end);
    Writeln(Count);
  finally
    Strings.Free;
  end;
end.

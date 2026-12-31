program GenericProcessor;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes;

type
  TFunc<T> = reference to function(const Item: T): T;
  Processor<T> = class
  public
    class procedure Process(const Items: array of T; const Func: TFunc<T>);
  end;

{ Processor<T> }

class procedure Processor<T>.Process(const Items: array of T; const Func: TFunc<T>);
var
  Result: string;
begin
  Result := '';
  for var Item in Items do
  begin
    if Result <> '' then
      Result := Result + ', ';
    Result := Result + Func(Item).ToString;
  end;
  WriteLn(Result);
end;

var
  Numbers: array of Integer;
  Words: array of string;
begin
  Numbers := [1, 2, 3];
  Processor<Integer>.Process(Numbers, function(const Item: Integer): Integer
    begin
      Result := Item * 2;
    end);

  Words := ['hello', 'world'];
  Processor<string>.Process(Words, function(const Item: string): string
    begin
      Result := Item.ToUpper;
    end);
end.

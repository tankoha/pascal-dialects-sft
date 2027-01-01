program CountEvenNumbers;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TNumberSet = set of 0..100;
  TPredicate<T> = reference to function(const Value: T): Boolean;

  TUtils = class
  public
    class function CountIf<T>(const S: TNumberSet; Pred: TPredicate<Integer>): Integer;
  end;

class function TUtils.CountIf<T>(const S: TNumberSet; Pred: TPredicate<Integer>): Integer;
var
  Value: Integer;
begin
  Result := 0;
  for Value in S do
    if Pred(Value) then
      Inc(Result);
end;

var
  Numbers: TNumberSet;
begin
  Numbers := [2, 4, 6, 8, 10, 11, 13, 15];
  Writeln('Even numbers: ', TUtils.CountIf<Integer>(Numbers, function(const V: Integer): Boolean
    begin
      Result := Odd(V) = False;
    end));
end.

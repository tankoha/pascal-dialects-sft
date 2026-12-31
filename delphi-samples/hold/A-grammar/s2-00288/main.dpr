program FilterSet;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TIntPredicate = reference to function(V: Integer): Boolean;
  TIntegerSet = set of 0..MaxInt;
  TSetUtils = class
  public
    class function Filter(const Input: TIntegerSet; Predicate: TIntPredicate): TIntegerSet;
  end;

var
  InputSet: TIntegerSet;
  FilteredSet: TIntegerSet;
begin
  InputSet := [1, 2, 3, 4, 5, 6, 7, 8];
  FilteredSet := TSetUtils.Filter(InputSet, function(V: Integer): Boolean
    begin
      Result := (V mod 2) = 0;
    end);
  for var V in FilteredSet do
    WriteLn(V);
end.

{ TSetUtils }

class function TSetUtils.Filter(const Input: TIntegerSet; Predicate: TIntPredicate): TIntegerSet;
var
  ResultSet: TIntegerSet;
  V: Integer;
begin
  ResultSet := [];
  for V in Input do
    if Predicate(V) then
      Include(ResultSet, V);
  Result := ResultSet;
end.

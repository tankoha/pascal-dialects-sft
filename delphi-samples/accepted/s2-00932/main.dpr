program FindMax;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes;

type
  TMaxFinder = class
  public
    function FindMax(const Values: array of Integer): Integer;
  end;

{ TMaxFinder }

function TMaxFinder.FindMax(const Values: array of Integer): Integer;
var
  Compare: function(A, B: Integer): Boolean;
  MaxValue: Integer;
  i: Integer;
begin
  if Length(Values) = 0 then
    Raise Exception.Create('Empty array');
  MaxValue := Values[0];
  Compare := function(A, B: Integer): Boolean
    begin
      Result := A > B;
    end;
  for i := 1 to High(Values) do
    if Compare(Values[i], MaxValue) then
      MaxValue := Values[i];
  Result := MaxValue;
end;

var
  Finder: TMaxFinder;
  Numbers: array of Integer;
  Max: Integer;
begin
  Numbers := [10, 25, 5, 47, 3, 18];
  Finder := TMaxFinder.Create;
  try
    Max := Finder.FindMax(Numbers);
    Writeln(Max);
  finally
    Finder.Free;
  end;
end.

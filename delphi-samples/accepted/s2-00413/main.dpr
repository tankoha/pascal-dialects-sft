program GenericMax;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes;

type
  EEmptyList = class(Exception)
  end;

  TIntListHelper = record
  public
    class function FindMax(const Values: array of Integer): Integer; static;
  end;

{ TIntListHelper }

class function TIntListHelper.FindMax(const Values: array of Integer): Integer; static;
var
  Max: Integer;
  i: Integer;
begin
  if Length(Values) = 0 then
    raise EEmptyList.Create('The list is empty');
  Max := Values[0];
  for i := 1 to High(Values) do
    if Values[i] > Max then
      Max := Values[i];
  Result := Max;
end;

var
  Numbers1: array of Integer;
  Numbers2: array of Integer;
begin
  Numbers1 := [10, 5, 8, 20, 3];
  Numbers2 := [];
  try
    Writeln(TIntListHelper.FindMax(Numbers1));
    Writeln(TIntListHelper.FindMax(Numbers2));
  except
    on E: EEmptyList do
      Writeln('Exception: ', E.Message);
  end;
end.

program ExceptionHandlingDemo;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TInvalidInputException = class(Exception)
  end;

function CalculateAverage(Values: array of Integer): Double;
var
  Sum: Integer;
begin
  if Length(Values) = 0 then
    raise TInvalidInputException.Create('Array is empty');
  Sum := 0;
  for var V in Values do
    Sum := Sum + V;
  Result := Sum / Length(Values);
end;

var
  EmptyArray: array of Integer;
  NonEmptyArray: array of Integer;
begin
  try
    EmptyArray := [];
    try
      CalculateAverage(EmptyArray);
    except
      on E: TInvalidInputException do
        Writeln('Error: ', E.Message);
    end;
  finally
    SetLength(EmptyArray, 0);
  end;

  try
    NonEmptyArray := [1, 2, 3, 4, 5];
    try
      Writeln('Average: ', CalculateAverage(NonEmptyArray):0:2);
    finally
      SetLength(NonEmptyArray, 0);
    end;
  finally
    SetLength(NonEmptyArray, 0);
  end;
end.

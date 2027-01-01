program BinarySearch;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Math, System.Generics.Defaults;

type
  TOutOfRangeError = class(Exception)
  public
    constructor Create(const Msg: string);
  end;

  TUtils = class
  public
    class function Search<T>(A: array of T; Target: T): Integer;
  end;

constructor TOutOfRangeError.Create(const Msg: string);
begin
  inherited Create(Msg);
end;

class function TUtils.Search<T>(A: array of T; Target: T): Integer;
var
  Low, High, Mid: Integer;
begin
  Low := 0;
  High := Length(A) - 1;
  while Low <= High do
  begin
    Mid := (Low + High) div 2;
    if TComparer<T>.Default.Compare(A[Mid], Target) < 0 then
      Low := Mid + 1
    else if TComparer<T>.Default.Compare(A[Mid], Target) > 0 then
      High := Mid - 1
    else
      Exit(Mid);
  end;
  Result := -1;
end;

var
  Data: array of Integer;
  Index: Integer;
begin
  SetLength(Data, 5);
  Data[0] := 1; Data[1] := 3; Data[2] := 5; Data[3] := 7; Data[4] := 9;

  try
    Index := TUtils.Search<Integer>(Data, 5);
    if Index >= 0 then
      Writeln('Found at index ', Index)
    else
      Writeln('Not found');
  except
    on E: Exception do
      Writeln('Error: ', E.Message);
  end;
end.

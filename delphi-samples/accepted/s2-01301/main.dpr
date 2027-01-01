program GenericMin;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Defaults;

type
  TArrayUtils = class
  public
    class function Min<T>(arr: array of T; Compare: IComparer<T>): T;
  end;

{ TArrayUtils }

class function TArrayUtils.Min<T>(arr: array of T; Compare: IComparer<T>): T;
var
  MinValue: T;
  i: Integer;
begin
  if Length(arr) = 0 then
    raise Exception.Create('Array is empty');
  MinValue := arr[0];
  for i := 1 to High(arr) do
  begin
    if Compare.Compare(MinValue, arr[i]) > 0 then
      MinValue := arr[i];
  end;
  Result := MinValue;
end;

var
  IntArray: array of Integer;
  StrArray: array of string;
  MinInt, MinStr: string;
begin
  SetLength(IntArray, 5);
  IntArray[0] := 5; IntArray[1] := 2; IntArray[2] := 8; IntArray[3] := 1; IntArray[4] := 9;
  MinInt := IntToStr(TArrayUtils.Min<Integer>(IntArray, TComparer<Integer>.Default));
  Writeln('Minimum integer: ', MinInt);

  SetLength(StrArray, 4);
  StrArray[0] := 'banana'; StrArray[1] := 'apple'; StrArray[2] := 'cherry'; StrArray[3] := 'date';
  MinStr := TArrayUtils.Min<string>(StrArray, TComparer<string>.Construct(function(const A, B: string): Integer begin Result := CompareStr(A, B); end));
  Writeln('Minimum string: ', MinStr);
end.

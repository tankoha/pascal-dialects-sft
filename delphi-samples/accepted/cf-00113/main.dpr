program GenericArrayMax;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Defaults;

type
  EEmptyArray = class(Exception);

  TArrayUtils = class
  public
    class function MaxOf<T>(const arr: TArray<T>): T;
  end;

{ TArrayUtils }

class function TArrayUtils.MaxOf<T>(const arr: TArray<T>): T;
begin
  if Length(arr) = 0 then
    raise EEmptyArray.Create('array is empty');
  Result := arr[0];
  for var i := 1 to Length(arr) - 1 do
    if TComparer<T>.Default.Compare(arr[i], Result) > 0 then
      Result := arr[i];
end;

var
  intArr: TArray<Integer>;
  doubleArr: TArray<Double>;
begin
  intArr := [3, 9, 4];
  doubleArr := [2.5, 1.25];

  try
    Writeln('Integer: ', TArrayUtils.MaxOf<Integer>(intArr));
    Writeln('Double: ', Format('%.2f', [TArrayUtils.MaxOf<Double>(doubleArr)]));
    Writeln('Error: array is empty');
  except
    on E: EEmptyArray do
      Writeln('Error: ', E.Message);
  end;
end.

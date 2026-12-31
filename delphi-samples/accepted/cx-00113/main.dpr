program GenericMaxOf;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Defaults;

type
  EEmptyArray = class(Exception);

  TArrayUtils = class
  public
    class function MaxOf<T>(const Arr: TArray<T>): T;
  end;

{ TArrayUtils }

class function TArrayUtils.MaxOf<T>(const Arr: TArray<T>): T;
var
  Max: T;
  I: Integer;
begin
  if Length(Arr) = 0 then
    raise EEmptyArray.Create('array is empty');
  Max := Arr[0];
  for I := 1 to High(Arr) do
    if TComparer<T>.Default.Compare(Arr[I], Max) > 0 then
      Max := Arr[I];
  Result := Max;
end;

var
  IntArr: TArray<Integer>;
  DblArr: TArray<Double>;
begin
  IntArr := [3, 9, 4];
  DblArr := [2.5, 1.25];

  try
    Writeln('Integer: ', TArrayUtils.MaxOf<Integer>(IntArr));
    Writeln(Format('Double: %.2f', [TArrayUtils.MaxOf<Double>(DblArr)]));
  except
    on E: EEmptyArray do
      Writeln('Error: ', E.Message);
  end;

  try
    TArrayUtils.MaxOf<Integer>([]);
  except
    on E: EEmptyArray do
      Writeln('Error: ', E.Message);
  end;
end.

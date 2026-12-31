unit StringTransform;

interface

uses
  System.SysUtils, System.Generics.Collections;

type
  TUtils = class
  public
    type
      TStringTransform<T> = reference to function(const S: string): T;
    class function TransformStrings<T>(const Strings: TList<string>; Transform: TStringTransform<T>): TList<T>;
  end;

implementation

class function TUtils.TransformStrings<T>(const Strings: TList<string>; Transform: TStringTransform<T>): TList<T>;
var
  ResultList: TList<T>;
  i: Integer;
begin
  ResultList := TList<T>.Create;
  try
    for i := 0 to Strings.Count - 1 do
      ResultList.Add(Transform(Strings[i]));
    Result := ResultList;
  except
    ResultList.Free;
    raise;
  end;
end;

end.

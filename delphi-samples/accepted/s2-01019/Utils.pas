unit Utils;

interface

uses
  System.SysUtils;

type
  TPair<TKey, TValue> = record
    Key: TKey;
    Value: TValue;
    procedure Swap;
  end;

  TUtils = class
  class function MakePair<TKey, TValue>(Key: TKey; Value: TValue): TPair<TKey, TValue>;
  end;

implementation

procedure TPair<TKey, TValue>.Swap;
var
  Temp: TKey;
begin
  Temp := Key;
  Key := Value;
  Value := Temp;
end;

class function TUtils.MakePair<TKey, TValue>(Key: TKey; Value: TValue): TPair<TKey, TValue>;
begin
  Result.Key := Key;
  Result.Value := Value;
end;

end.

unit ValueUnit;

interface

uses
  System.SysUtils;

type
  TValue<T> = record
  private
    FValue: T;
    FStr: string;
  public
    constructor Create(AValue: T; AStr: string);
    function ToString: string;
  end;

implementation

constructor TValue<T>.Create(AValue: T; AStr: string);
begin
  FValue := AValue;
  FStr := AStr;
end;

function TValue<T>.ToString: string;
begin
  Result := FStr;
end;

end.

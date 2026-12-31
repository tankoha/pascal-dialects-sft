program GenericBoxDemo;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Defaults;

type
  TBox<T> = class
  private
    FValue: T;
  public
    constructor Create(AValue: T);
    class function ToString(AValue: Integer): string;
    class function ToString(AValue: String): string;
    function ToString: string;
  end;

{ TBox<T> }

constructor TBox<T>.Create(AValue: T);
begin
  FValue := AValue;
end;

class function TBox<T>.ToString(AValue: Integer): string;
begin
  Result := IntToStr(AValue);
end;

class function TBox<T>.ToString(AValue: String): string;
begin
  Result := AValue.ToString;
end;

function TBox<T>.ToString: string;
begin
  if T = Integer then
    Result := TBox<Integer>.ToString(Integer(FValue))
  else if T = String then
    Result := TBox<String>.ToString(String(FValue))
  else
    Result := 'Unsupported type';
end;

var
  intBox: TBox<Integer>;
  strBox: TBox<String>;
begin
  intBox := TBox<Integer>.Create(42);
  strBox := TBox<String>.Create('Hello');

  Writeln(intBox.ToString);
  Writeln(strBox.ToString);
end.

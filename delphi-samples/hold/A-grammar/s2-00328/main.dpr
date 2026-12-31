program GenericBoxDemo;
{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TBox<T> = class
  private
    FValue: T;
  public
    constructor Create(AValue: T);
    procedure Swap(Other: TBox<T>);
    function ToString: string;
  end;

{ TBox<T> }

constructor TBox<T>.Create(AValue: T);
begin
  FValue := AValue;
end;

procedure TBox<T>.Swap(Other: TBox<T>);
var
  Temp: T;
begin
  Temp := FValue;
  FValue := Other.FValue;
  Other.FValue := Temp;
end;

function TBox<T>.ToString: string;
begin
  if TypeInfo(T) = TypeInfo(string) then
    Result := FValue
  else
    Result := FValue.ToString;
end;

var
  IntBox, StrBox: TBox<Integer>;
  IntBox2, StrBox2: TBox<string>;
begin
  IntBox := TBox<Integer>.Create(10);
  StrBox := TBox<string>.Create('Hello');
  IntBox2 := TBox<Integer>.Create(20);
  StrBox2 := TBox<string>.Create('World');

  Writeln('Before swap:');
  Writeln('IntBox: ', IntBox.ToString);
  Writeln('StrBox: ', StrBox.ToString);

  IntBox.Swap(IntBox2);
  StrBox.Swap(StrBox2);

  Writeln('After swap:');
  Writeln('IntBox: ', IntBox.ToString);
  Writeln('StrBox: ', StrBox.ToString);
end.

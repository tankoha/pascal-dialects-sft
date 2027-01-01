program GenericRecordWithException;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  EEmptyBox = class(Exception)
  end;

  TBox<T> = record
  private
    FValue: T;
    FIsEmpty: Boolean;
  public
    constructor Create(const Value: T);
    function Unpack: T;
    procedure TryUnpack(var Value: T);
  end;

{ TBox<T> }

constructor TBox<T>.Create(const Value: T);
begin
  FValue := Value;
  FIsEmpty := False;
end;

function TBox<T>.Unpack: T;
begin
  if FIsEmpty then
    raise EEmptyBox.Create('Box is empty');
  Result := FValue;
end;

procedure TBox<T>.TryUnpack(var Value: T);
begin
  if FIsEmpty then
    raise EEmptyBox.Create('Box is empty');
  Value := FValue;
end;

var
  IntBox: TBox<Integer>;
  IntValue: Integer;
begin
  IntBox := TBox<Integer>.Create(42);
  try
    IntValue := IntBox.Unpack;
    Writeln('Unpacked value: ', IntValue);

    IntBox.TryUnpack(IntValue);
    Writeln('TryUnpacked value: ', IntValue);
  except
    on E: EEmptyBox do
      Writeln('Exception: ', E.Message);
  end;
end.

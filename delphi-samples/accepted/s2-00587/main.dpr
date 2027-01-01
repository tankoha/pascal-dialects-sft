program GenericBox;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TConverter<T> = reference to function(const V: T): string;

  TBox<T> = record
    Value: T;
    procedure Show(ToString: TConverter<T>);
  end;

procedure TBox<T>.Show(ToString: TConverter<T>);
begin
  WriteLn('Box contains: ', ToString(Value));
end;

var
  IntBox: TBox<Integer>;
  StrBox: TBox<String>;
begin
  IntBox.Value := 42;
  IntBox.Show(function(const V: Integer): string begin Result := IntToStr(V) end);

  StrBox.Value := 'Hello';
  StrBox.Show(function(const V: String): string begin Result := V end);
end.

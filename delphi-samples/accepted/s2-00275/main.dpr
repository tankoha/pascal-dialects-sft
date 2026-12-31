program TestBox;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TBox<T> = record
    Value: T;
    procedure Unbox(var Result: T);
  end;

procedure TBox<T>.Unbox(var Result: T);
begin
  Result := Value;
end;

var
  IntBox: TBox<Integer>;
  StrBox: TBox<String>;
begin
  IntBox.Value := 42;
  StrBox.Value := 'Hello, World!';

  var UnboxedInt: Integer;
  IntBox.Unbox(UnboxedInt);
  Writeln('Integer: ', UnboxedInt);

  var UnboxedStr: String;
  StrBox.Unbox(UnboxedStr);
  Writeln('String: ', UnboxedStr);
end.

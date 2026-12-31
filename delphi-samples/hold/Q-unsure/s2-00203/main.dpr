program GenericBoxDemo;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TBox<T> = record
  private
    FValue: T;
  public
    constructor Create(const Value: T);
    procedure Print;
  end;

constructor TBox<T>.Create(const Value: T);
begin
  FValue := Value;
end;

procedure TBox<T>.Print;
begin
  WriteLn(FValue);
end;

var
  Boxes: TList<TBox<string>>;
  IntBox: TBox<Integer>;
  StrBox: TBox<String>;
begin
  Boxes := TList<TBox<string>>.Create;
  try
    IntBox := TBox<Integer>.Create(42);
    IntBox.Print;
    StrBox := TBox<String>.Create('Hello');
    StrBox.Print;
  finally
    Boxes.Free;
  end;
end.

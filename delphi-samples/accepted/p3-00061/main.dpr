program GenericBoxDemo;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TBox<T> = class
  private
    FValue: T;
  public
    constructor Create(Value: T);
    function GetValue: T;
    procedure SetValue(Value: T);
  end;

{ TBox<T> }

constructor TBox<T>.Create(Value: T);
begin
  FValue := Value;
end;

function TBox<T>.GetValue: T;
begin
  Result := FValue;
end;

procedure TBox<T>.SetValue(Value: T);
begin
  FValue := Value;
end;

var
  IntBox1: TBox<Integer>;
  StrBox1: TBox<String>;
  IntBox2: TBox<Integer>;
  StrBox2: TBox<String>;
begin
  IntBox1 := TBox<Integer>.Create(42);
  StrBox1 := TBox<String>.Create('Hello');
  IntBox2 := TBox<Integer>.Create(100);
  StrBox2 := TBox<String>.Create('World');

  Writeln(IntBox1.GetValue);
  Writeln(StrBox1.GetValue);
  Writeln(IntBox2.GetValue);
  Writeln(StrBox2.GetValue);

  IntBox1.Free;
  StrBox1.Free;
  IntBox2.Free;
  StrBox2.Free;
end.

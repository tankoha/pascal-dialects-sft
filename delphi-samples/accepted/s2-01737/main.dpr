program GenericBox;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  Box<T> = class
  private
    FValue: T;
  public
    constructor Create(Value: T);
    function GetValue: T;
    procedure SetValue(Value: T);
  end;

constructor Box<T>.Create(Value: T);
begin
  FValue := Value;
end;

function Box<T>.GetValue: T;
begin
  Result := FValue;
end;

procedure Box<T>.SetValue(Value: T);
begin
  FValue := Value;
end;

var
  IntBox: Box<Integer>;
  StrBox: Box<String>;
begin
  IntBox := Box<Integer>.Create(42);
  try
    Writeln('Integer box contains: ', IntBox.GetValue);
  finally
    IntBox.Free;
  end;

  StrBox := Box<String>.Create('Hello');
  try
    Writeln('String box contains: ', StrBox.GetValue);
  finally
    StrBox.Free;
  end;
end.

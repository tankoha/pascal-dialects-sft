program FunctionalExample;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  IFoo = interface
    function GetValue: Integer;
  end;

  TFoo = class(TInterfacedObject, IFoo)
  public
    function GetValue: Integer;
  end;

procedure DoSomething;
var
  Foo: IFoo;
begin
  Foo := TFoo.Create;
  Writeln('Result: ', Foo.GetValue);
end;

{ TFoo }

function TFoo.GetValue: Integer;
begin
  Result := 42;
end;

begin
  DoSomething;
end.

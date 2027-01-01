program GenericExceptionHandler;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes;

type
  IHandler<T> = interface
    procedure Handle(const Value: T);
  end;

  EInvalidValue = class(Exception)
  public
    constructor Create(const AValue: Integer);
  end;

  PositiveIntegerHandler = class(TInterfacedObject, IHandler<Integer>)
  public
    procedure Handle(const Value: Integer);
  end;

{ EInvalidValue }

constructor EInvalidValue.Create(const AValue: Integer);
begin
  inherited Create('Invalid value: ' + IntToStr(AValue));
end;

{ PositiveIntegerHandler }

procedure PositiveIntegerHandler.Handle(const Value: Integer);
begin
  if Value <= 0 then
    raise EInvalidValue.Create(Value);
  Writeln('Valid positive integer: ', Value);
end;

var
  Handler: IHandler<Integer>;
begin
  Handler := PositiveIntegerHandler.Create;
  try
    try
      Handler.Handle(2);
      Handler.Handle(-3);
    except
      on E: EInvalidValue do
        Writeln('Exception: ', E.Message);
    end;
  finally
    Handler := nil;
  end;
end.

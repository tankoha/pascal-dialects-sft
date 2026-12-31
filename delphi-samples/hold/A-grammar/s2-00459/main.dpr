program TestExceptionHandler;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, ExceptionHandler;

type
  TExceptionDemo = class(TInterfacedObject, IExceptionDemo)
  public
    procedure RaiseException;
    procedure CatchException;
  end;

var
  Demo: IExceptionDemo;
begin
  Demo := TExceptionDemo.Create;
  try
    Demo.CatchException;
  finally
    Demo := nil;
  end;
end.

unit ErrorHandling;

interface

uses
  System.SysUtils;

type
  IErrorHandler = interface
    procedure HandleError(const Message: string);
  end;

  LogErrorHandler = class(TInterfacedObject, IErrorHandler)
  public
    procedure HandleError(const Message: string);
  end;

  TProc<T> = reference to procedure(out Result: T);

  SafeOperation<T> = class
  private
    FHandler: IErrorHandler;
  public
    constructor Create(AHandler: IErrorHandler);
    procedure Execute(const Operation: TProc<T>);
  end;

implementation

{ LogErrorHandler }

procedure LogErrorHandler.HandleError(const Message: string);
begin
  WriteLn('Error: ', Message);
end;

{ SafeOperation<T> }

constructor SafeOperation<T>.Create(AHandler: IErrorHandler);
begin
  FHandler := AHandler;
end;

procedure SafeOperation<T>.Execute(const Operation: TProc<T>);
var
  Result: T;
begin
  try
    Operation(Result);
    WriteLn('Result: ', Result);
  except
    on E: Exception do
      FHandler.HandleError(E.Message);
  end;
end;

end.

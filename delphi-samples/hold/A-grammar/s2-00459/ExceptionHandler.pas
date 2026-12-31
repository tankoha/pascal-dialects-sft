unit ExceptionHandler;

interface

uses
  System.SysUtils;

type
  IExceptionDemo = interface
    ['{00000000-0000-0000-0000-000000000001}']
    procedure RaiseException;
    procedure CatchException;
  end;

implementation

{ TExceptionDemo }

type
  TExceptionDemo = class(TInterfacedObject, IExceptionDemo)
  public
    procedure RaiseException;
    procedure CatchException;
  end;

procedure TExceptionDemo.RaiseException;
begin
  raise Exception.Create('Exception occurred!');
end;

procedure TExceptionDemo.CatchException;
begin
  try
    RaiseException;
  except
    on E: Exception do
      Writeln('Caught exception: ', E.Message);
  end;
end;

end.

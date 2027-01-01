program ExceptionHandlingWithInterface;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes;

type
  IProcessable = interface
    ['{5B86B092-1234-4567-89AB-CDEF01234567}']
    procedure Process;
  end;

  WorkerException = class(Exception)
  end;

  Worker = class(TInterfacedObject, IProcessable)
  public
    procedure Process;
  end;

procedure Worker.Process;
begin
  raise WorkerException.Create('Worker failed to process');
end;

var
  workerImpl: Worker;
begin
  workerImpl := Worker.Create;
  try
    try
      workerImpl.Process;
    except
      on E: Exception do
        Writeln('Exception caught: ', E.Message);
    end;
  finally
    workerImpl.Free;
  end;
end.

program InterfaceWithException;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes;

type
  IWorker = interface
    procedure DoWork;
  end;

  TWorker = class(TInterfacedObject, IWorker)
  public
    procedure DoWork;
  end;

procedure TWorker.DoWork;
var
  i: Integer;
begin
  try
    for i := 1 to 3 do
    begin
      Writeln('Working on item ', i);
      if i = 2 then
        raise Exception.Create('Something went wrong!');
    end;
  except
    on E: Exception do
    begin
      Writeln('Error: ', E.Message);
    end;
  end;
end;

var
  Worker: IWorker;
begin
  Worker := TWorker.Create;
  try
    Worker.DoWork;
  finally
    Worker := nil;
  end;
end.

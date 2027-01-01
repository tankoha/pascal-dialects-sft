program CustomException;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  MyException = class(Exception)
  end;

  IProcessor = interface
    procedure Process;
  end;

  TProcessor = class(TInterfacedObject, IProcessor)
  public
    procedure Process;
  end;

{ TProcessor }

procedure TProcessor.Process;
begin
  raise MyException.Create('An error occurred during processing');
end;

var
  Processor: IProcessor;
begin
  Processor := TProcessor.Create;
  try
    try
      Processor.Process;
      Writeln('Success');
    except
      on E: MyException do
        Writeln('Exception message: ', E.Message);
    end;
  finally
    Processor := nil;
  end;
end.

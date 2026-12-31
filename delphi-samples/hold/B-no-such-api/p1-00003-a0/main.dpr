program InterfaceProcessor;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  IProcessor = interface
    procedure Process(Value: Integer);
  end;

  DataProcessor = class(TInterfacedObject, IProcessor)
  private
    FProcess: TProc<Integer>;
  public
    procedure Process(Value: Integer);
    property OnProcess: TProc<Integer> read FProcess write FProcess;
  end;

{ DataProcessor }

procedure DataProcessor.Process(Value: Integer);
begin
  if Assigned(FProcess) then
    FProcess(Value);
end;

var
  processor: IProcessor;
begin
  processor := DataProcessor.Create;
  try
    processor.OnProcess := procedure(Value: Integer)
      begin
        Writeln(Value * 2);
      end;

    processor.Process(1);
    processor.Process(2);
    processor.Process(3);
  finally
    processor := nil;
  end;
end.

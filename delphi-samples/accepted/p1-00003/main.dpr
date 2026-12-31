program InterfaceProcessor;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TIntProc = reference to procedure(Value: Integer);

  IProcessor = interface
    procedure Process(Value: Integer);
    function GetOnProcess: TIntProc;
    procedure SetOnProcess(Value: TIntProc);
    property OnProcess: TIntProc read GetOnProcess write SetOnProcess;
  end;

  DataProcessor = class(TInterfacedObject, IProcessor)
  private
    FProcess: TIntProc;
    function GetOnProcess: TIntProc;
    procedure SetOnProcess(Value: TIntProc);
  public
    procedure Process(Value: Integer);
  end;

{ DataProcessor }

function DataProcessor.GetOnProcess: TIntProc;
begin
  Result := FProcess;
end;

procedure DataProcessor.SetOnProcess(Value: TIntProc);
begin
  FProcess := Value;
end;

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

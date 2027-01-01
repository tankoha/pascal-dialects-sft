program SimulationTest;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, SimulationUnit;

type
  TStartEvent = class(TInterfacedObject, IEvent)
  public
    function GetMessage: string;
  end;

  TEndEvent = class(TInterfacedObject, IEvent)
  public
    function GetMessage: string;
  end;

{ TStartEvent }

function TStartEvent.GetMessage: string;
begin
  Result := 'Simulation started';
end;

{ TEndEvent }

function TEndEvent.GetMessage: string;
begin
  Result := 'Simulation ended';
end;

var
  Sim: TSimulation;
begin
  Sim := TSimulation.Create;
  try
    Sim.AddEvent(TStartEvent.Create);
    Sim.AddEvent(TEndEvent.Create);

    Sim.Run(
      procedure(const Event: IEvent)
      begin
        Writeln(Event.GetMessage);
      end
    );
  finally
    Sim.Free;
  end;
end.

unit SimulationUnit;

interface

uses
  System.SysUtils, System.Classes, System.Generics.Collections;

type
  IEvent = interface
    function GetMessage: string;
  end;

  TEventHandler = reference to procedure(const Event: IEvent);

  TSimulation = class
  private
    FEvents: TList<IEvent>;
  public
    constructor Create;
    destructor Destroy; override;
    procedure AddEvent(const Event: IEvent);
    procedure Run(const EventHandler: TEventHandler);
  end;

implementation

{ TSimulation }

constructor TSimulation.Create;
begin
  FEvents := TList<IEvent>.Create;
end;

destructor TSimulation.Destroy;
begin
  FEvents.Free;
  inherited;
end;

procedure TSimulation.AddEvent(const Event: IEvent);
begin
  FEvents.Add(Event);
end;

procedure TSimulation.Run(const EventHandler: TEventHandler);
var
  Event: IEvent;
begin
  for Event in FEvents do
    EventHandler(Event);
end;

end.

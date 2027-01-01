unit QueueSimulator;

interface

uses
  System.Generics.Collections;

type
  TQueueSimulator<T> = class
  private
    FQueue: TList<T>;
    FCapacity: Integer;
  public
    constructor Create(Capacity: Integer);
    procedure Enqueue(Item: T);
    function Dequeue: T;
    function Size: Integer;
    destructor Destroy; override;
  end;

implementation

{ TQueueSimulator<T> }

constructor TQueueSimulator<T>.Create(Capacity: Integer);
begin
  FQueue := TList<T>.Create;
  FCapacity := Capacity;
end;

procedure TQueueSimulator<T>.Enqueue(Item: T);
begin
  if Size < FCapacity then
    FQueue.Add(Item);
end;

function TQueueSimulator<T>.Dequeue: T;
begin
  if Size > 0 then
  begin
    Result := FQueue[0];
    FQueue.Delete(0);
  end
  else
    Result := default(T);
end;

function TQueueSimulator<T>.Size: Integer;
begin
  Result := FQueue.Count;
end;

destructor TQueueSimulator<T>.Destroy;
begin
  FQueue.Free;
  inherited;
end;

end.

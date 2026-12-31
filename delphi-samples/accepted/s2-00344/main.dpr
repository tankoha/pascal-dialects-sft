program QueueDemo;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Collections;

type
  TQueue = class
  private
    FItems: TList<string>;
  public
    constructor Create;
    destructor Destroy; override;
    procedure Enqueue(const Value: string);
    function Dequeue: string;
    procedure PrintQueue;
  end;

{ TQueue }

constructor TQueue.Create;
begin
  FItems := TList<string>.Create;
end;

destructor TQueue.Destroy;
begin
  FItems.Free;
  inherited;
end;

procedure TQueue.Enqueue(const Value: string);
begin
  FItems.Add(Value);
end;

function TQueue.Dequeue: string;
begin
  if FItems.Count = 0 then
    raise Exception.Create('Queue is empty');
  Result := FItems[0];
  FItems.Delete(0);
end;

procedure TQueue.PrintQueue;
var
  I: Integer;
begin
  Write('Queue: ');
  for I := 0 to FItems.Count - 1 do
  begin
    if I > 0 then
      Write(', ');
    Write(FItems[I]);
  end;
  Writeln;
end;

var
  Queue: TQueue;
begin
  Queue := TQueue.Create;
  try
    Queue.Enqueue('First');
    Queue.PrintQueue;
    Queue.Enqueue('Second');
    Queue.PrintQueue;
    Queue.Enqueue('Third');
    Queue.PrintQueue;
    Writeln('Dequeued: ', Queue.Dequeue);
    Queue.PrintQueue;
    Writeln('Dequeued: ', Queue.Dequeue);
    Queue.PrintQueue;
  finally
    Queue.Free;
  end;
end.

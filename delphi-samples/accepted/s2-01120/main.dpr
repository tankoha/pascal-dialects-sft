program QueueSimulatorTest;

{$APPTYPE CONSOLE}

uses
  QueueSimulator;

var
  Queue: TQueueSimulator<Integer>;
begin
  Queue := TQueueSimulator<Integer>.Create(3);
  try
    Queue.Enqueue(1);
    Writeln('Queue size: ', Queue.Size);
    Queue.Enqueue(2);
    Writeln('Queue size: ', Queue.Size);
    Queue.Enqueue(3);
    Writeln('Queue size: ', Queue.Size);
    Queue.Dequeue;
    Writeln('Queue size: ', Queue.Size);
    Queue.Enqueue(4);
    Writeln('Queue size: ', Queue.Size);
  finally
    Queue.Free;
  end;
end.

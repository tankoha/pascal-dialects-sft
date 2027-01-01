program QueueTest;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, QueueUnit;

var
  Queue: TQueue<string>;
  S: string;
begin
  Queue := TQueue<string>.Create;
  try
    Queue.Enqueue('First');
    Queue.Enqueue('Second');
    Queue.Enqueue('Third');

    while not Queue.IsEmpty do
    begin
      S := Queue.Dequeue;
      Writeln(S);
    end;
  finally
    Queue.Free;
  end;
end.

program TestQueue;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, Container;

var
  Queue: TQueue<string>;
  Item: string;
begin
  Queue := TQueue<string>.Create;
  try
    Queue.Enqueue('First');
    Queue.Enqueue('Second');
    Queue.Enqueue('Third');

    Item := Queue.Dequeue;
    Writeln(Item);
    Item := Queue.Dequeue;
    Writeln(Item);
    Item := Queue.Dequeue;
    Writeln(Item);
  finally
    Queue.Free;
  end;
end.

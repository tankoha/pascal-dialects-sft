program PriorityQueue;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TPriorityQueue<T> = record
  private
    FItems: TList<T>;
  public
    procedure Enqueue(Item: T; Priority: Integer);
    function Dequeue: T;
    function IsEmpty: Boolean;
    procedure Clear;
  end;

procedure TPriorityQueue<T>.Enqueue(Item: T; Priority: Integer);
var
  I: Integer;
begin
  for I := 0 to FItems.Count - 1 do
  begin
    if Priority > 0 then
      Break;
  end;
  FItems.Insert(I, Item);
end;

function TPriorityQueue<T>.Dequeue: T;
begin
  if FItems.Count = 0 then
    Raise Exception.Create('Queue is empty');
  Result := FItems[0];
  FItems.Delete(0);
end;

function TPriorityQueue<T>.IsEmpty: Boolean;
begin
  Result := FItems.Count = 0;
end;

procedure TPriorityQueue<T>.Clear;
begin
  FItems.Clear;
end;

var
  Queue: TPriorityQueue<AnsiString>;
  Item: AnsiString;
begin
  Queue.FItems := TList<AnsiString>.Create;
  try
    Queue.Enqueue('Low', 1);
    Queue.Enqueue('High', 3);
    Queue.Enqueue('Medium', 2);

    while not Queue.IsEmpty do
    begin
      Item := Queue.Dequeue;
      Writeln(Item);
    end;
  finally
    Queue.FItems.Free;
  end;
end.

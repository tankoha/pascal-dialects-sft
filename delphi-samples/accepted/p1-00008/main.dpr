program PriorityQueueDemo;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TElement = record
    Value: string;
    Priority: Integer;
  end;

  TComparer = reference to function(const A, B: TElement): Integer;

  PriorityQueue = class
  private
    FItems: TList<TElement>;
    FComparer: TComparer;
  public
    constructor Create;
    destructor Destroy; override;
    procedure Add(const Value: string; Priority: Integer);
    function RemoveHighest: string;
  end;

{ PriorityQueue }

constructor PriorityQueue.Create;
begin
  FItems := TList<TElement>.Create;
  FComparer := function(const A, B: TElement): Integer
    begin
      Result := A.Priority - B.Priority;
    end;
end;

destructor PriorityQueue.Destroy;
begin
  FItems.Free;
  inherited;
end;

procedure PriorityQueue.Add(const Value: string; Priority: Integer);
var
  NewItem: TElement;
  Index: Integer;
begin
  NewItem.Value := Value;
  NewItem.Priority := Priority;
  Index := FItems.Count;
  while Index > 0 do
  begin
    if FComparer(NewItem, FItems[Index - 1]) > 0 then
      Break;
    Dec(Index);
  end;
  FItems.Insert(Index, NewItem);
end;

function PriorityQueue.RemoveHighest: string;
begin
  if FItems.Count > 0 then
  begin
    Result := FItems[0].Value;
    FItems.Delete(0);
  end
  else
    Result := '';
end;

var
  Queue: PriorityQueue;
begin
  Queue := PriorityQueue.Create;
  try
    Queue.Add('High', 2);
    Queue.Add('Low', 1);
    Queue.Add('Highest', 3);
    Writeln(Queue.RemoveHighest);
    Writeln(Queue.RemoveHighest);
    Writeln(Queue.RemoveHighest);
  finally
    Queue.Free;
  end;
end.

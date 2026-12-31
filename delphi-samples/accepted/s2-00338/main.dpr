program QueueSimulation;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Collections;

type
  TCustomer = class
  public
    Name: string;
    constructor Create(Name: string);
    procedure Print;
  end;

  TQueue = class
  private
    FItems: TList<TCustomer>;
  public
    constructor Create;
    destructor Destroy; override;
    procedure Enqueue(Customer: TCustomer);
    function Dequeue: TCustomer;
    function IsEmpty: Boolean;
    procedure PrintQueue;
  end;

{ TCustomer }

constructor TCustomer.Create(Name: string);
begin
  inherited Create;
  Self.Name := Name;
end;

procedure TCustomer.Print;
begin
  WriteLn('Customer: ', Name);
end;

{ TQueue }

constructor TQueue.Create;
begin
  inherited Create;
  FItems := TList<TCustomer>.Create;
end;

destructor TQueue.Destroy;
begin
  FItems.Free;
  inherited Destroy;
end;

procedure TQueue.Enqueue(Customer: TCustomer);
begin
  FItems.Add(Customer);
end;

function TQueue.Dequeue: TCustomer;
begin
  if IsEmpty then
    Result := nil
  else
    Result := FItems[0];
    FItems.Delete(0);
end;

function TQueue.IsEmpty: Boolean;
begin
  Result := FItems.Count = 0;
end;

procedure TQueue.PrintQueue;
begin
  for var C in FItems do
    C.Print;
end;

var
  Queue: TQueue;
  Cust1, Cust2, Cust3: TCustomer;
begin
  Queue := TQueue.Create;
  try
    Cust1 := TCustomer.Create('Alice');
    Cust2 := TCustomer.Create('Bob');
    Cust3 := TCustomer.Create('Charlie');

    Queue.Enqueue(Cust1);
    Queue.Enqueue(Cust2);
    Queue.Enqueue(Cust3);

    Writeln('Queue before serving:');
    Queue.PrintQueue;

    Writeln('Serving...');
    while not Queue.IsEmpty do
    begin
      var C := Queue.Dequeue;
      try
        C.Print;
      finally
        C.Free;
      end;
    end;
  finally
    Queue.Free;
  end;
end.

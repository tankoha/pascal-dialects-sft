program QueueSimulation;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Collections;

type
  TCustomer = record
    Name: string;
    ServiceTime: Integer;
  end;

  TQueueProcessor = class
  private
    FCurrentTime: Integer;
  public
    procedure ProcessCustomer(const Customer: TCustomer);
    property CurrentTime: Integer read FCurrentTime;
  end;

procedure TQueueProcessor.ProcessCustomer(const Customer: TCustomer);
begin
  FCurrentTime := FCurrentTime + Customer.ServiceTime;
  Writeln('Time ', FCurrentTime, ': Serving customer ', Customer.Name);
end;

var
  Customers: TList<TCustomer>;
  Processor: TQueueProcessor;
  Customer: TCustomer;
begin
  Customers := TList<TCustomer>.Create;
  try
    // Customer data (name, service_time in minutes)
    Customer.Name := 'Alice'; Customer.ServiceTime := 5; Customers.Add(Customer);
    Customer.Name := 'Bob'; Customer.ServiceTime := 3; Customers.Add(Customer);
    Customer.Name := 'Charlie'; Customer.ServiceTime := 4; Customers.Add(Customer);
    Customer.Name := 'David'; Customer.ServiceTime := 2; Customers.Add(Customer);
    Customer.Name := 'Eve'; Customer.ServiceTime := 6; Customers.Add(Customer);

    Processor := TQueueProcessor.Create;
    try
      for var i := 0 to Customers.Count - 1 do
        Processor.ProcessCustomer(Customers[i]);
      Writeln('Total time: ', Processor.CurrentTime, ' minutes');
    finally
      Processor.Free;
    end;
  finally
    Customers.Free;
  end;
end.

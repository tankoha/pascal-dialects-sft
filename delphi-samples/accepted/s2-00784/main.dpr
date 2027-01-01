program BankQueue;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TCustomer = record
    Name: string;
    Time: Integer;
  end;

var
  Customers: TList<TCustomer>;
  Customer: TCustomer;
begin
  Customers := TList<TCustomer>.Create;
  try
    // Customer data
    Customer.Name := 'Alice'; Customer.Time := 5; Customers.Add(Customer);
    Customer.Name := 'Bob'; Customer.Time := 3; Customers.Add(Customer);

    for var i := 0 to Customers.Count - 1 do
    begin
      Customer := Customers[i];
      while Customer.Time > 0 do
      begin
        WriteLn(Customer.Name, ' ', Customer.Time);
        Customer.Time := Customer.Time - 1;
      end;
    end;
  finally
    Customers.Free;
  end;
end.

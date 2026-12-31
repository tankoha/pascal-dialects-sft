program GenericRecordExample;
{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TGenericRecord<T> = record
    Value: T;
    Count: T;
  end;

var
  recordInstance: TGenericRecord<Integer>;
begin
  recordInstance.Value := 10;
  recordInstance.Count := 5;
  Writeln('Value: ', recordInstance.Value);
  Writeln('Count: ', recordInstance.Count);
end.

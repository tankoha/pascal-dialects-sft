program GenericProcessors;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Collections;

type
  IProcessor<T> = interface
    function Process(const Value: T): T;
  end;

  StringProcessor = class(TInterfacedObject, IProcessor<string>)
  public
    function Process(const Value: string): string;
  end;

  IntProcessor = class(TInterfacedObject, IProcessor<Integer>)
  public
    function Process(const Value: Integer): Integer;
  end;

{ StringProcessor }

function StringProcessor.Process(const Value: string): string;
begin
  Result := Value.ToUpper;
end;

{ IntProcessor }

function IntProcessor.Process(const Value: Integer): Integer;
begin
  Result := Value * 2;
end;

var
  processors: TList<IProcessor<string>>;
  processor: IProcessor<string>;
begin
  processors := TList<IProcessor<string>>.Create;
  try
    processors.Add(StringProcessor.Create as IProcessor<string>);
    processors.Add(IntProcessor.Create as IProcessor<string>);

    for var i := 0 to processors.Count - 1 do
    begin
      processor := processors[i];
      try
        if i = 0 then
          Writeln(processor.Process('hello'))
        else
          Writeln(processor.Process(5));
      finally
        processor := nil;
      end;
    end;
  finally
    processors.Free;
  end;
end.

unit Functional;

interface

uses
  System.SysUtils, System.Generics.Collections, System.Classes;

type
  TIntProc = reference to procedure(Value: Integer);
  TIntIntFunc = reference to function(A, B: Integer): Integer;

  IProcessor = interface
    function Process(const Values: array of Integer; const Processor: TIntProc; const Combiner: TIntIntFunc): Integer;
  end;

  TProcessor = class(TInterfacedObject, IProcessor)
  public
    function Process(const Values: array of Integer; const Processor: TIntProc; const Combiner: TIntIntFunc): Integer;
  end;

implementation

function TProcessor.Process(const Values: array of Integer; const Processor: TIntProc; const Combiner: TIntIntFunc): Integer;
var
  Total: Integer;
  Value: Integer;
begin
  Total := 0;
  for Value in Values do
  begin
    Processor(Value);
    Total := Combiner(Total, Value);
  end;
  Result := Total;
end;

end.

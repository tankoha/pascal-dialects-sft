program Pipeline;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TIntFunc = reference to procedure(var V: Integer);

  TPipeline = class
  private
    FSteps: array of TIntFunc;
  public
    procedure AddStep(const Step: TIntFunc);
    function Run(Value: Integer): Integer;
  end;

{ TPipeline }

procedure TPipeline.AddStep(const Step: TIntFunc);
begin
  SetLength(FSteps, Length(FSteps) + 1);
  FSteps[High(FSteps)] := Step;
end;

function TPipeline.Run(Value: Integer): Integer;
var
  Current: Integer;
begin
  Current := Value;
  for var Step in FSteps do
    Step(Current);
  Result := Current;
end;

var
  Pipeline: TPipeline;
  Inputs: array[0..2] of Integer;
begin
  Pipeline := TPipeline.Create;
  try
    Pipeline.AddStep(procedure(var V: Integer) begin V := V + 3; end);
    Pipeline.AddStep(procedure(var V: Integer) begin V := V * 2; end);
    Pipeline.AddStep(procedure(var V: Integer) begin V := V - 1; end);

    Inputs[0] := 1; Inputs[1] := 5; Inputs[2] := 10;
    for var I in Inputs do
      Writeln(I, ' -> ', Pipeline.Run(I));
  finally
    Pipeline.Free;
  end;
end.

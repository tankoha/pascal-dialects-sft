program PipelineExample;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TStep = reference to function(X: Integer): Integer;

  TPipeline = class
  private
    FSteps: TList<TStep>;
  public
    constructor Create;
    destructor Destroy; override;
    procedure AddStep(const Step: TStep);
    function Run(X: Integer): Integer;
  end;

{ TPipeline }

constructor TPipeline.Create;
begin
  FSteps := TList<TStep>.Create;
end;

destructor TPipeline.Destroy;
begin
  FSteps.Free;
  inherited;
end;

procedure TPipeline.AddStep(const Step: TStep);
begin
  FSteps.Add(Step);
end;

function TPipeline.Run(X: Integer): Integer;
var
  I: Integer;
begin
  Result := X;
  for I := 0 to FSteps.Count - 1 do
    Result := FSteps[I](Result);
end;

var
  Pipeline: TPipeline;
begin
  Pipeline := TPipeline.Create;
  try
    Pipeline.AddStep(function(X: Integer): Integer begin Result := X + 3; end);
    Pipeline.AddStep(function(X: Integer): Integer begin Result := X * 2; end);
    Pipeline.AddStep(function(X: Integer): Integer begin Result := X - 1; end);

    Writeln('1 -> ', Pipeline.Run(1));
    Writeln('5 -> ', Pipeline.Run(5));
    Writeln('10 -> ', Pipeline.Run(10));
  finally
    Pipeline.Free;
  end;
end.

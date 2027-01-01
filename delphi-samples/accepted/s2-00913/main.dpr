program CalculateAverage;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  Values = class
  private
    FData: TList<Double>;
  public
    constructor Create;
    destructor Destroy; override;
    procedure Add(Value: Double);
    function CalculateAverage: Double;
  end;

{ Values }

constructor Values.Create;
begin
  FData := TList<Double>.Create;
end;

destructor Values.Destroy;
begin
  FData.Free;
  inherited;
end;

procedure Values.Add(Value: Double);
begin
  FData.Add(Value);
end;

function Values.CalculateAverage: Double;
var
  Sum: Double;
begin
  Sum := 0;
  for var i := 0 to FData.Count - 1 do
    Sum := Sum + FData[i];
  Result := Sum / FData.Count;
end;

var
  data: Values;
begin
  data := Values.Create;
  try
    data.Add(10.5);
    data.Add(20.3);
    data.Add(30.2);
    data.Add(40.0);
    Writeln(Format('%.2f', [data.CalculateAverage]));
  finally
    data.Free;
  end;
end.

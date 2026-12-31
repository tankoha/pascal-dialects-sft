program NumberFilter;
{$APPTYPE CONSOLE}
uses
  System.SysUtils, System.Generics.Collections;
type
  TPredicate = reference to function(Value: Integer): Boolean;
  TFoldFunction = reference to function(Accumulator, Value: Integer): Integer;
  TNumbers = class
  private
    FItems: TList<Integer>;
  public
    constructor Create;
    destructor Destroy; override;
    procedure Add(Value: Integer);
    function CountIf(const Test: TPredicate): Integer;
    function Fold(Initial: Integer; const FoldFunc: TFoldFunction): Integer;
  end;

constructor TNumbers.Create;
begin
  inherited Create;
  FItems := TList<Integer>.Create;
end;

destructor TNumbers.Destroy;
begin
  FItems.Free;
  inherited Destroy;
end;

procedure TNumbers.Add(Value: Integer);
begin
  FItems.Add(Value);
end;

function TNumbers.CountIf(const Test: TPredicate): Integer;
var
  I: Integer;
begin
  Result := 0;
  for I := 0 to FItems.Count - 1 do
    if Test(FItems[I]) then
      Inc(Result);
end;

function TNumbers.Fold(Initial: Integer; const FoldFunc: TFoldFunction): Integer;
var
  I: Integer;
  Accumulator: Integer;
begin
  Accumulator := Initial;
  for I := 0 to FItems.Count - 1 do
    Accumulator := FoldFunc(Accumulator, FItems[I]);
  Result := Accumulator;
end;

var
  Numbers: TNumbers;
begin
  Numbers := TNumbers.Create;
  try
    Numbers.Add(4);
    Numbers.Add(7);
    Numbers.Add(10);
    WriteLn('Over 5: ', Numbers.CountIf(function(Value: Integer): Boolean begin Result := Value > 5; end));
    WriteLn('Sum: ', Numbers.Fold(0, function(Accumulator, Value: Integer): Integer begin Result := Accumulator + Value; end));
    WriteLn('Product: ', Numbers.Fold(1, function(Accumulator, Value: Integer): Integer begin Result := Accumulator * Value; end));
  finally
    Numbers.Free;
  end;
end.

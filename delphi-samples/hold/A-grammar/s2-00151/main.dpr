program FrequencyCounter;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TFrequencyCounter<T> = class
  private
    FItems: TList<T>;
    FFrequencies: TList<Integer>;
    FToString: function(const V: T): string;
  public
    constructor Create(ToString: function(const V: T): string);
    destructor Destroy; override;
    procedure Add(Item: T);
    procedure PrintFrequencies;
  end;

{ TFrequencyCounter<T> }

constructor TFrequencyCounter<T>.Create(ToString: function(const V: T): string);
begin
  FToString := ToString;
  FItems := TList<T>.Create;
  FFrequencies := TList<Integer>.Create;
end;

destructor TFrequencyCounter<T>.Destroy;
begin
  FItems.Free;
  FFrequencies.Free;
  inherited;
end;

procedure TFrequencyCounter<T>.Add(Item: T);
var
  Index: Integer;
begin
  Index := FItems.IndexOf(Item);
  if Index >= 0 then
    FFrequencies[Index] := FFrequencies[Index] + 1
  else
  begin
    FItems.Add(Item);
    FFrequencies.Add(1);
  end;
end;

procedure TFrequencyCounter<T>.PrintFrequencies;
var
  I: Integer;
begin
  for I := 0 to FItems.Count - 1 do
    Writeln(FToString(FItems[I]), ': ', FFrequencies[I]);
end;

var
  Counter: TFrequencyCounter<Integer>;
begin
  Counter := TFrequencyCounter<Integer>.Create(
    function(const V: Integer): string
    begin
      Result := IntToStr(V);
    end
  );
  try
    Counter.Add(1);
    Counter.Add(2);
    Counter.Add(1);
    Counter.Add(3);
    Counter.Add(2);
    Counter.Add(1);

    Counter.PrintFrequencies;
  finally
    Counter.Free;
  end;
end.

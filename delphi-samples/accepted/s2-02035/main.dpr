program IntegerSetTest;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TIntegerSet = class
  private
    FElements: TList<Integer>;
  public
    constructor Create;
    destructor Destroy; override;
    procedure Add(Value: Integer);
    procedure Remove(Value: Integer);
    function Contains(Value: Integer): Boolean;
    function Count: Integer;
    procedure Print;
    function IsEven: Boolean;
  end;

{ TIntegerSet }

constructor TIntegerSet.Create;
begin
  FElements := TList<Integer>.Create;
end;

destructor TIntegerSet.Destroy;
begin
  FElements.Free;
  inherited;
end;

procedure TIntegerSet.Add(Value: Integer);
begin
  if not FElements.Contains(Value) then
    FElements.Add(Value);
end;

procedure TIntegerSet.Remove(Value: Integer);
begin
  FElements.Remove(Value);
end;

function TIntegerSet.Contains(Value: Integer): Boolean;
begin
  Result := FElements.Contains(Value);
end;

function TIntegerSet.Count: Integer;
begin
  Result := FElements.Count;
end;

procedure TIntegerSet.Print;
begin
  Write('{');
  for var I := 0 to FElements.Count - 1 do
  begin
    if I > 0 then
      Write(', ');
    Write(FElements[I]);
  end;
  WriteLn('}');
end;

function TIntegerSet.IsEven: Boolean;
begin
  for var Value in FElements do
  begin
    if Value mod 2 <> 0 then
    begin
      Result := False;
      Exit;
    end;
  end;
  Result := True;
end;

var
  Set1, Set2: TIntegerSet;
begin
  Set1 := TIntegerSet.Create;
  try
    Set1.Add(2);
    Set1.Add(4);
    Set1.Add(6);
    Writeln('Set1:');
    Set1.Print;
    Writeln('All even? ', BoolToStr(Set1.IsEven, True));

    Set2 := TIntegerSet.Create;
    try
      Set2.Add(1);
      Set2.Add(3);
      Set2.Add(5);
      Writeln('Set2:');
      Set2.Print;
      Writeln('All even? ', BoolToStr(Set2.IsEven, True));
    finally
      Set2.Free;
    end;
  finally
    Set1.Free;
  end;
end.

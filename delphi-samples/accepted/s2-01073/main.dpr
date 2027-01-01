program StackDemo;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  EStackEmpty = class(Exception);

  Stack<T> = class
  private
    FItems: array of T;
    FCount: Integer;
  public
    constructor Create;
    destructor Destroy; override;
    procedure Push(Item: T);
    function Pop: T;
  end;

{ Stack<T> }

constructor Stack<T>.Create;
begin
  inherited;
  FCount := 0;
end;

destructor Stack<T>.Destroy;
begin
  SetLength(FItems, 0);
  inherited;
end;

procedure Stack<T>.Push(Item: T);
begin
  SetLength(FItems, FCount + 1);
  FItems[FCount] := Item;
  Inc(FCount);
end;

function Stack<T>.Pop: T;
begin
  if FCount = 0 then
    raise EStackEmpty.Create('Stack is empty');
  Dec(FCount);
  Result := FItems[FCount];
end;

var
  S: Stack<Integer>;
  Value: Integer;
begin
  S := Stack<Integer>.Create;
  try
    S.Push(10);
    S.Push(20);
    S.Push(30);

    try
      Value := S.Pop;
      Writeln(Value);
      Value := S.Pop;
      Writeln(Value);
      Value := S.Pop;
      Writeln(Value);
      Value := S.Pop;
      Writeln(Value);
    except
      on E: EStackEmpty do
        Writeln('Error: ', E.Message);
    end;
  finally
    S.Free;
  end;
end.

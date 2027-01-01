program StackExample;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Collections;

type
  TStringStack = class
  private
    FItems: TList<string>;
  public
    constructor Create;
    destructor Destroy; override;
    procedure Push(const Item: string);
    function Pop: string;
    function IsEmpty: Boolean;
    function ToString: string;
  end;

{ TStringStack }

constructor TStringStack.Create;
begin
  FItems := TList<string>.Create;
end;

destructor TStringStack.Destroy;
begin
  FItems.Free;
  inherited;
end;

procedure TStringStack.Push(const Item: string);
begin
  FItems.Add(Item);
end;

function TStringStack.Pop: string;
begin
  if IsEmpty then
    raise Exception.Create('Stack is empty');
  Result := FItems[FItems.Count - 1];
  FItems.Delete(FItems.Count - 1);
end;

function TStringStack.IsEmpty: Boolean;
begin
  Result := FItems.Count = 0;
end;

function TStringStack.ToString: string;
var
  Items: array of string;
  I: Integer;
begin
  SetLength(Items, FItems.Count);
  for I := 0 to FItems.Count - 1 do
    Items[I] := FItems[I];
  Result := String.Join(',', Items);
end;

begin
  var Stack := TStringStack.Create;
  try
    Stack.Push('apple');
    Stack.Push('banana');
    Stack.Push('cherry');
    WriteLn(Stack.ToString);
    while not Stack.IsEmpty do
      WriteLn(Stack.Pop);
  finally
    Stack.Free;
  end;
end.

unit StringStackUnit;

interface

uses
  System.SysUtils, System.Generics.Collections;

type
  TStringStack = class
  private
    FItems: TList<string>;
  public
    constructor Create;
    destructor Destroy; override;
    procedure Push(const Value: string);
    function Pop: string;
    function Peek: string;
    function IsEmpty: Boolean;
    class function Split(const Input: string; const Delimiter: string): TStringStack;
  end;

implementation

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

procedure TStringStack.Push(const Value: string);
begin
  FItems.Add(Value);
end;

function TStringStack.Pop: string;
begin
  if IsEmpty then
    raise Exception.Create('Stack is empty');
  Result := FItems[FItems.Count - 1];
  FItems.Delete(FItems.Count - 1);
end;

function TStringStack.Peek: string;
begin
  if IsEmpty then
    raise Exception.Create('Stack is empty');
  Result := FItems[FItems.Count - 1];
end;

function TStringStack.IsEmpty: Boolean;
begin
  Result := FItems.Count = 0;
end;

class function TStringStack.Split(const Input: string; const Delimiter: string): TStringStack;
var
  Stack: TStringStack;
  Parts: TArray<string>;
begin
  Parts := Input.Split([Delimiter]);
  Stack := TStringStack.Create;
  try
    for var Part in Parts do
      Stack.Push(Part);
    Result := Stack;
  except
    Stack.Free;
    raise;
  end;
end;

end.

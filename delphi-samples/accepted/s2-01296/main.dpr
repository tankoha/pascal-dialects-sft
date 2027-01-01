program Stack;
{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TStack = class
  private
    FItems: array of Integer;
    FTop: Integer;
  public
    procedure Push(Value: Integer);
    function Pop: Integer;
    function IsEmpty: Boolean;
  end;

procedure TStack.Push(Value: Integer);
begin
  if FTop = Length(FItems) then
    SetLength(FItems, Length(FItems) * 2);
  FItems[FTop] := Value;
  Inc(FTop);
end;

function TStack.Pop: Integer;
begin
  Dec(FTop);
  Result := FItems[FTop];
end;

function TStack.IsEmpty: Boolean;
begin
  Result := FTop = 0;
end;

var
  Stack: TStack;
  S: string;
begin
  Stack := TStack.Create;
  try
    SetLength(Stack.FItems, 4);
    while not Eof do
    begin
      ReadLn(S);
      if Pos('push', S) = 1 then
      begin
        Stack.Push(StrToInt(Copy(S, 6, MaxInt)));
      end
      else if S = 'pop' then
      begin
        Writeln(Stack.Pop);
      end;
    end;
  finally
    Stack.Free;
  end;
end.

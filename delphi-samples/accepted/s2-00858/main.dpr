program StackSimulation;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes;

type
  TStack = record
    Data: array of Integer;
    Top: Integer;
    procedure Push(Value: Integer);
    function Pop: Integer;
    function IsEmpty: Boolean;
  end;

procedure TStack.Push(Value: Integer);
begin
  if Top = Length(Data) then
    SetLength(Data, Length(Data) * 2 + 1);
  Data[Top] := Value;
  Inc(Top);
end;

function TStack.Pop: Integer;
begin
  Dec(Top);
  Result := Data[Top];
end;

function TStack.IsEmpty: Boolean;
begin
  Result := Top = 0;
end;

var
  Stack: TStack;
  I: Integer;
begin
  Stack.Top := 0;
  Stack.Push(10);
  Stack.Push(20);
  Stack.Push(30);

  while not Stack.IsEmpty do
  begin
    I := Stack.Pop;
    WriteLn(I);
  end;
end.

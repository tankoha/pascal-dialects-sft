unit Containers;

interface

uses
  System.SysUtils, System.TypInfo;

type
  TStackState = (ssEmpty, ssNotEmpty);

  TStack = record
    Data: array of Integer;
    Top: Integer;
    procedure Push(Value: Integer);
    function Pop: Integer;
    function State: TStackState;
  end;

implementation

procedure TStack.Push(Value: Integer);
begin
  SetLength(Data, Top + 2);
  Data[Top] := Value;
  Inc(Top);
end;

function TStack.Pop: Integer;
begin
  if State = ssEmpty then
    raise Exception.Create('Stack is empty');
  Dec(Top);
  Result := Data[Top];
end;

function TStack.State: TStackState;
begin
  if Top = 0 then
    Result := ssEmpty
  else
    Result := ssNotEmpty;
end;

end.

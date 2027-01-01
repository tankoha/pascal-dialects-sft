unit IntStack;

interface

uses
  System.SysUtils;

type
  TStackOp = (soPush, soPop, soEmpty);

  TIntStack = record
    Data: array[0..99] of Integer;
    Count: Integer;

    procedure Push(Value: Integer);
    function Pop: Integer;
    function IsEmpty: Boolean;
  end;

implementation

{ TIntStack }

procedure TIntStack.Push(Value: Integer);
begin
  if Count >= Length(Data) then
    raise Exception.Create('Stack overflow');
  Data[Count] := Value;
  Inc(Count);
end;

function TIntStack.Pop: Integer;
begin
  if IsEmpty then
    raise Exception.Create('Stack is empty');
  Dec(Count);
  Result := Data[Count];
end;

function TIntStack.IsEmpty: Boolean;
begin
  Result := Count = 0;
end;

end.

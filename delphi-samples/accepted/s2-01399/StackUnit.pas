unit StackUnit;

interface

uses
  System.SysUtils, System.Classes, System.Generics.Collections;

type
  TStackOp = (soPush, soPop, soPeek, soIsEmpty);

  TStack = class
  private
    FData: array of Integer;
    FCount: Integer;
    FLog: TStringList;
    procedure LogOp(Op: TStackOp; Value: Integer);
  public
    constructor Create;
    destructor Destroy; override;
    procedure Push(Value: Integer);
    function Pop: Integer;
    function IsEmpty: Boolean;
    function GetLog: TStringList;
  end;

implementation

{ TStack }

constructor TStack.Create;
begin
  inherited;
  FCount := 0;
  FLog := TStringList.Create;
end;

destructor TStack.Destroy;
begin
  FLog.Free;
  inherited;
end;

procedure TStack.LogOp(Op: TStackOp; Value: Integer);
begin
  case Op of
    soPush: FLog.Add('Pushed ' + Value.ToString);
    soPop: FLog.Add('Popped ' + Value.ToString);
    soPeek: FLog.Add('Peeked ' + Value.ToString);
    soIsEmpty: FLog.Add('Checked IsEmpty');
  end;
end;

procedure TStack.Push(Value: Integer);
begin
  LogOp(soPush, Value);
  if FCount = Length(FData) then
    SetLength(FData, FCount * 2 + 1);
  FData[FCount] := Value;
  Inc(FCount);
end;

function TStack.Pop: Integer;
begin
  LogOp(soPop, FData[FCount - 1]);
  Dec(FCount);
  Result := FData[FCount];
end;

function TStack.IsEmpty: Boolean;
begin
  LogOp(soIsEmpty, -1);
  Result := FCount = 0;
end;

function TStack.GetLog: TStringList;
begin
  Result := FLog;
end;

end.

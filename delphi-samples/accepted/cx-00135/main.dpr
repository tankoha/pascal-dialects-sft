program CounterDemo;
{$APPTYPE CONSOLE}
uses
  System.SysUtils, System.Generics.Collections;
type
  ICounter = interface
    procedure Add(N: Integer);
    function Value: Integer;
    procedure Undo;
  end;
  TProc = reference to procedure;
  TCounter = class(TInterfacedObject, ICounter)
  private
    FValue: Integer;
    FUndoStack: TList<TProc>;
  public
    constructor Create;
    destructor Destroy; override;
    procedure Add(N: Integer);
    function Value: Integer;
    procedure Undo;
  end;

constructor TCounter.Create;
begin
  FUndoStack := TList<TProc>.Create;
end;

destructor TCounter.Destroy;
begin
  FUndoStack.Free;
  inherited;
end;

procedure TCounter.Add(N: Integer);
var
  OldValue: Integer;
begin
  OldValue := FValue;
  FValue := FValue + N;
  FUndoStack.Add(
    procedure
    begin
      FValue := OldValue;
    end);
end;

function TCounter.Value: Integer;
begin
  Result := FValue;
end;

procedure TCounter.Undo;
begin
  if FUndoStack.Count > 0 then
  begin
    FUndoStack[FUndoStack.Count - 1]();
    FUndoStack.Delete(FUndoStack.Count - 1);
  end;
end;

var
  C: ICounter;
begin
  C := TCounter.Create;
  C.Add(5);
  C.Add(3);
  WriteLn('Value: ', C.Value);
  C.Undo;
  WriteLn('Value: ', C.Value);
  C.Undo;
  WriteLn('Value: ', C.Value);
  C.Undo;
  WriteLn('Value: ', C.Value);
end.

program UndoRedoStack;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TUndoRedoStack = class
  private
    FUndoStack: TList<string>;
    FRedoStack: TList<string>;
  public
    constructor Create;
    destructor Destroy; override;
    procedure Push(const S: string);
    procedure Undo;
    procedure Redo;
    function GetState: string;
  end;

{ TUndoRedoStack }

constructor TUndoRedoStack.Create;
begin
  FUndoStack := TList<string>.Create;
  FRedoStack := TList<string>.Create;
end;

destructor TUndoRedoStack.Destroy;
begin
  FUndoStack.Free;
  FRedoStack.Free;
  inherited;
end;

procedure TUndoRedoStack.Push(const S: string);
begin
  FUndoStack.Add(S);
  FRedoStack.Clear;
end;

procedure TUndoRedoStack.Undo;
begin
  if FUndoStack.Count > 0 then
  begin
    FRedoStack.Add(FUndoStack[FUndoStack.Count - 1]);
    FUndoStack.Delete(FUndoStack.Count - 1);
  end;
end;

procedure TUndoRedoStack.Redo;
begin
  if FRedoStack.Count > 0 then
  begin
    FUndoStack.Add(FRedoStack[FRedoStack.Count - 1]);
    FRedoStack.Delete(FRedoStack.Count - 1);
  end;
end;

function TUndoRedoStack.GetState: string;
var
  i: Integer;
begin
  if FUndoStack.Count = 0 then
    Result := '(empty)'
  else
  begin
    Result := '[';
    for i := 0 to FUndoStack.Count - 1 do
    begin
      if i > 0 then
        Result := Result + ', ';
      Result := Result + FUndoStack[i];
    end;
    Result := Result + ']';
  end;
end;

var
  Stack: TUndoRedoStack;
begin
  Stack := TUndoRedoStack.Create;
  try
    Stack.Push('First');
    Writeln('After push: ', Stack.GetState);
    Stack.Push('Second');
    Writeln('After push: ', Stack.GetState);
    Stack.Push('Third');
    Writeln('After push: ', Stack.GetState);

    Stack.Undo;
    Writeln('After undo: ', Stack.GetState);
    Stack.Undo;
    Writeln('After undo: ', Stack.GetState);

    Stack.Redo;
    Writeln('After redo: ', Stack.GetState);
  finally
    Stack.Free;
  end;
end.

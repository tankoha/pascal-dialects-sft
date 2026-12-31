program TextEditor;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections, System.Classes;

type
  TEditorState = record
    Text: string;
  end;

  TUndoStack<T> = class
  private
    FStack: TList<T>;
  public
    constructor Create;
    procedure Push(Item: T);
    function Pop: T;
    function IsEmpty: Boolean;
    destructor Destroy; override;
  end;

  TTextEditor = class
  private
    FText: string;
    FUndoStack: TUndoStack<TEditorState>;
  public
    constructor Create;
    procedure Insert(Text: string);
    procedure Delete(Count: Integer);
    procedure Undo;
    function GetText: string;
    destructor Destroy; override;
  end;

{ TUndoStack<T> }

constructor TUndoStack<T>.Create;
begin
  FStack := TList<T>.Create;
end;

procedure TUndoStack<T>.Push(Item: T);
begin
  FStack.Add(Item);
end;

function TUndoStack<T>.Pop: T;
begin
  if FStack.Count > 0 then
    Result := FStack[FStack.Count - 1]
  else
    Result := Default(T);
end;

function TUndoStack<T>.IsEmpty: Boolean;
begin
  Result := FStack.Count = 0;
end;

destructor TUndoStack<T>.Destroy;
begin
  FStack.Free;
  inherited;
end;

{ TTextEditor }

constructor TTextEditor.Create;
begin
  FText := '';
  FUndoStack := TUndoStack<TEditorState>.Create;
end;

procedure TTextEditor.Insert(Text: string);
begin
  FUndoStack.Push(TEditorState.Create(FText));
  FText := FText + Text;
end;

procedure TTextEditor.Delete(Count: Integer);
begin
  if Count > 0 then
  begin
    FUndoStack.Push(TEditorState.Create(FText));
    if Count <= FText.Length then
      FText := FText.Delete(FText.Length - Count, Count);
  end;
end;

procedure TTextEditor.Undo;
begin
  if not FUndoStack.IsEmpty then
    FText := FUndoStack.Pop.Text;
end;

function TTextEditor.GetText: string;
begin
  Result := FText;
end;

destructor TTextEditor.Destroy;
begin
  FUndoStack.Free;
  inherited;
end;

var
  Editor: TTextEditor;
begin
  Editor := TTextEditor.Create;
  try
    Editor.Insert('Hello');
    Writeln(Editor.GetText);
    Editor.Insert(' World');
    Writeln(Editor.GetText);
    Editor.Delete(5);
    Writeln(Editor.GetText);
    Editor.Undo;
    Writeln(Editor.GetText);
    Editor.Insert(' Delphi');
    Writeln(Editor.GetText);
  finally
    Editor.Free;
  end;
end.

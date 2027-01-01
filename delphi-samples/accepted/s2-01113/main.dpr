program ReverseLines;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TStack = class(TList<string>)
  public
    procedure Push(const S: string);
    function Pop: string;
    function IsEmpty: Boolean;
  end;

procedure TStack.Push(const S: string);
begin
  Add(S);
end;

function TStack.Pop: string;
begin
  Result := Items[Count - 1];
  Delete(Count - 1);
end;

function TStack.IsEmpty: Boolean;
begin
  Result := Count = 0;
end;

var
  stack: TStack;
  line: string;
begin
  stack := TStack.Create;
  try
    while not Eof do
    begin
      ReadLn(line);
      stack.Push(line);
    end;

    while not stack.IsEmpty do
      Writeln(stack.Pop);
  finally
    stack.Free;
  end;
end.

program TaskProcessor;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  Task = class
  public
    Name: string;
    constructor Create(const AName: string);
    function GetInfo: string; virtual;
  end;

  PriorityTask = class(Task)
  public
    Priority: Integer;
    constructor Create(const AName: string; APriority: Integer);
    function GetInfo: string; override;
  end;

var
  Tasks: TList<Task>;
  T: Task;
begin
  Tasks := TList<Task>.Create;
  try
    T := PriorityTask.Create('Task1', 1);
    Tasks.Add(T);
    T := PriorityTask.Create('Task2', 2);
    Tasks.Add(T);
    T := PriorityTask.Create('Task3', 3);
    Tasks.Add(T);

    for T in Tasks do
      WriteLn(T.GetInfo);
  finally
    Tasks.Free;
  end;
end.

{ Task }

constructor Task.Create(const AName: string);
begin
  inherited;
  Name := AName;
end;

function Task.GetInfo: string;
begin
  Result := Name;
end;

{ PriorityTask }

constructor PriorityTask.Create(const AName: string; APriority: Integer);
begin
  inherited Create(AName);
  Priority := APriority;
end;

function PriorityTask.GetInfo: string;
begin
  Result := Name + ' (Priority: ' + IntToStr(Priority) + ')';
end.

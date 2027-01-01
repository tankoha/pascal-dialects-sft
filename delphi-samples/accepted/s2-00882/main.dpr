program ClassroomRecords;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Collections;

type
  TStudent = record
    Name: string;
    Grade: Integer;
  end;

  TClassroom = class
  private
    FStudents: TList<TStudent>;
  public
    constructor Create;
    destructor Destroy; override;
    procedure AddStudent(const AName: string; AGrade: Integer);
    procedure PrintStudents;
  end;

{ TClassroom }

constructor TClassroom.Create;
begin
  FStudents := TList<TStudent>.Create;
end;

destructor TClassroom.Destroy;
begin
  FStudents.Free;
  inherited;
end;

procedure TClassroom.AddStudent(const AName: string; AGrade: Integer);
var
  Student: TStudent;
begin
  Student.Name := AName;
  Student.Grade := AGrade;
  FStudents.Add(Student);
end;

procedure TClassroom.PrintStudents;
var
  Student: TStudent;
begin
  for Student in FStudents do
    Writeln(Student.Name, ': ', Student.Grade);
end;

var
  Classroom: TClassroom;
begin
  Classroom := TClassroom.Create;
  try
    Classroom.AddStudent('Alice', 90);
    Classroom.AddStudent('Bob', 85);
    Classroom.AddStudent('Charlie', 95);
    Classroom.PrintStudents;
  finally
    Classroom.Free;
  end;
end.

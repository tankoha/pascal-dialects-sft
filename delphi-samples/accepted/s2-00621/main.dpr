program StudentRecordDemo;
{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TPerson = record
    Name: string;
    Age: Integer;
    function ToString: string;
  end;

  TEntity = class
  public
    function GetId: string; virtual;
  end;

  TStudent = class(TEntity)
  private
    FPerson: TPerson;
  public
    function GetId: string; override;
    property Person: TPerson read FPerson write FPerson;
  end;

{ TPerson }

function TPerson.ToString: string;
begin
  Result := Format('Name: %s, Age: %d', [Name, Age]);
end;

{ TEntity }

function TEntity.GetId: string;
begin
  Result := 'Base Entity ID';
end;

{ TStudent }

function TStudent.GetId: string;
begin
  Result := FPerson.Name;
end;

var
  Student: TStudent;
  Person: TPerson;
begin
  Student := TStudent.Create;
  try
    Person := Student.Person;
    Person.Name := 'Alice';
    Person.Age := 20;
    Student.Person := Person;
    Writeln(Student.Person.ToString);
    Writeln(Student.GetId);
  finally
    Student.Free;
  end;
end.

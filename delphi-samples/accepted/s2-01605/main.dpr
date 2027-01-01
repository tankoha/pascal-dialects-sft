program StudentIntroduction;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  Person = class
  public
    function Introduce: string; virtual;
  end;

  Student = class(Person)
  private
    FName: string;
    FAge: Integer;
    FMajor: string;
  public
    constructor Create(Name: string; Age: Integer; Major: string);
    function Introduce: string; override;
  end;

{ Person }

function Person.Introduce: string;
begin
  Result := 'I am a person.';
end;

{ Student }

constructor Student.Create(Name: string; Age: Integer; Major: string);
begin
  FName := Name;
  FAge := Age;
  FMajor := Major;
end;

function Student.Introduce: string;
begin
  Result := FName + ' is ' + FAge.ToString + ' years old and majors in ' + FMajor;
end;

var
  s: Student;
begin
  s := Student.Create('Alice', 20, 'Computer Science');
  try
    Writeln(s.Introduce);
  finally
    s.Free;
  end;
end.

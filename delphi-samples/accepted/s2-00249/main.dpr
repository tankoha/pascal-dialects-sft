program PersonStudent;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  Person = class
  private
    FName: string;
  public
    constructor Create(AName: string);
    function Introduce: string; virtual;
    property Name: string read FName;
  end;

  Student = class(Person)
  private
    FFavoriteLanguage: string;
  public
    constructor Create(AName, AFavoriteLanguage: string);
    function Introduce: string; override;
    property FavoriteLanguage: string read FFavoriteLanguage;
  end;

{ Person }

constructor Person.Create(AName: string);
begin
  FName := AName;
end;

function Person.Introduce: string;
begin
  Result := 'I am ' + Name;
end;

{ Student }

constructor Student.Create(AName, AFavoriteLanguage: string);
begin
  inherited Create(AName);
  FFavoriteLanguage := AFavoriteLanguage;
end;

function Student.Introduce: string;
begin
  Result := inherited Introduce + ', and my favorite language is ' + FavoriteLanguage;
end;

var
  Person1, Student1: Person;
begin
  Person1 := Person.Create('Alice');
  try
    Writeln(Person1.Introduce);
  finally
    Person1.Free;
  end;

  Student1 := Student.Create('Bob', 'Pascal');
  try
    Writeln(Student1.Introduce);
  finally
    Student1.Free;
  end;
end.

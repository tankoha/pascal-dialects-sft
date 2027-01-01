program CSVParser;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Collections, System.StrUtils;

type
  Person = class
  private
    FName: string;
    FAge: Integer;
  public
    constructor Create(Name: string; Age: Integer);
    function ToString: string;
  end;

  PersonList = class
  private
    FList: TList<Person>;
  public
    constructor Create;
    destructor Destroy; override;
    procedure AddPerson(Name, AgeStr: string);
    procedure PrintAll;
  end;

{ Person }

constructor Person.Create(Name: string; Age: Integer);
begin
  FName := Name;
  FAge := Age;
end;

function Person.ToString: string;
begin
  Result := 'Name: ' + FName + ', Age: ' + IntToStr(FAge);
end;

{ PersonList }

constructor PersonList.Create;
begin
  FList := TList<Person>.Create;
end;

destructor PersonList.Destroy;
begin
  for var P in FList do
    P.Free;
  FList.Free;
  inherited;
end;

procedure PersonList.AddPerson(Name, AgeStr: string);
var
  Age: Integer;
begin
  if TryStrToInt(AgeStr, Age) then
    FList.Add(Person.Create(Name, Age))
  else
    Writeln('Error: Invalid age for name ', Name);
end;

procedure PersonList.PrintAll;
var
  P: Person;
begin
  for P in FList do
    Writeln(P.ToString);
end;

var
  InputLines: TStringList;
  PersonListInstance: PersonList;
begin
  InputLines := TStringList.Create;
  try
    InputLines.Add('Alice,25');
    InputLines.Add('Bob,30');
    InputLines.Add('Charlie,abc');

    PersonListInstance := PersonList.Create;
    try
      for var Line in InputLines do
      begin
        var Parts := Line.Split([',']);
        if Length(Parts) >= 2 then
          PersonListInstance.AddPerson(Parts[0], Parts[1]);
      end;

      PersonListInstance.PrintAll;
    finally
      PersonListInstance.Free;
    end;
  finally
    InputLines.Free;
  end;
end.

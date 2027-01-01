program PersonInterface;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  IPerson = interface
    function GetName: string;
    function GetAge: Integer;
  end;

  TPerson = class(TInterfacedObject, IPerson)
  private
    FName: string;
    FAge: Integer;
  public
    constructor Create(Name: string; Age: Integer);
    function GetName: string;
    function GetAge: Integer;
  end;

{ TPerson }

constructor TPerson.Create(Name: string; Age: Integer);
begin
  FName := Name;
  FAge := Age;
end;

function TPerson.GetName: string;
begin
  Result := FName;
end;

function TPerson.GetAge: Integer;
begin
  Result := FAge;
end;

var
  Person: IPerson;
begin
  try
    Person := TPerson.Create('Alice', 30);
    Writeln('Name: ', Person.GetName);
    Writeln('Age: ', Person.GetAge);
  except
    on E: Exception do
      Writeln('Error: ', E.Message);
  end;
end.

program PersonList;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TPerson = class
  private
    FName: string;
  public
    constructor Create(Name: string);
    procedure Print;
  end;

constructor TPerson.Create(Name: string);
begin
  FName := Name;
end;

procedure TPerson.Print;
begin
  WriteLn('Name: ', FName);
end;

var
  People: TList<TPerson>;
  P: TPerson;
begin
  People := TList<TPerson>.Create;
  try
    P := TPerson.Create('Alice'); People.Add(P);
    P := TPerson.Create('Bob');   People.Add(P);
    P := TPerson.Create('Charlie'); People.Add(P);

    for P in People do
    begin
      P.Print;
      P.Free;
    end;
    People.Clear;
  finally
    People.Free;
  end;
end.

program ZooReport;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Collections;

type
  Animal = class
  public
    Name: string;
    Species: string;
    Age: Integer;
    class procedure PrintReport(const Animals: TList<Animal>);
  end;

class procedure Animal.PrintReport(const Animals: TList<Animal>);
var
  i: Integer;
  animal: Animal;
  separator: string;
begin
  Writeln('Name'.PadRight(15) + 'Species'.PadRight(15) + 'Age');
  separator := StringOfChar('-', 15) + StringOfChar('-', 15) + StringOfChar('-', 3);
  Writeln(separator);
  for i := 0 to Animals.Count - 1 do
  begin
    animal := Animals[i];
    Writeln(animal.Name.PadRight(15) + animal.Species.PadRight(15) + animal.Age);
  end;
end;

var
  Animals: TList<Animal>;
  A: Animal;
begin
  Animals := TList<Animal>.Create;
  try
    A := Animal.Create;
    A.Name := 'Leo';
    A.Species := 'Lion';
    A.Age := 5;
    Animals.Add(A);

    A := Animal.Create;
    A.Name := 'Milo';
    A.Species := 'Tiger';
    A.Age := 3;
    Animals.Add(A);

    A := Animal.Create;
    A.Name := 'Charlie';
    A.Species := 'Giraffe';
    A.Age := 7;
    Animals.Add(A);

    Animal.PrintReport(Animals);
  finally
    Animals.Free;
  end;
end.

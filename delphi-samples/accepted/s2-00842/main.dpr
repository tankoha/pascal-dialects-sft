program AnimalNames;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Collections;

type
  Animal = class
  public
    function GetName: string; virtual;
  end;

  Dog = class(Animal)
  public
    function GetName: string; override;
  end;

  Cat = class(Animal)
  public
    function GetName: string; override;
  end;

  Bird = class(Animal)
  public
    function GetName: string; override;
  end;

{ Animal }

function Animal.GetName: string;
begin
  Result := 'Unknown Animal';
end;

{ Dog }

function Dog.GetName: string;
begin
  Result := 'Buddy';
end;

{ Cat }

function Cat.GetName: string;
begin
  Result := 'Whiskers';
end;

{ Bird }

function Bird.GetName: string;
begin
  Result := 'Tweety';
end;

var
  animals: TList<Animal>;
begin
  animals := TList<Animal>.Create;
  try
    animals.Add(Dog.Create);
    animals.Add(Cat.Create);
    animals.Add(Bird.Create);

    for var animal in animals do
    begin
      try
        Writeln(animal.GetName);
      finally
        animal.Free;
      end;
    end;
  finally
    animals.Free;
  end;
end.

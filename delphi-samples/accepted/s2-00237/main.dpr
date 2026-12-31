program StringHelperInheritance;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  Animal = class
  public
    Name: string;
    constructor Create(AName: string);
  end;

  Dog = class(Animal)
  public
    constructor Create(AName: string);
  end;

  Cat = class(Animal)
  public
    constructor Create(AName: string);
  end;

constructor Animal.Create(AName: string);
begin
  Name := AName;
end;

constructor Dog.Create(AName: string);
begin
  inherited Create(AName);
end;

constructor Cat.Create(AName: string);
begin
  inherited Create(AName);
end;

var
  Animals: TObjectList<Animal>;
  A: Animal;
begin
  Animals := TObjectList<Animal>.Create(True);
  try
    Animals.Add(Dog.Create('Buddy'));
    Animals.Add(Cat.Create('Whiskers'));

    for A in Animals do
      WriteLn('Animal: ' + A.Name);
  finally
    Animals.Free;
  end;
end.

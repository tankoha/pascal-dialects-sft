program GenericListOfObjects;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TAnimal = class
  public
    procedure Speak; virtual;
  end;

  TDog = class(TAnimal)
  public
    procedure Speak; override;
  end;

  TCat = class(TAnimal)
  public
    procedure Speak; override;
  end;

  TAnimalList = class
  private
    FAnimals: TList<TAnimal>;
  public
    constructor Create;
    destructor Destroy; override;
    procedure Add(Animal: TAnimal);
    procedure PrintAll;
  end;

{ TAnimal }

procedure TAnimal.Speak;
begin
  WriteLn('Some generic animal sound');
end;

{ TDog }

procedure TDog.Speak;
begin
  WriteLn('Woof!');
end;

{ TCat }

procedure TCat.Speak;
begin
  WriteLn('Meow!');
end;

{ TAnimalList }

constructor TAnimalList.Create;
begin
  FAnimals := TList<TAnimal>.Create;
end;

destructor TAnimalList.Destroy;
begin
  for var I := 0 to FAnimals.Count - 1 do
    FAnimals[I].Free;
  FAnimals.Free;
  inherited;
end;

procedure TAnimalList.Add(Animal: TAnimal);
begin
  FAnimals.Add(Animal);
end;

procedure TAnimalList.PrintAll;
var
  Animal: TAnimal;
begin
  for var I := 0 to FAnimals.Count - 1 do
  begin
    Animal := FAnimals[I];
    Animal.Speak;
  end;
end;

var
  List: TAnimalList;
begin
  List := TAnimalList.Create;
  try
    List.Add(TDog.Create);
    List.Add(TCat.Create);
    List.PrintAll;
  finally
    List.Free;
  end;
end.

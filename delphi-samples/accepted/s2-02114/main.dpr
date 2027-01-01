program AnimalSounds;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Collections;

type
  TAnimal = class
  public
    function Speak: string; virtual;
  end;

  TDog = class(TAnimal)
  public
    function Speak: string; override;
  end;

  TCat = class(TAnimal)
  public
    function Speak: string; override;
  end;

  TBird = class(TAnimal)
  public
    function Speak: string; override;
  end;

{ TAnimal }

function TAnimal.Speak: string;
begin
  Result := 'Some generic animal sound';
end;

{ TDog }

function TDog.Speak: string;
begin
  Result := 'Woof!';
end;

{ TCat }

function TCat.Speak: string;
begin
  Result := 'Meow!';
end;

{ TBird }

function TBird.Speak: string;
begin
  Result := 'Tweet!';
end;

var
  Animals: TList<TAnimal>;
  Animal: TAnimal;
begin
  Animals := TList<TAnimal>.Create;
  try
    Animals.Add(TDog.Create);
    Animals.Add(TCat.Create);
    Animals.Add(TBird.Create);
    for var i := 0 to Animals.Count - 1 do
    begin
      Animal := Animals[i];
      try
        Writeln(Animal.Speak);
      finally
        Animal.Free;
      end;
    end;
  finally
    Animals.Free;
  end;
end.

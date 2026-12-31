program GenericListOfObjects;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TAnimal = class
  public
    Name: string;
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

{ TAnimal }

function TAnimal.Speak: string;
begin
  Result := 'Some generic animal sound';
end;

{ TDog }

function TDog.Speak: string; override;
begin
  Result := 'Woof!';
end;

{ TCat }

function TCat.Speak: string; override;
begin
  Result := 'Meow!';
end;

var
  Animals: TList<TAnimal>;
  A: TAnimal;
begin
  Animals := TList<TAnimal>.Create;
  try
    Animals.Add(TDog.Create);
    Animals.Add(TCat.Create);

    for A in Animals do
      try
        Writeln(A.Speak);
      finally
        A.Free;
      end;
  finally
    Animals.Free;
  end;
end.

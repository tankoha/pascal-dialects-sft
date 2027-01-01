program GenericListOfObjects;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Collections;

type
  TAnimal = class
  public
    Name: string;
    constructor Create(Name: string);
    procedure Speak;
  end;

constructor TAnimal.Create(Name: string);
begin
  inherited Create;
  Self.Name := Name;
end;

procedure TAnimal.Speak;
begin
  WriteLn(Name, ' says something');
end;

var
  Animals: TObjectList<TAnimal>;
begin
  Animals := TObjectList<TAnimal>.Create;
  try
    Animals.Add(TAnimal.Create('Dog'));
    Animals.Add(TAnimal.Create('Cat'));
    Animals.Add(TAnimal.Create('Bird'));

    for var A in Animals do
      A.Speak;
  finally
    Animals.Free;
  end;
end.

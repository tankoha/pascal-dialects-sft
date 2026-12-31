program GenericFactory;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes;

type
  IFactory<T> = interface
    function Create: T;
  end;

  TAnimalFactory<T: class> = class(TInterfacedObject, IFactory<T>)
  public
    class function Create: T;
  end;

  Dog = class
  public
    procedure Speak;
  end;

  Cat = class
  public
    procedure Speak;
  end;

{ TAnimalFactory<T> }

class function TAnimalFactory<T>.Create: T;
begin
  Result := T.Create;
end;

{ Dog }

procedure Dog.Speak;
begin
  Writeln('Woof!');
end;

{ Cat }

procedure Cat.Speak;
begin
  Writeln('Meow!');
end;

var
  DogFactory: IFactory<Dog>;
  CatFactory: IFactory<Cat>;
  IntFactory: IFactory<Integer>;
begin
  try
    DogFactory := TAnimalFactory<Dog>;
    try
      Writeln('Created Dog:');
      DogFactory.Create.Speak;
    finally
      DogFactory := nil;
    end;

    CatFactory := TAnimalFactory<Cat>;
    try
      Writeln('Created Cat:');
      CatFactory.Create.Speak;
    finally
      CatFactory := nil;
    end;

    try
      IntFactory := TAnimalFactory<Integer>;
      Writeln('Created Integer:');
    except
      on E: Exception do
        Writeln('Exception: ', E.Message);
    end;
  except
    on E: Exception do
      Writeln('Exception: ', E.Message);
  end;
end.

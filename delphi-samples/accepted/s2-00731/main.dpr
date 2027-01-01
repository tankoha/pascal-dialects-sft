program PersonContainer;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TPerson = record
    Name: string;
    Age: Integer;
  end;

  TContainer<T> = class
  private
    FItems: TList<T>;
  public
    constructor Create;
    destructor Destroy; override;
    procedure Add(const Item: T);
    function GetEnumerator: TEnumerator<T>;
  end;

{ TContainer<T> }

constructor TContainer<T>.Create;
begin
  FItems := TList<T>.Create;
end;

destructor TContainer<T>.Destroy;
begin
  FItems.Free;
  inherited;
end;

procedure TContainer<T>.Add(const Item: T);
begin
  FItems.Add(Item);
end;

function TContainer<T>.GetEnumerator: TEnumerator<T>;
begin
  Result := FItems.GetEnumerator;
end;

var
  People: TContainer<TPerson>;
  Person: TPerson;
begin
  People := TContainer<TPerson>.Create;
  try
    Person.Name := 'Alice'; Person.Age := 25; People.Add(Person);
    Person.Name := 'Bob'; Person.Age := 30; People.Add(Person);
    Person.Name := 'Charlie'; Person.Age := 35; People.Add(Person);

    for Person in People do
      WriteLn('Name: ', Person.Name, ', Age: ', Person.Age);
  finally
    People.Free;
  end;
end.

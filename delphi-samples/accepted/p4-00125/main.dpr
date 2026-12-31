program GenericContainer;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  EListError = class(Exception);
  TPredicate<T> = reference to function(const Value: T): Boolean;
  TContainer<T> = class
  private
    FList: TList<T>;
  public
    constructor Create;
    destructor Destroy; override;
    procedure Add(const Value: T);
    function Find(const Predicate: TPredicate<T>): T;
  end;

{ TContainer<T> }

constructor TContainer<T>.Create;
begin
  FList := TList<T>.Create;
end;

destructor TContainer<T>.Destroy;
begin
  FList.Free;
  inherited;
end;

procedure TContainer<T>.Add(const Value: T);
begin
  FList.Add(Value);
end;

function TContainer<T>.Find(const Predicate: TPredicate<T>): T;
var
  I: Integer;
begin
  for I := 0 to FList.Count - 1 do
    if Predicate(FList[I]) then
      Exit(FList[I]);
  raise EListError.Create('No element found');
end;

var
  Container: TContainer<Integer>;
begin
  Container := TContainer<Integer>.Create;
  try
    Container.Add(1);
    Container.Add(2);
    Container.Add(3);
    Container.Add(42);
    Container.Add(5);

    try
      Writeln('Found: ', Container.Find(function(const V: Integer): Boolean begin Result := V = 42; end));
    except
      on E: EListError do
        Writeln('Error: ', E.Message);
    end;
  finally
    Container.Free;
  end;
end.

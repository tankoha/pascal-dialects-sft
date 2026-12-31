program WordCounterDemo;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  Container<T> = class
  private
    FItems: TList<T>;
    FToString: reference to function(const V: T): string;
  public
    constructor Create(ToString: reference to function(const V: T): string);
    destructor Destroy; override;
    procedure Add(Item: T);
    procedure Print; virtual;
  end;

  WordCounter = class(Container<string>)
  public
    constructor Create;
    procedure Print; override;
  end;

{ Container<T> }

constructor Container<T>.Create(ToString: reference to function(const V: T): string);
begin
  FItems := TList<T>.Create;
  FToString := ToString;
end;

destructor Container<T>.Destroy;
begin
  FItems.Free;
  inherited;
end;

procedure Container<T>.Add(Item: T);
begin
  FItems.Add(Item);
end;

procedure Container<T>.Print;
begin
  for var Item in FItems do
    Writeln(FToString(Item));
end;

{ WordCounter }

constructor WordCounter.Create;
begin
  inherited Create(stringToString);
end;

procedure WordCounter.Print;
begin
  for var S in FItems do
  begin
    var Parts: TArray<string> := S.Split([' ']);
    Writeln(Length(Parts));
  end;
end;

var
  Counter: WordCounter;
begin
  Counter := WordCounter.Create;
  try
    Counter.Add('Hello world');
    Counter.Add('Delphi generics');
    Counter.Add('Count words');
    Counter.Print;
  finally
    Counter.Free;
  end;
end.

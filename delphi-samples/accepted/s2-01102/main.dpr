program KeyValueReport;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Collections;

type
  IKeyValueStore = interface
    procedure Add(const Key, Value: string);
    procedure PrintReport;
  end;

  KeyValueStore = class(TInterfacedObject, IKeyValueStore)
  private
    FEntries: TList<string>;
  public
    constructor Create;
    destructor Destroy; override;
    procedure Add(const Key, Value: string);
    procedure PrintReport;
  end;

  EInvalidInput = class(Exception)
  end;

{ KeyValueStore }

constructor KeyValueStore.Create;
begin
  inherited;
  FEntries := TList<string>.Create;
end;

destructor KeyValueStore.Destroy;
begin
  FEntries.Free;
  inherited;
end;

procedure KeyValueStore.Add(const Key, Value: string);
begin
  if (Key = '') or (Value = '') then
    raise EInvalidInput.Create('Invalid key-value pair');
  FEntries.Add(Key + '=' + Value);
end;

procedure KeyValueStore.PrintReport;
begin
  Writeln('Key-Value Report');
  Writeln('----------------');
  for var Entry in FEntries do
    Writeln(Entry);
end;

var
  Store: IKeyValueStore;
  Lines: array of string;
  Parts: TArray<string>;
  Line: string;
begin
  Lines := ['apple=10', 'banana=5', 'orange=8', 'invalid'];
  Store := KeyValueStore.Create;
  try
    try
      for var Line in Lines do
      begin
        Parts := Line.Split(['=']);
        if Length(Parts) <> 2 then
          raise EInvalidInput.Create('Invalid format');
        Store.Add(Parts[0], Parts[1]);
      end;
    except
      on E: EInvalidInput do
        Writeln('Error: ', E.Message);
    end;
    Store.PrintReport;
  finally
    Store := nil;
  end;
end.

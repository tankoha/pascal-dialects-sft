program GenericContainerDemo;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  EInvalidItem = class(Exception);
  GenericContainer<T> = class
  private
    FItems: TList<T>;
  public
    constructor Create;
    destructor Destroy; override;
    procedure Add(Item: T);
  end;

{ GenericContainer<T> }

constructor GenericContainer<T>.Create;
begin
  FItems := TList<T>.Create;
end;

destructor GenericContainer<T>.Destroy;
begin
  FItems.Free;
  inherited;
end;

procedure GenericContainer<T>.Add(Item: T);
begin
  if T = String and (Item = nil) then
    raise EInvalidItem.Create('Cannot add nil item');
  FItems.Add(Item);
end;

var
  Container: GenericContainer<String>;
  S: String;
begin
  Container := GenericContainer<String>.Create;
  try
    try
      S := 'Hello'; Container.Add(S); Writeln('Added: ', S);
      S := 'World'; Container.Add(S); Writeln('Added: ', S);
      Container.Add(String(PAnsiChar(nil))); // This will raise an exception
    except
      on E: EInvalidItem do
        Writeln('Exception: ', E.Message);
    end;
  finally
    Container.Free;
  end;
end.

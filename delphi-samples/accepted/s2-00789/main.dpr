program StringContainerProgram;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Collections;

type
  Container = class
  public
    procedure Display; virtual;
  end;

  StringContainer = class(Container)
  private
    FStrings: TList<string>;
  public
    procedure Add(const S: string);
    procedure Display; override;
    constructor Create;
    destructor Destroy; override;
  end;

{ Container }

procedure Container.Display;
begin
  // Base implementation does nothing
end;

{ StringContainer }

procedure StringContainer.Add(const S: string);
begin
  FStrings.Add(S);
end;

procedure StringContainer.Display;
var
  S: string;
begin
  for S in FStrings do
    Writeln('Item: ', S);
end;

constructor StringContainer.Create;
begin
  inherited;
  FStrings := TList<string>.Create;
end;

destructor StringContainer.Destroy;
begin
  FStrings.Free;
  inherited;
end;

var
  strContainer: StringContainer;
begin
  strContainer := StringContainer.Create;
  try
    strContainer.Add('Hello');
    strContainer.Add('World');
    strContainer.Add('Delphi');
    strContainer.Display;
  finally
    strContainer.Free;
  end;
end.

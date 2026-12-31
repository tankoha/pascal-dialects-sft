program ContainerDemo;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Collections;

type
  Container = class
  public
    procedure Add(Obj: TObject); virtual;
  end;

  IntList = class(Container)
  private
    FList: TList<Integer>;
  public
    constructor Create;
    procedure Add(Value: Integer); override;
    procedure Print;
  end;

  StringList = class(Container)
  private
    FList: TList<string>;
  public
    constructor Create;
    procedure Add(Value: string); override;
    procedure Print;
  end;

{ Container }

procedure Container.Add(Obj: TObject);
begin
  // Base implementation does nothing
end;

{ IntList }

constructor IntList.Create;
begin
  inherited Create;
  FList := TList<Integer>.Create;
end;

procedure IntList.Add(Value: Integer);
begin
  FList.Add(Value);
end;

procedure IntList.Print;
begin
  for var i := 0 to FList.Count - 1 do
    Write(FList[i], ' ');
  Writeln;
end;

{ StringList }

constructor StringList.Create;
begin
  inherited Create;
  FList := TList<string>.Create;
end;

procedure StringList.Add(Value: string);
begin
  FList.Add(Value);
end;

procedure StringList.Print;
begin
  for var i := 0 to FList.Count - 1 do
    Write(FList[i], ' ');
  Writeln;
end;

var
  intContainer: IntList;
  strContainer: StringList;
begin
  intContainer := IntList.Create;
  try
    intContainer.Add(42);
    intContainer.Add(100);
    intContainer.Add(25);

    intContainer.Print;
  finally
    intContainer.Free;
  end;

  strContainer := StringList.Create;
  try
    strContainer.Add('Hello');
    strContainer.Add('World');
    strContainer.Add('Delphi');

    strContainer.Print;
  finally
    strContainer.Free;
  end;
end.

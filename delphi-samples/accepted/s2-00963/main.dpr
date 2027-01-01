program InterfaceWithAnonymousMethod;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TIntProc = reference to procedure(const Value: Integer);

  IContainer = interface
    procedure Process(const AItems: TList<Integer>; const AProcessor: TIntProc);
  end;

  Container = class(TInterfacedObject, IContainer)
  public
    procedure Process(const AItems: TList<Integer>; const AProcessor: TIntProc);
  end;

{ Container }

procedure Container.Process(const AItems: TList<Integer>; const AProcessor: TIntProc);
var
  I: Integer;
begin
  for I := 0 to AItems.Count - 1 do
    AProcessor(AItems[I]);
end;

var
  myContainer: IContainer;
  numbers: TList<Integer>;
begin
  numbers := TList<Integer>.Create;
  try
    numbers.Add(10);
    numbers.Add(20);
    numbers.Add(30);

    myContainer := Container.Create;
    myContainer.Process(numbers, procedure(const Value: Integer)
      begin
        Writeln(Value);
      end);
  finally
    numbers.Free;
  end;
end.

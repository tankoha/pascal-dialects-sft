program NameFormatter;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Collections;

type
  INameProcessor = interface
    procedure ProcessNames(const Names: TList<string>);
  end;

  TNameProcessor = class(TInterfacedObject, INameProcessor)
  public
    procedure ProcessNames(const Names: TList<string>);
  end;

procedure TNameProcessor.ProcessNames(const Names: TList<string>);
begin
  for var Name in Names do
    Writeln(Name);
end;

var
  names: TList<string>;
  processor: INameProcessor;
  s: string;
begin
  names := TList<string>.Create;
  try
    while not Eof do
    begin
      ReadLn(s);
      names.Add(s);
    end;

    processor := TNameProcessor.Create;
    processor.ProcessNames(names);
  finally
    names.Free;
  end;
end.

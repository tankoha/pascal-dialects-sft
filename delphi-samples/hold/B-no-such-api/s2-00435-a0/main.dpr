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
var
  formattedName: string;
begin
  for var Name in Names do
  begin
    formattedName := Name;
    if Length(formattedName) < 20 then
      formattedName := formattedName + StringOfChar(' ', 20 - Length(formattedName));
    Writeln(formattedName);
  end;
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
    try
      processor.ProcessNames(names);
    finally
      processor.Free;
    end;
  finally
    names.Free;
  end;
end.

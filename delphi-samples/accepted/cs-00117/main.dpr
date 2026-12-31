program GenericListOfStrings;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

var
  Names: TList<string>;
  Name: string;
begin
  Names := TList<string>.Create;
  try
    Names.Add('Alice');
    Names.Add('Bob');
    Names.Add('Charlie');

    for Name in Names do
      WriteLn(Name);
  finally
    Names.Free;
  end;
end.

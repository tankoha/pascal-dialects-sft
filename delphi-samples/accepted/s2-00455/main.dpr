program PrintList;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TListHelper<T> = record
    procedure PrintAll(List: TList<T>);
  end;

procedure TListHelper<T>.PrintAll(List: TList<T>);
begin
  for var Item in List do
    Writeln(Item);
end;

var
  List: TList<string>;
  Helper: TListHelper<string>;
begin
  List := TList<string>.Create;
  try
    List.Add('Hello');
    List.Add('World');
    List.Add('Delphi');

    Helper.PrintAll(List);
  finally
    List.Free;
  end;
end.

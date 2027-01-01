program ReverseStrings;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TStringList = record
    Strings: TList<string>;
    procedure Add(const S: string);
    procedure PrintReverse;
  end;

procedure TStringList.Add(const S: string);
begin
  if Strings = nil then
    Strings := TList<string>.Create;
  Strings.Add(S);
end;

procedure TStringList.PrintReverse;
var
  i: Integer;
begin
  if Strings = nil then Exit;
  for i := Strings.Count - 1 downto 0 do
  begin
    if i < Strings.Count - 1 then
      Write(' ');
    Write(Strings[i]);
  end;
  Writeln;
end;

var
  List: TStringList;
begin
  List.Strings := nil;
  try
    List.Add('one');
    List.Add('two');
    List.Add('three');
    List.PrintReverse;
  finally
    List.Strings.Free;
  end;
end.

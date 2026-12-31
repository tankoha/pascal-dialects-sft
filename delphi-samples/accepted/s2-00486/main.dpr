program ReverseStrings;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections, System.Types;

type
  TStringRecord = record
    Text: string;
  end;

var
  Strings: TList<TStringRecord>;
  R: TStringRecord;
  I: Integer;
begin
  Strings := TList<TStringRecord>.Create;
  try
    R.Text := Trim('  hello'); Strings.Add(R);
    R.Text := Trim('world'); Strings.Add(R);
    R.Text := Trim('  delphi'); Strings.Add(R);

    for I := Strings.Count - 1 downto 0 do
      WriteLn(Strings[I].Text);
  finally
    Strings.Free;
  end;
end.

program ReverseWords;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TProc = reference to procedure(const S: string);

var
  Input: string;
  Words: TList<string>;
  ReverseProc: TProc;
begin
  Input := 'Hello world Delphi programming';
  Words := TList<string>.Create;
  try
    ReverseProc := procedure(const S: string)
    begin
      var Word: string;
      for var I := 1 to Length(S) do
      begin
        if S[I] in ['a'..'z', 'A'..'Z'] then
          Word := Word + S[I]
        else if Word <> '' then
        begin
          Words.Add(Word);
          Word := '';
        end;
      end;
      if Word <> '' then
        Words.Add(Word);
    end;
    ReverseProc(Input);
    for var I := Words.Count - 1 downto 0 do
      Writeln(Words[I]);
  finally
    Words.Free;
  end;
end.

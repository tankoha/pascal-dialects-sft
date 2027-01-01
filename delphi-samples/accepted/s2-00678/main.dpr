program Tokenize;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TWord = record
    Text: string;
    procedure Print;
  end;

procedure TWord.Print;
begin
  WriteLn(Text);
end;

var
  Words: TList<TWord>;
  W: TWord;
  S: string;
begin
  Words := TList<TWord>.Create;
  try
    S := 'Hello world';
    for var I := 1 to Length(S) do
    begin
      if S[I] <> ' ' then
      begin
        W.Text := W.Text + S[I];
      end
      else
      begin
        if W.Text <> '' then
        begin
          Words.Add(W);
          W.Text := '';
        end;
      end;
    end;
    if W.Text <> '' then
      Words.Add(W);

    for W in Words do
      W.Print;
  finally
    Words.Free;
  end;
end.

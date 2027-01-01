program LongestCommonPrefix;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Collections;

type
  TPrefix = record
    Value: string;
    procedure AddChar(C: Char);
    function Matches(S: string): Boolean;
  end;

procedure TPrefix.AddChar(C: Char);
begin
  Value := Value + C;
end;

function TPrefix.Matches(S: string): Boolean;
begin
  Result := Pos(Value, S) = 1;
end;

var
  Strings: TList<string>;
  P: TPrefix;
  S: string;
  C: Char;
  I: Integer;
  Matching: Boolean;
begin
  Strings := TList<string>.Create;
  try
    Strings.Add('flower');
    Strings.Add('flow');
    Strings.Add('flight');

    if Strings.Count = 0 then
    begin
      Writeln('');
      Exit;
    end;

    P.Value := '';
    for I := 1 to Length(Strings[0]) do
    begin
      C := Strings[0][I];
      Matching := True;
      for S in Strings do
      begin
        if (I > Length(S)) or (S[I] <> C) then
        begin
          Matching := False;
          Break;
        end;
      end;
      if Matching then
        P.AddChar(C)
      else
        Break;
    end;
    Writeln(P.Value);
  finally
    Strings.Free;
  end;
end.

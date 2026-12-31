program CountCharKinds;
{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TCharKind = (ckDigit, ckUpper, ckLower);
  TCharKinds = set of TCharKind;

function CountKinds(const S: string; Kinds: TCharKinds): Integer;
var
  I: Integer;
  C: Char;
begin
  Result := 0;
  for I := 1 to Length(S) do
  begin
    C := S[I];
    if (C in ['0'..'9']) and (ckDigit in Kinds) then
      Inc(Result)
    else if (C in ['A'..'Z']) and (ckUpper in Kinds) then
      Inc(Result)
    else if (C in ['a'..'z']) and (ckLower in Kinds) then
      Inc(Result);
  end;
end;

var
  S: string = 'Room 12b, Floor 3';
  DigitsOnly: TCharKinds = [ckDigit];
  LettersOnly: TCharKinds = [ckUpper, ckLower];
  AllKinds: TCharKinds = [ckDigit, ckUpper, ckLower];
begin
  Writeln('Digits: ', CountKinds(S, DigitsOnly));
  Writeln('Letters: ', CountKinds(S, LettersOnly));
  Writeln('All: ', CountKinds(S, AllKinds));
end.

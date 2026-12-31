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
    if (ckDigit in Kinds) and (C in ['0'..'9']) then
      Inc(Result)
    else if (ckUpper in Kinds) and (C in ['A'..'Z']) then
      Inc(Result)
    else if (ckLower in Kinds) and (C in ['a'..'z']) then
      Inc(Result);
  end;
end;

var
  S: string = 'Room 12b, Floor 3';
  Digits: Integer;
  Letters: Integer;
  All: Integer;
begin
  Digits := CountKinds(S, [ckDigit]);
  Letters := CountKinds(S, [ckUpper, ckLower]);
  All := CountKinds(S, [ckDigit, ckUpper, ckLower]);

  Writeln('Digits: ', Digits);
  Writeln('Letters: ', Letters);
  Writeln('All: ', All);
end.

program StringHelperTest;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections, System.Classes;

type
  TStringHelper = record helper for string
  public
    function Reverse: string;
    function CountOccurrences(const SubStr: string): Integer;
  end;

function TStringHelper.Reverse: string;
var
  I: Integer;
  C: Char;
  ResultStr: string;
begin
  ResultStr := '';
  for I := Length(Self) downto 1 do
  begin
    C := Self[I];
    ResultStr := ResultStr + C;
  end;
  Result := ResultStr;
end;

function TStringHelper.CountOccurrences(const SubStr: string): Integer;
var
  Pos: Integer;
  Count: Integer;
  Remaining: string;
begin
  Count := 0;
  Remaining := Self;
  while Pos(SubStr, Remaining) > 0 do
  begin
    Inc(Count);
    Remaining := Copy(Remaining, Pos(SubStr, Remaining) + Length(SubStr), MaxInt);
  end;
  Result := Count;
end;

var
  S: string;
begin
  S := 'Delphi';
  Writeln('Original: ', S);
  Writeln('Reversed: ', S.Reverse);

  S := 'Mission Impossible';
  Writeln('Count of "is" in "', S, '": ', S.CountOccurrences('is'));
end.

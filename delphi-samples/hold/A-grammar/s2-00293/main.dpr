program SubstringCounter;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes;

type
  TStringHelper = record helper for string
    function CountSubstring(const Sub: string): Integer;
  end;

function TStringHelper.CountSubstring(const Sub: string): Integer;
var
  Pos: Integer;
  Count: Integer;
begin
  if Sub = '' then
    raise Exception.Create('Substring cannot be empty');
  Count := 0;
  Pos := Pos(Sub, Self);
  while Pos > 0 do
  begin
    Inc(Count);
    Pos := Pos(Sub, Self, Pos + Length(Sub));
  end;
  Result := Count;
end;

var
  TestString: string;
  Sub: string;
  Count: Integer;
begin
  TestString := 'abababab';
  Sub := 'aba';
  try
    Count := TestString.CountSubstring(Sub);
    Writeln('Occurrences of "', Sub, '": ', Count);
  except
    on E: Exception do
      Writeln('Error: ', E.Message);
  end;

  TestString := 'hello world';
  Sub := 'o';
  try
    Count := TestString.CountSubstring(Sub);
    Writeln('Occurrences of "', Sub, '": ', Count);
  except
    on E: Exception do
      Writeln('Error: ', E.Message);
  end;

  TestString := 'abcabcabc';
  Sub := '';
  try
    Count := TestString.CountSubstring(Sub);
    Writeln('Occurrences of "', Sub, '": ', Count);
  except
    on E: Exception do
      Writeln('Error: ', E.Message);
  end;
end.

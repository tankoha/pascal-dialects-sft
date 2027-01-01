program CountSubstring;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TStringCounter<T> = class
  public
    class function CountSubstring(const SearchString, SubString: T): Integer;
  end;

{ TStringCounter<T> }

class function TStringCounter<T>.CountSubstring(const SearchString, SubString: T): Integer;
var
  StartPos: Integer;
  Count: Integer;
begin
  if (T(SearchString) = '') or (T(SubString) = '') then
    raise Exception.Create('Search string or substring cannot be empty');
  Count := 0;
  StartPos := Pos(T(SubString), T(SearchString));
  while StartPos > 0 do
  begin
    Inc(Count);
    StartPos := Pos(T(SubString), T(SearchString), StartPos + Length(T(SubString)));
  end;
  Result := Count;
end;

begin
  try
    Writeln(TStringCounter<String>.CountSubstring('Mississippi', 'is'));
  except
    on E: Exception do
      Writeln(E.Message);
  end;
end.

program GenericCharCounter;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TContainer<T> = class
  private
    FData: T;
  public
    constructor Create(const Data: T);
    function CountChars(Ch: Char): Integer; virtual;
    function AsString: string;
  end;

  TWordContainer = class(TContainer<string>)
  public
    function CountChars(Ch: Char): Integer; override;
  end;

{ TContainer<T> }

constructor TContainer<T>.Create(const Data: T);
begin
  FData := Data;
end;

function TContainer<T>.CountChars(Ch: Char): Integer;
var
  S: string;
  I: Integer;
begin
  S := AsString;
  Result := 0;
  for I := 1 to S.Length do
    if S[I] = Ch then
      Inc(Result);
end;

function TContainer<T>.AsString: string;
begin
  Result := FData;
end;

{ TWordContainer }

function TWordContainer.CountChars(Ch: Char): Integer;
var
  Words: TArray<string>;
  I, J: Integer;
begin
  Words := AsString.Split([' '], TStringSplitOptions.None);
  Result := 0;
  for I := 0 to High(Words) do
  begin
    for J := 1 to Words[I].Length do
      if Words[I][J] = Ch then
        Inc(Result);
  end;
end;

var
  Container: TWordContainer;
begin
  Container := TWordContainer.Create('The quick brown fox jumps over the lazy dog');
  try
    Writeln('Count of ''e'': ', Container.CountChars('e'));
    Writeln('Count of ''a'': ', Container.CountChars('a'));
  finally
    Container.Free;
  end;
end.

program StringStatsDemo;
{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  StringStats = class
  private
    FInput: string;
  public
    constructor Create(const Input: string);
    function CountLowercase: Integer;
    function CountUppercase: Integer;
    procedure PrintStats;
  end;

constructor StringStats.Create(const Input: string);
begin
  FInput := Input;
end;

function StringStats.CountLowercase: Integer;
var
  I: Integer;
begin
  Result := 0;
  for I := 1 to Length(FInput) do
    if (FInput[I] >= 'a') and (FInput[I] <= 'z') then
      Inc(Result);
end;

function StringStats.CountUppercase: Integer;
var
  I: Integer;
begin
  Result := 0;
  for I := 1 to Length(FInput) do
    if (FInput[I] >= 'A') and (FInput[I] <= 'Z') then
      Inc(Result);
end;

procedure StringStats.PrintStats;
begin
  WriteLn('Input: ', FInput);
  WriteLn('Lowercase letters: ', CountLowercase);
  WriteLn('Uppercase letters: ', CountUppercase);
end;

var
  Stats: StringStats;
begin
  Stats := StringStats.Create('HelloWorld');
  try
    Stats.PrintStats;
  finally
    Stats.Free;
  end;
end.

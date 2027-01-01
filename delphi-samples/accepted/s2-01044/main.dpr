program SumOfNumberSet;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TNumberSet = set of 1..10;

  TUtils = class
  public
    class function SumSet<T>(s: TNumberSet): Integer;
  end;

class function TUtils.SumSet<T>(s: TNumberSet): Integer;
begin
  Result := 0;
  for var i in s do
    Result += i;
end;

var
  numbers: TNumberSet;
begin
  numbers := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];
  Writeln('Sum of set: ', TUtils.SumSet<Integer>(numbers));
end.

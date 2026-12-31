program CountGreaterThan;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TIntSet = set of 0..MaxInt;

  THelper = class
  public
    class function CountGreater(ASet: TIntSet; Threshold: Integer): Integer;
  end;

class function THelper.CountGreater(ASet: TIntSet; Threshold: Integer): Integer;
var
  Count: Integer;
  V: Integer;
begin
  Count := 0;
  for V in ASet do
    if V > Threshold then
      Inc(Count);
  Result := Count;
end;

var
  Set1, Set2: TIntSet;
  Count1, Count2: Integer;
begin
  Set1 := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];
  Set2 := [11, 12, 13, 14, 15, 16, 17, 18, 19, 20];

  Count1 := THelper.CountGreater(Set1, 5);
  Writeln('Set1: ', Count1);

  Count2 := THelper.CountGreater(Set2, 15);
  Writeln('Set2: ', Count2);
end.

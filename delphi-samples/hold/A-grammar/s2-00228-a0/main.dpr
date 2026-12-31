program SetGreaterThan;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TNumbers = (One, Two, Three);
  TSetHelper = class
  public
    class function CountGreaterThan<T>(const Numbers: set of T; Value: T): Integer; static;
  end;

{ TSetHelper }

class function TSetHelper.CountGreaterThan<T>(const Numbers: set of T; Value: T): Integer; static;
var
  Count: Integer;
  N: T;
begin
  Count := 0;
  for N in Numbers do
    if N > Value then
      Inc(Count);
  Result := Count;
end;

var
  MyNumbers: set of TNumbers;
begin
  MyNumbers := [One, Two, Three];
  Writeln(TSetHelper.CountGreaterThan(MyNumbers, Two));
end.

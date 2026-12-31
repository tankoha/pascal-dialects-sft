program CountEvenOdd;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TIsEven = reference to function(N: Integer): Boolean;

procedure CountNumbers(IsEven: TIsEven; A: array of Integer; out Even, Odd: Integer);
var
  i: Integer;
begin
  Even := 0;
  Odd := 0;
  for i := Low(A) to High(A) do
    if IsEven(A[i]) then
      Inc(Even)
    else
      Inc(Odd);
end;

var
  Numbers: array[0..4] of Integer;
  Even, Odd: Integer;
begin
  Numbers[0] := 1;
  Numbers[1] := 2;
  Numbers[2] := 3;
  Numbers[3] := 4;
  Numbers[4] := 5;

  CountNumbers(function(N: Integer): Boolean begin Result := (N mod 2 = 0); end, Numbers, Even, Odd);

  Writeln('Even: ', Even);
  Writeln('Odd: ', Odd);
end.

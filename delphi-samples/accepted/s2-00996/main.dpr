program GCDAndLCM;
{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TMath = record
    class function GCD(a, b: Integer): Integer; static;
    class function LCM(a, b: Integer): Integer; static;
  end;

class function TMath.GCD(a, b: Integer): Integer;
var
  temp: Integer;
begin
  while b <> 0 do
  begin
    temp := b;
    b := a mod b;
    a := temp;
  end;
  Result := a;
end;

class function TMath.LCM(a, b: Integer): Integer;
begin
  Result := a * b div GCD(a, b);
end;

var
  a, b: Integer;
begin
  ReadLn(a, b);
  WriteLn('GCD: ', TMath.GCD(a, b));
  WriteLn('LCM: ', TMath.LCM(a, b));
end.

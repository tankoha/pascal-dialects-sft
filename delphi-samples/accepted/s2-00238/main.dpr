program GCDCalculator;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  IMath = interface
    ['{12345678-1234-1234-1234-123456789ABC}']
    function GCD(A, B: Integer): Integer;
  end;

  TMathImpl = class(TInterfacedObject, IMath)
  public
    function GCD(A, B: Integer): Integer;
  end;

function TMathImpl.GCD(A, B: Integer): Integer;
var
  X, Y: Integer;
begin
  X := A; Y := B;
  while Y <> 0 do
  begin
    X := Y;
    Y := X mod Y;
  end;
  Result := X;
end;

var
  Math: IMath;
  A, B: Integer;
begin
  Math := TMathImpl.Create;
  try
    A := 48; B := 18;
    WriteLn('GCD(', A, ', ', B, ') = ', Math.GCD(A, B));
  finally
    Math := nil;
  end;
end.

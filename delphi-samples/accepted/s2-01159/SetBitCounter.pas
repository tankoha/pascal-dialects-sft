unit SetBitCounter;

interface

uses
  System.SysUtils;

type
  TTestCase = (Zero, One, Two, Three);

function CountSetBits(Value: Integer): Integer;

implementation

function CountSetBits(Value: Integer): Integer;
var
  Count: Integer;
begin
  Count := 0;
  while Value <> 0 do
  begin
    Count := Count + (Value and 1);
    Value := Value shr 1;
  end;
  Result := Count;
end;

end.

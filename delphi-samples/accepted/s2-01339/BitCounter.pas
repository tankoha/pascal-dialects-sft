unit BitCounter;

interface

type
  TBitCounter = class
  public
    class function CountBits(value: Integer): Integer; static;
  end;

implementation

class function TBitCounter.CountBits(value: Integer): Integer;
begin
  Result := 0;
  var temp := value;
  while temp <> 0 do
  begin
    if (temp and 1) = 1 then
      Inc(Result);
    temp := temp shr 1;
  end;
end;

end.

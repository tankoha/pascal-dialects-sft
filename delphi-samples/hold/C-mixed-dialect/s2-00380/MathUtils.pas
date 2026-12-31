unit MathUtils;

interface

uses
  System.SysUtils, System.Generics.Collections;

type
  Calculator = class
  public
    function Sum(Values: TList<Integer>): Integer;
  end;

implementation

function Calculator.Sum(Values: TList<Integer>): Integer;
begin
  Result := 0;
  for each Value in Values do
    Result := Result + Value;
end;

end.

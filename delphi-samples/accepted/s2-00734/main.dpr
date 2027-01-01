program ComputeDifferences;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes;

type
  TIntArray = array of Integer;
  Sequence = class
  public
    function Compute(const Values: TIntArray): TIntArray; virtual; abstract;
  end;

  DifferenceSequence = class(Sequence)
  public
    function Compute(const Values: TIntArray): TIntArray; override;
  end;

{ DifferenceSequence }

function DifferenceSequence.Compute(const Values: TIntArray): TIntArray;
var
  i: Integer;
  Differences: TIntArray;
begin
  SetLength(Differences, Length(Values) - 1);
  for i := 0 to Length(Differences) - 1 do
    Differences[i] := Abs(Values[i + 1] - Values[i]);
  Result := Differences;
end;

var
  Count: Integer;
  Values: TIntArray;
  Result: TIntArray;
  i: Integer;
begin
  ReadLn(Count);
  SetLength(Values, Count);
  for i := 0 to Count - 1 do
    Read(Values[i]);

  var seq := DifferenceSequence.Create;
  try
    Result := seq.Compute(Values);
    for i := 0 to Length(Result) - 1 do
      Writeln(Result[i]);
  finally
    seq.Free;
  end;
end.

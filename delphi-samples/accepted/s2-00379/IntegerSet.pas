unit IntegerSet;

interface

type
  TIntegerSet = record
    Data: array[1..100] of Boolean;
    procedure Add(N: Integer);
    function Contains(N: Integer): Boolean;
  end;

implementation

procedure TIntegerSet.Add(N: Integer);
begin
  if (N >= 1) and (N <= 100) then
    Data[N] := True;
end;

function TIntegerSet.Contains(N: Integer): Boolean;
begin
  Result := (N >= 1) and (N <= 100) and Data[N];
end;

end.

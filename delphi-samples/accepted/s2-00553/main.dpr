program GeneratePrimes;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TPrimes = class
  public
    function Generate(limit: Integer): TList<Integer>;
  end;

{ TPrimes }

function TPrimes.Generate(limit: Integer): TList<Integer>;
var
  sieve: array of Boolean;
  i, j: Integer;
  resultList: TList<Integer>;
begin
  if limit < 2 then
    Exit(nil);

  SetLength(sieve, limit + 1);
  for i := 2 to limit do
    sieve[i] := True;

  for i := 2 to Trunc(Sqrt(limit)) do
    if sieve[i] then
    begin
      for j := i * i to limit do
        if j mod i = 0 then
          sieve[j] := False;
    end;

  resultList := TList<Integer>.Create;
  try
    for i := 2 to limit do
      if sieve[i] then
        resultList.Add(i);
    Result := resultList;
  except
    resultList.Free;
    raise;
  end;
end;

var
  primeGenerator: TPrimes;
  primeList: TList<Integer>;
begin
  primeGenerator := TPrimes.Create;
  try
    primeList := primeGenerator.Generate(100);
    try
      for var prime in primeList do
        Writeln(prime);
    finally
      primeList.Free;
    end;
  finally
    primeGenerator.Free;
  end;
end.

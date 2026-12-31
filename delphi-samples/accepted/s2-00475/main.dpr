program LongestRisingRun;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Collections;

type
  TRisingRun = record
    Start: Integer;
    Length: Integer;
  end;

function FindLongestRisingRun(const Numbers: TList<Integer>): TRisingRun;
var
  currentRunStart, currentRunLength: Integer;
  i: Integer;
  run: TRisingRun;
begin
  run.Length := 0;
  currentRunStart := 0;
  currentRunLength := 0;

  for i := 1 to Numbers.Count - 1 do
  begin
    if Numbers[i] > Numbers[i - 1] then
    begin
      if currentRunLength = 0 then
        currentRunStart := i - 1;

      Inc(currentRunLength);
      if currentRunLength > run.Length then
      begin
        run.Start := currentRunStart;
        run.Length := currentRunLength;
      end;
    end
    else
    begin
      currentRunLength := 0;
    end;
  end;

  Result := run;
end;

var
  Numbers: TList<Integer>;
  run: TRisingRun;
  N: Integer;
  Code: Integer;
begin
  Numbers := TList<Integer>.Create;
  try
    while not Eof do
    begin
      {$I-}
      ReadLn(N);
      {$I+}
      Code := IOResult;
      if Code <> 0 then
      begin
        Writeln('Invalid input');
        Exit;
      end;

      if Odd(N) then
        Numbers.Add(N);
    end;

    run := FindLongestRisingRun(Numbers);
    Writeln('Longest rising run starts at index ', run.Start, ' with length ', run.Length);
  finally
    Numbers.Free;
  end;
end.

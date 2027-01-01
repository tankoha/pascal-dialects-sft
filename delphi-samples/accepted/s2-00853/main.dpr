program LongestRisingRun;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TIntList = TList<Integer>;

var
  numbers: TIntList;
  currentRun: TIntList;
  maxRun: TIntList;
  value: Integer;
  i: Integer;
begin
  numbers := TIntList.Create;
  try
    while not Eof do
    begin
      ReadLn(value);
      numbers.Add(value);
    end;

    if numbers.Count = 0 then
    begin
      Writeln('0');
      Exit;
    end;

    currentRun := TIntList.Create;
    maxRun := TIntList.Create;
    currentRun.Add(numbers[0]);

    for i := 1 to numbers.Count - 1 do
    begin
      if numbers[i] > numbers[i - 1] then
      begin
        currentRun.Add(numbers[i]);
        if currentRun.Count > maxRun.Count then
        begin
          maxRun.Clear;
          for var j := 0 to currentRun.Count - 1 do
            maxRun.Add(currentRun[j]);
        end;
      end
      else
      begin
        currentRun.Clear;
        currentRun.Add(numbers[i]);
      end;
    end;

    Writeln(maxRun.Count);
    if maxRun.Count > 0 then
    begin
      Write(maxRun[0]);
      for var j := 1 to maxRun.Count - 1 do
        Write(' ', maxRun[j]);
    end;
    Writeln;
  finally
    numbers.Free;
    currentRun.Free;
    maxRun.Free;
  end;
end.

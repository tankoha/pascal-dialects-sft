program LongestRisingRun;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  EInvalidInput = class(Exception);

var
  Numbers: TList<Integer>;
  CurrentRun: Integer;
  MaxRun: Integer;
  Prev: Integer;
  Current: Integer;
  S: string;
begin
  Numbers := TList<Integer>.Create;
  try
    // Read numbers from input
    while not Eof do
    begin
      ReadLn(S);
      if not TryStrToInt(S, Current) then
        raise EInvalidInput.Create('Invalid input');
      Numbers.Add(Current);
    end;

    // Compute longest rising run
    MaxRun := 0;
    if Numbers.Count > 0 then
    begin
      Prev := Numbers[0];
      CurrentRun := 1;

      for var i := 1 to Numbers.Count - 1 do
      begin
        Current := Numbers[i];
        if Current > Prev then
        begin
          Inc(CurrentRun);
          if CurrentRun > MaxRun then
            MaxRun := CurrentRun;
        end
        else
        begin
          CurrentRun := 1;
        end;
        Prev := Current;
      end;
    end;

    Writeln(MaxRun);
  except
    on E: EInvalidInput do
      Writeln('Error: ', E.Message);
  end;
  Numbers.Free;
end.

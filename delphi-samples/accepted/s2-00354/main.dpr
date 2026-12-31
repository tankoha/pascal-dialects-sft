program FileReader;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Collections;

type
  TNumber = record
    Value: Integer;
  end;

var
  Numbers: TList<TNumber>;
  F: TextFile;
  N: TNumber;
  I: Integer;
  S: string;
begin
  Numbers := TList<TNumber>.Create;
  try
    if not FileExists('numbers.txt') then
    begin
      Writeln('Error: File not found.');
      Exit;
    end;

    AssignFile(F, 'numbers.txt');
    try
      Reset(F);

      while not Eof(F) do
      begin
        try
          ReadLn(F, S);
          if not TryStrToInt(S, I) then
            Continue;
          N.Value := I;
          Numbers.Add(N);
        except
          on E: Exception do
            Continue;
        end;
      end;

      for N in Numbers do
        Writeln(N.Value);
    finally
      CloseFile(F);
    end;
  finally
    Numbers.Free;
  end;
end.

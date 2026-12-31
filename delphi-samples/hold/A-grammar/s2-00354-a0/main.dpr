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
  File: TextFile;
  N: TNumber;
  I: Integer;
  S: string;
begin
  Numbers := TList<TNumber>.Create;
  try
    if not FileExists('numbers.txt') then
    begin
      Writeln('Error: File "numbers.txt" not found.');
      Exit;
    end;

    AssignFile(File, 'numbers.txt');
    try
      Reset(File);

      while not Eof(File) do
      begin
        try
          ReadLn(File, S);
          if not TryStrToInt(S, I) then
            Continue;
          N.Value := I;
          Numbers.Add(N);
        except
          on E: EOFError do
            Continue;
        end;
      end;

      for N in Numbers do
        Writeln(N.Value);
    finally
      CloseFile(File);
    end;
  finally
    Numbers.Free;
  end;
end.

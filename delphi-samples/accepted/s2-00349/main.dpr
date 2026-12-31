program LongestIncreasingSubsequence;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Collections;

type
  TInput = record
    Value: Integer;
    IsValid: Boolean;
  end;

var
  inputs: TList<TInput>;
  currentValue: Integer;
  validInput: Boolean;
  maxLength, currentLength: Integer;
  inputLine: string;
  inputItem: TInput;
begin
  inputs := TList<TInput>.Create;
  try
    while not Eof do
    begin
      ReadLn(inputLine);
      validInput := False;
      if inputLine <> '' then
      begin
        if TryStrToInt(inputLine, currentValue) then
        begin
          validInput := True;
          inputItem.Value := currentValue;
          inputItem.IsValid := True;
          inputs.Add(inputItem);
        end
        else
        begin
          Writeln('Error: Invalid input ', inputLine);
        end;
      end;
    end;

    maxLength := 0;
    currentLength := 0;
    for var i := 0 to inputs.Count - 1 do
    begin
      if inputs[i].IsValid then
      begin
        currentLength := 1;
        for var j := i + 1 to inputs.Count - 1 do
        begin
          if (inputs[j].IsValid) and (inputs[j].Value > inputs[j - 1].Value) then
          begin
            currentLength := currentLength + 1;
          end
          else
          begin
            break;
          end;
        end;
        if currentLength > maxLength then
        begin
          maxLength := currentLength;
        end;
      end;
    end;

    Writeln('Longest increasing subsequence length: ', maxLength);
  finally
    inputs.Free;
  end;
end.

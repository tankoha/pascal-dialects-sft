program SumList;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Variants, System.Generics.Collections;

type
  TInvalidInputException = class(Exception);
  TIntList = TList<Integer>;

var
  List: TIntList;
  Value: Integer;
  S: String;
  Sum: Integer;
begin
  List := TIntList.Create;
  try
    S := '1';
    if not TryStrToInt(S, Value) then
    begin
      raise TInvalidInputException.CreateFmt('Invalid input: %s', [S]);
    end;
    List.Add(Value);

    S := '2';
    if not TryStrToInt(S, Value) then
    begin
      raise TInvalidInputException.CreateFmt('Invalid input: %s', [S]);
    end;
    List.Add(Value);

    S := '3';
    if not TryStrToInt(S, Value) then
    begin
      raise TInvalidInputException.CreateFmt('Invalid input: %s', [S]);
    end;
    List.Add(Value);

    Sum := 0;
    for var I := 0 to List.Count - 1 do
      Sum := Sum + List[I];
    Writeln('Sum = ', Sum);
  except
    on E: Exception do
    begin
      Writeln('Error: ', E.Message);
    end;
  end;
  List.Free;
end.

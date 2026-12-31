program TestSetPairs;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections, SetPairs;

var
  Values: TList<Integer>;
begin
  Values := TList<Integer>.Create;
  try
    Values.Add(1);
    Values.Add(2);
    Values.Add(3);
    Values.Add(4);
    ApplyToPairs(
      procedure(A, B: Integer)
      begin
        WriteLn(A + B);
      end,
      Values
    );
  finally
    Values.Free;
  end;
end.

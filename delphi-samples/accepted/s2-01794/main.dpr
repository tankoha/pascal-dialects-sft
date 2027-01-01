program AverageCalculator;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TValueRecord = record
    Value: Double;
  end;

var
  Values: TList<TValueRecord>;
  VR: TValueRecord;
  Sum: Double;
  I: Integer;
begin
  Values := TList<TValueRecord>.Create;
  try
    VR.Value := 10.5; Values.Add(VR);
    VR.Value := 20.3; Values.Add(VR);
    VR.Value := 30.1; Values.Add(VR);

    Sum := 0.0;
    for I := 0 to Values.Count - 1 do
      Sum := Sum + Values[I].Value;
    WriteLn(Format('%0.1f', [Sum / Values.Count]));
  finally
    Values.Free;
  end;
end.

program NumberGeneratorDemo;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TFilterProc = reference to procedure(const Value: Integer; var Include: Boolean);
  NumberGenerator = class
  public
    function Generate(Values: TList<Integer>; Filter: TFilterProc): Integer;
  end;

function NumberGenerator.Generate(Values: TList<Integer>; Filter: TFilterProc): Integer;
begin
  Result := 0;
  for var V in Values do
  begin
    var Include := False;
    Filter(V, Include);
    if Include then
      Result := Result + V;
  end;
end;

var
  Generator: NumberGenerator;
  Numbers: TList<Integer>;
begin
  Generator := NumberGenerator.Create;
  try
    Numbers := TList<Integer>.Create;
    try
      Numbers.Add(1);
      Numbers.Add(2);
      Numbers.Add(3);
      Numbers.Add(4);
      Numbers.Add(5);
      Numbers.Add(6);

      Writeln('Sum of even numbers: ',
        Generator.Generate(Numbers,
          procedure(const Value: Integer; var Include: Boolean)
          begin
            Include := Odd(Value) = False;
          end));
    finally
      Numbers.Free;
    end;
  finally
    Generator.Free;
  end;
end.

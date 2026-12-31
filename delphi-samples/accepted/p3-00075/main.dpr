program CountDigits;
{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  IDigitCounter = interface
    function CountDigits(Number: Integer): Integer;
  end;

  TDigitCounter = class(TInterfacedObject, IDigitCounter)
  public
    function CountDigits(Number: Integer): Integer;
  end;

{ TDigitCounter }

function TDigitCounter.CountDigits(Number: Integer): Integer;
var
  Temp: Integer;
  Count: Integer;
begin
  Temp := Abs(Number);
  Count := 0;
  while Temp > 0 do
  begin
    Temp := Temp div 10;
    Inc(Count);
  end;
  Result := Count;
end;

var
  Counter: IDigitCounter;
  Number: Integer;
  TotalDigits: Integer;
  Code: Integer;
  ValidInput: Boolean;
begin
  Counter := TDigitCounter.Create;
  TotalDigits := 0;
  ValidInput := True;
  {$I-}
  while not Eof do
  begin
    ReadLn(Number);
    Code := IOResult;
    if Code <> 0 then
    begin
      Writeln('Invalid input');
      ValidInput := False;
    end
    else
      TotalDigits := TotalDigits + Counter.CountDigits(Number);
  end;
  {$I+}
  if ValidInput then
    Writeln('Total digits:', TotalDigits);
end.

program NumberFormatter;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TNumberFormatter = class
  public
    function Format(Value: Integer): string; virtual; abstract;
  end;

  TBinaryFormatter = class(TNumberFormatter)
  public
    function Format(Value: Integer): string; override;
  end;

  THexFormatter = class(TNumberFormatter)
  public
    function Format(Value: Integer): string; override;
  end;

{ TBinaryFormatter }

function TBinaryFormatter.Format(Value: Integer): string;
var
  Binary: string;
  i: Integer;
begin
  Binary := '';
  i := Value;
  while i > 0 do
  begin
    Binary := Char(Ord('0') + (i mod 2)) + Binary;
    i := i div 2;
  end;
  if Binary = '' then
    Binary := '0';
  Result := Binary.PadLeft(8, '0');
end;

{ THexFormatter }

function THexFormatter.Format(Value: Integer): string;
begin
  Result := IntToHex(Value, 2).PadLeft(8, '0');
end;

var
  BinaryFormatter: TBinaryFormatter;
  HexFormatter: THexFormatter;
  Numbers: array[0..2] of Integer;
begin
  Numbers[0] := 5;
  Numbers[1] := 77;
  Numbers[2] := 255;

  BinaryFormatter := TBinaryFormatter.Create;
  try
    HexFormatter := THexFormatter.Create;
    try
      for var i := 0 to High(Numbers) do
      begin
        Write(Numbers[i], ' = ');
        Write(BinaryFormatter.Format(Numbers[i]), ' = ');
        WriteLn(HexFormatter.Format(Numbers[i]));
      end;
    finally
      HexFormatter.Free;
    end;
  finally
    BinaryFormatter.Free;
  end;
end.

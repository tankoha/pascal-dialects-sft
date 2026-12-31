program NumberFormatter;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TNumberFormatter = class
  public
    function Format(Number: Integer): string; virtual; abstract;
  end;

  TBinaryFormatter = class(TNumberFormatter)
  public
    function Format(Number: Integer): string; override;
  end;

  THexFormatter = class(TNumberFormatter)
  public
    function Format(Number: Integer): string; override;
  end;

{ TBinaryFormatter }

function TBinaryFormatter.Format(Number: Integer): string;
var
  S: string;
  I: Integer;
begin
  S := '';
  for I := 7 downto 0 do
    if (Number and (1 shl I)) <> 0 then
      S := S + '1'
    else
      S := S + '0';
  Result := S.PadLeft(8, '0');
end;

{ THexFormatter }

function THexFormatter.Format(Number: Integer): string;
begin
  Result := IntToHex(Number, 2).PadLeft(8, '0').ToUpper;
end;

var
  Numbers: array[0..2] of Integer = (5, 77, 255);
  BinaryFormatter: TBinaryFormatter;
  HexFormatter: THexFormatter;
  I: Integer;
begin
  BinaryFormatter := TBinaryFormatter.Create;
  try
    HexFormatter := THexFormatter.Create;
    try
      for I := 0 to High(Numbers) do
      begin
        Writeln(Numbers[I], ' = ', BinaryFormatter.Format(Numbers[I]), ' = ', HexFormatter.Format(Numbers[I]));
      end;
    finally
      HexFormatter.Free;
    end;
  finally
    BinaryFormatter.Free;
  end;
end.

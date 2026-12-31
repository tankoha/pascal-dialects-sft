program SumOfDigits;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  Number = class
  public
    function SumOfDigits: Integer; virtual;
  end;

  StringNumber = class(Number)
  private
    FValue: string;
  public
    constructor Create(AValue: string);
    function SumOfDigits: Integer; override;
  end;

{ Number }

function Number.SumOfDigits: Integer;
begin
  Result := 0;
end;

{ StringNumber }

constructor StringNumber.Create(AValue: string);
begin
  inherited Create;
  FValue := AValue;
end;

function StringNumber.SumOfDigits: Integer;
var
  I: Integer;
  Digit: Char;
begin
  Result := 0;
  for I := 1 to Length(FValue) do
  begin
    Digit := FValue[I];
    if (Digit >= '0') and (Digit <= '9') then
      Result := Result + (Ord(Digit) - Ord('0'));
  end;
end;

var
  SN: StringNumber;
begin
  SN := StringNumber.Create('12345');
  try
    Writeln(SN.SumOfDigits);
  finally
    SN.Free;
  end;
end.

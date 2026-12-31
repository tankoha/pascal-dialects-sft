program NumberFormatters;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  NumberFormatter = class
  public
    function FormatNumber(AValue: Integer): string; virtual;
  end;

  DecimalFormatter = class(NumberFormatter)
  public
    function FormatNumber(AValue: Integer): string; override;
  end;

  HexFormatter = class(NumberFormatter)
  public
    function FormatNumber(AValue: Integer): string; override;
  end;

{ NumberFormatter }

function NumberFormatter.FormatNumber(AValue: Integer): string;
begin
  Result := 'Base NumberFormatter';
end;

{ DecimalFormatter }

function DecimalFormatter.FormatNumber(AValue: Integer): string;
begin
  Result := IntToStr(AValue);
end;

{ HexFormatter }

function HexFormatter.FormatNumber(AValue: Integer): string;
begin
  Result := IntToHex(AValue, 2);
end;

var
  Decimal: DecimalFormatter;
  Hex: HexFormatter;
begin
  Decimal := DecimalFormatter.Create;
  try
    Hex := HexFormatter.Create;
    try
      Writeln(Decimal.FormatNumber(255));
      Writeln(Hex.FormatNumber(255));
    finally
      Hex.Free;
    end;
  finally
    Decimal.Free;
  end;
end.

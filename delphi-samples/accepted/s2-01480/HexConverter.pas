unit HexConverter;

interface

type
  THexConverter = class
  public
    procedure ConvertAndPrint;
  end;

implementation

uses
  System.SysUtils;

procedure THexConverter.ConvertAndPrint;
var
  Number: Integer;
begin
  while not Eof do
  begin
    ReadLn(Number);
    WriteLn('0x' + IntToHex(Number, 8).ToUpper);
  end;
end;

end.

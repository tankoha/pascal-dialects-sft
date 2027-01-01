program BoxRecords;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TIntBox = record
  private
    FValue: Integer;
  public
    constructor Create(AValue: Integer);
    function ToString: string;
  end;

  TStrBox = record
  private
    FValue: string;
  public
    constructor Create(AValue: string);
    function ToString: string;
  end;

constructor TIntBox.Create(AValue: Integer);
begin
  FValue := AValue;
end;

function TIntBox.ToString: string;
begin
  Result := IntToStr(FValue);
end;

constructor TStrBox.Create(AValue: string);
begin
  FValue := AValue;
end;

function TStrBox.ToString: string;
begin
  Result := FValue;
end;

var
  IntBox: TIntBox;
  StrBox: TStrBox;
begin
  IntBox := TIntBox.Create(42);
  Writeln(IntBox.ToString);

  StrBox := TStrBox.Create('Hello');
  Writeln(StrBox.ToString);
end.

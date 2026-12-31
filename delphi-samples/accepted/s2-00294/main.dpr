program ReadNumbers;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Collections;

type
  TNumberList = class
  private
    FNumbers: TList<Integer>;
  public
    constructor Create;
    destructor Destroy; override;
    procedure AddNumber(N: Integer);
    function GetSum: Integer;
  end;

constructor TNumberList.Create;
begin
  FNumbers := TList<Integer>.Create;
end;

destructor TNumberList.Destroy;
begin
  FNumbers.Free;
  inherited;
end;

procedure TNumberList.AddNumber(N: Integer);
begin
  FNumbers.Add(N);
end;

function TNumberList.GetSum: Integer;
begin
  Result := 0;
  for var N in FNumbers do
    Result := Result + N;
end;

var
  Numbers: TNumberList;
begin
  Numbers := TNumberList.Create;
  try
    Numbers.AddNumber(1);
    Numbers.AddNumber(2);
    Numbers.AddNumber(3);
    Writeln('Sum: ', Numbers.GetSum);
  finally
    Numbers.Free;
  end;
end.

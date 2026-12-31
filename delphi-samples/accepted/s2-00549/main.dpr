program MatrixOperations;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Collections;

type
  TMatrix = class
  private
    FRows, FCols: Integer;
    FData: array of array of Integer;
  public
    constructor Create(Rows, Cols: Integer);
    destructor Destroy; override;
    procedure SetElement(Row, Col: Integer; Value: Integer);
    function GetElement(Row, Col: Integer): Integer;
    function Add(const Other: TMatrix): TMatrix;
    function Subtract(const Other: TMatrix): TMatrix;
    function Multiply(const Other: TMatrix): TMatrix;
    function Describe: string;
  end;

{ TMatrix }

constructor TMatrix.Create(Rows, Cols: Integer);
begin
  FRows := Rows;
  FCols := Cols;
  SetLength(FData, Rows, Cols);
end;

destructor TMatrix.Destroy;
begin
  inherited;
  // FData is automatically freed by SetLength
end;

procedure TMatrix.SetElement(Row, Col: Integer; Value: Integer);
begin
  if (Row >= 0) and (Row < FRows) and (Col >= 0) and (Col < FCols) then
    FData[Row, Col] := Value;
end;

function TMatrix.GetElement(Row, Col: Integer): Integer;
begin
  Result := FData[Row, Col];
end;

function TMatrix.Add(const Other: TMatrix): TMatrix;
var
  ResultMatrix: TMatrix;
  R, C: Integer;
begin
  ResultMatrix := TMatrix.Create(FRows, FCols);
  try
    for R := 0 to FRows - 1 do
      for C := 0 to FCols - 1 do
        ResultMatrix.SetElement(R, C, FData[R, C] + Other.FData[R, C]);
    Result := ResultMatrix;
  except
    ResultMatrix.Free;
    raise;
  end;
end;

function TMatrix.Subtract(const Other: TMatrix): TMatrix;
var
  ResultMatrix: TMatrix;
  R, C: Integer;
begin
  ResultMatrix := TMatrix.Create(FRows, FCols);
  try
    for R := 0 to FRows - 1 do
      for C := 0 to FCols - 1 do
        ResultMatrix.SetElement(R, C, FData[R, C] - Other.FData[R, C]);
    Result := ResultMatrix;
  except
    ResultMatrix.Free;
    raise;
  end;
end;

function TMatrix.Multiply(const Other: TMatrix): TMatrix;
var
  ResultMatrix: TMatrix;
  R, C, K: Integer;
begin
  if FCols <> Other.FRows then
    raise Exception.Create('Matrix dimensions do not match for multiplication');
  ResultMatrix := TMatrix.Create(FRows, Other.FCols);
  try
    for R := 0 to FRows - 1 do
      for C := 0 to Other.FCols - 1 do
      begin
        ResultMatrix.FData[R, C] := 0;
        for K := 0 to FCols - 1 do
          ResultMatrix.FData[R, C] := ResultMatrix.FData[R, C] + FData[R, K] * Other.FData[K, C];
      end;
    Result := ResultMatrix;
  except
    ResultMatrix.Free;
    raise;
  end;
end;

function TMatrix.Describe: string;
var
  R, C: Integer;
  S: TStringBuilder;
begin
  S := TStringBuilder.Create;
  try
    for R := 0 to FRows - 1 do
    begin
      for C := 0 to FCols - 1 do
      begin
        if C > 0 then
          S.Append(' ');
        S.Append(FData[R, C].ToString);
      end;
      S.AppendLine;
    end;
    Result := S.ToString;
  finally
    S.Free;
  end;
end;

var
  M1, M2, M3, M4, M5: TMatrix;
begin
  M1 := TMatrix.Create(2, 2);
  M1.SetElement(0, 0, 1); M1.SetElement(0, 1, 2);
  M1.SetElement(1, 0, 3); M1.SetElement(1, 1, 4);

  M2 := TMatrix.Create(2, 2);
  M2.SetElement(0, 0, 5); M2.SetElement(0, 1, 6);
  M2.SetElement(1, 0, 7); M2.SetElement(1, 1, 8);

  M3 := M1.Add(M2);
  try
    Writeln('M1 + M2:');
    Writeln(M3.Describe);
  finally
    M3.Free;
  end;

  M4 := M1.Subtract(M2);
  try
    Writeln('M1 - M2:');
    Writeln(M4.Describe);
  finally
    M4.Free;
  end;

  M5 := M1.Multiply(M2);
  try
    Writeln('M1 * M2:');
    Write(M5.Describe);
  finally
    M5.Free;
  end;

  M1.Free;
  M2.Free;
end.

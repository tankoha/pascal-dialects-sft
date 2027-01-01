program MatrixExample;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes;

type
  IMatrix = interface
    function GetValue(Row, Col: Integer): Integer;
    procedure SetValue(Row, Col: Integer; Value: Integer);
    function GetRows: Integer;
    function GetCols: Integer;
  end;

  EMatrixError = class(Exception);

  TMatrix = class(TInterfacedObject, IMatrix)
  private
    FData: array of array of Integer;
    FRows, FCols: Integer;
  public
    constructor Create(Rows, Cols: Integer);
    destructor Destroy; override;
    function GetValue(Row, Col: Integer): Integer;
    procedure SetValue(Row, Col: Integer; Value: Integer);
    function GetRows: Integer;
    function GetCols: Integer;
  end;

constructor TMatrix.Create(Rows, Cols: Integer);
begin
  if (Rows <= 0) or (Cols <= 0) then
    raise EMatrixError.Create('Invalid matrix dimensions');
  FRows := Rows;
  FCols := Cols;
  SetLength(FData, FRows);
  for var i := 0 to FRows - 1 do
    SetLength(FData[i], FCols);
end;

destructor TMatrix.Destroy;
begin
  inherited;
end;

function TMatrix.GetValue(Row, Col: Integer): Integer;
begin
  if (Row < 0) or (Row >= FRows) or (Col < 0) or (Col >= FCols) then
    raise EMatrixError.Create('Index out of range');
  Result := FData[Row][Col];
end;

procedure TMatrix.SetValue(Row, Col: Integer; Value: Integer);
begin
  if (Row < 0) or (Row >= FRows) or (Col < 0) or (Col >= FCols) then
    raise EMatrixError.Create('Index out of range');
  FData[Row][Col] := Value;
end;

function TMatrix.GetRows: Integer;
begin
  Result := FRows;
end;

function TMatrix.GetCols: Integer;
begin
  Result := FCols;
end;

var
  Matrix: IMatrix;
  Rows, Cols: Integer;
begin
  try
    Rows := 2;
    Cols := 3;
    Matrix := TMatrix.Create(Rows, Cols);
    try
      Matrix.SetValue(0, 0, 1);
      Matrix.SetValue(0, 1, 2);
      Matrix.SetValue(0, 2, 3);
      Matrix.SetValue(1, 0, 4);
      Matrix.SetValue(1, 1, 5);
      Matrix.SetValue(1, 2, 6);

      Writeln('Matrix contents:');
      for var r := 0 to Matrix.GetRows - 1 do
      begin
        for var c := 0 to Matrix.GetCols - 1 do
          Write(Matrix.GetValue(r, c):4);
        Writeln;
      end;
    finally
      Matrix := nil;
    end;
  except
    on E: Exception do
      Writeln('Error: ', E.Message);
  end;
end.

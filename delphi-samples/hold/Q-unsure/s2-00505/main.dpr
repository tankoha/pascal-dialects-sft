program MatrixPrint;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TMatrix = class
  private
    FData: TList<TList<Integer>>;
  public
    constructor Create(Rows, Cols: Integer);
    destructor Destroy; override;
    procedure SetValue(Row, Col: Integer; Value: Integer);
    function Get(Row, Col: Integer): Integer;
    procedure Print;
  end;

{ TMatrix }

constructor TMatrix.Create(Rows, Cols: Integer);
var
  I: Integer;
  RowList: TList<Integer>;
begin
  FData := TList<TList<Integer>>.Create;
  for I := 0 to Rows - 1 do
  begin
    RowList := TList<Integer>.Create;
    RowList.AddRange(TList<Integer>.Create(Cols));
    FData.Add(RowList);
  end;
end;

destructor TMatrix.Destroy;
var
  I: Integer;
begin
  for I := 0 to FData.Count - 1 do
    FData[I].Free;
  FData.Free;
  inherited;
end;

procedure TMatrix.SetValue(Row, Col: Integer; Value: Integer);
begin
  FData[Row][Col] := Value;
end;

function TMatrix.Get(Row, Col: Integer): Integer;
begin
  Result := FData[Row][Col];
end;

procedure TMatrix.Print;
var
  I, J: Integer;
begin
  for I := 0 to FData.Count - 1 do
  begin
    for J := 0 to FData[I].Count - 1 do
      Write(FData[I][J]:4);
    Writeln;
  end;
end;

var
  Matrix: TMatrix;
begin
  Matrix := TMatrix.Create(3, 3);
  try
    Matrix.SetValue(0, 0, 1); Matrix.SetValue(0, 1, 2); Matrix.SetValue(0, 2, 3);
    Matrix.SetValue(1, 0, 4); Matrix.SetValue(1, 1, 5); Matrix.SetValue(1, 2, 6);
    Matrix.SetValue(2, 0, 7); Matrix.SetValue(2, 1, 8); Matrix.SetValue(2, 2, 9);
    Matrix.Print;
  finally
    Matrix.Free;
  end;
end.

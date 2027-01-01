program MatrixProgram;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  Matrix = class
  private
    FData: array of array of Integer;
  public
    constructor Create(Rows, Cols: Integer);
    destructor Destroy; override;
    procedure SetValue(Row, Col: Integer; Value: Integer);
    function GetValue(Row, Col: Integer): Integer;
    procedure Print;
  end;

{ Matrix }

constructor Matrix.Create(Rows, Cols: Integer);
var
  I: Integer;
begin
  SetLength(FData, Rows, Cols);
  for I := 0 to Rows - 1 do
    FillChar(FData[I][0], Cols * SizeOf(Integer), 0);
end;

destructor Matrix.Destroy;
begin
  // Cleanup code if needed
end;

procedure Matrix.SetValue(Row, Col: Integer; Value: Integer);
begin
  FData[Row, Col] := Value;
end;

function Matrix.GetValue(Row, Col: Integer): Integer;
begin
  Result := FData[Row, Col];
end;

procedure Matrix.Print;
var
  I, J: Integer;
begin
  for I := 0 to Length(FData) - 1 do
  begin
    for J := 0 to Length(FData[I]) - 1 do
    begin
      Write(FData[I, J]);
      if J < Length(FData[I]) - 1 then
        Write(' ');
    end;
    Writeln;
  end;
end;

var
  Mat: Matrix;
begin
  Mat := Matrix.Create(2, 3);
  Mat.SetValue(0, 0, 1);
  Mat.SetValue(0, 1, 2);
  Mat.SetValue(0, 2, 3);
  Mat.SetValue(1, 0, 4);
  Mat.SetValue(1, 1, 5);
  Mat.SetValue(1, 2, 6);

  Mat.Print;

  Mat.Free;
end.

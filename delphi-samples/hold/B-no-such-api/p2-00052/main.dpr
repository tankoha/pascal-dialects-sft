program MatrixSum;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections, System.Generics.Defaults;

type
  TMatrix<T> = record
    Data: array of array of T;
    Rows, Cols: Integer;

    procedure Fill(start: T);
    procedure Print;
    function Sum: T;
  end;

{ TMatrix<T> }

procedure TMatrix<T>.Fill(start: T);
var
  I, J: Integer;
  Value: T;
begin
  SetLength(Data, Rows, Cols);
  Value := start;
  for I := 0 to Rows - 1 do
  begin
    for J := 0 to Cols - 1 do
    begin
      Data[I, J] := Value;
      Inc(Value);
    end;
  end;
end;

procedure TMatrix<T>.Print;
var
  I, J: Integer;
begin
  for I := 0 to Rows - 1 do
  begin
    for J := 0 to Cols - 1 do
      Write(Data[I, J]:5);
    Writeln;
  end;
end;

function TMatrix<T>.Sum: T;
var
  I, J: Integer;
  Total: T;
begin
  Total := Default(T);
  for I := 0 to Rows - 1 do
    for J := 0 to Cols - 1 do
      Total := TComparer<T>.Default.Add(Total, Data[I, J]);
  Result := Total;
end;

var
  M: TMatrix<Integer>;
begin
  M.Rows := 3;
  M.Cols := 3;
  M.Fill(1);
  M.Print;
  Writeln('Sum = ', M.Sum);
end.

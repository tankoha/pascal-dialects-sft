program MatrixTranspose;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TMatrix = array of array of Integer;

var
  Lines: TList<string>;
  Matrix: TMatrix;
  Transposed: TMatrix;
  I, J: Integer;
  Row: TArray<string>;
begin
  Lines := TList<string>.Create;
  try
    Lines.Add('1 2 3');
    Lines.Add('4 5 6');
    Lines.Add('7 8 9');

    SetLength(Matrix, 3, 3);
    for I := 0 to 2 do
    begin
      Row := Lines[I].Split([' ']);
      for J := 0 to 2 do
        Matrix[I, J] := StrToInt(Row[J]);
    end;

    SetLength(Transposed, 3, 3);
    for I := 0 to 2 do
      for J := 0 to 2 do
        Transposed[I, J] := Matrix[J, I];

    for I := 0 to 2 do
    begin
      for J := 0 to 2 do
        Write(Transposed[I, J]:4);
      Writeln;
    end;
  finally
    Lines.Free;
  end;
end.

program MatrixOperations;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TMatrix = TList<TList<Integer>>;

var
  Matrix1, Matrix2, Result: TMatrix;
  Row, Col, i: Integer;
  Value: Integer;
begin
  Matrix1 := TMatrix.Create;
  try
    Matrix1.Add(TList<Integer>.Create);
    try
      Matrix1[0].Add(1);
      Matrix1[0].Add(2);
      Matrix1.Add(TList<Integer>.Create);
      try
        Matrix1[1].Add(3);
        Matrix1[1].Add(4);

        Matrix2 := TMatrix.Create;
        try
          Matrix2.Add(TList<Integer>.Create);
          try
            Matrix2[0].Add(5);
            Matrix2[0].Add(6);
            Matrix2.Add(TList<Integer>.Create);
            try
              Matrix2[1].Add(7);
              Matrix2[1].Add(8);

              // Compute matrix product
              Result := TMatrix.Create;
              try
                for Row := 0 to 1 do
                begin
                  Result.Add(TList<Integer>.Create);
                  try
                    for Col := 0 to 1 do
                    begin
                      Value := 0;
                      for i := 0 to 1 do
                        Value := Value + Matrix1[Row][i] * Matrix2[i][Col];
                      Result[Row].Add(Value);
                    end;

                    // Print result
                    for Row := 0 to 1 do
                    begin
                      for Col := 0 to 1 do
                        Write(Result[Row][Col]:4);
                      Writeln;
                    end;
                  finally
                    Result[Row].Free;
                  end;
                finally
                  Result.Free;
                end;
              finally
                Matrix2[1].Free;
              end;
            finally
              Matrix2[0].Free;
            end;
            Matrix2.Free;
          finally
            Matrix2.Free;
          end;
        finally
          Matrix2.Free;
        end;
      finally
        Matrix1[1].Free;
      end;
    finally
      Matrix1[0].Free;
    end;
  finally
    Matrix1.Free;
  end;
end.

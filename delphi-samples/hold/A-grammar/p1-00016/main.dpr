program LineLengths;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections, System.Generics.Defaults;

type
  TLineLength = record
    Length: Integer;
    Count: Integer;
  end;

  TLineLengthComparer = class(TComparer<TLineLength>)
  public
    function Compare(const Left, Right: TLineLength): Integer; override;
  end;

var
  Text: string;
  Lines: TList<string>;
  Lengths: TList<TLineLength>;
  I, J: Integer;
  Found: Boolean;
  Comparer: TLineLengthComparer;
  LineEndings: TArray<string>;
begin
  LineEndings := ['#10', '#13'];
  Text := 'Hello' + LineEnding + 'World' + LineEnding + 'Delphi' + LineEnding;
  Writeln(Text);

  Lines := Text.Split(LineEndings) as TList<string>;

  Lengths := TList<TLineLength>.Create;
  try
    for I := 0 to Lines.Count - 1 do
    begin
      Found := False;
      for J := 0 to Lengths.Count - 1 do
      begin
        if Lengths[J].Length = Lines[I].Length then
        begin
          Lengths[J].Count := Lengths[J].Count + 1;
          Found := True;
          Break;
        end;
      end;
      if not Found then
      begin
        Lengths.Add(TLineLength.Create);
        Lengths[Lengths.Count - 1].Length := Lines[I].Length;
        Lengths[Lengths.Count - 1].Count := 1;
      end;
    end;

    Comparer := TLineLengthComparer.Create;
    try
      Lengths.Sort(Comparer);
      for I := 0 to Lengths.Count - 1 do
        Writeln(Format('Length %d: %d lines', [Lengths[I].Length, Lengths[I].Count]));
    finally
      Comparer.Free;
    end;
  finally
    Lengths.Free;
  end;
end.

{ TLineLengthComparer }

function TLineLengthComparer.Compare(const Left, Right: TLineLength): Integer;
begin
  Result := Right.Length - Left.Length; // Descending order
end;

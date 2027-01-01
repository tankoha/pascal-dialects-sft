program IntHolderList;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TIntHolder = class
  private
    FValue: Integer;
  public
    constructor Create(Value: Integer);
    property Value: Integer read FValue;
  end;

constructor TIntHolder.Create(Value: Integer);
begin
  FValue := Value;
end;

var
  List: TList<TIntHolder>;
  Holder: TIntHolder;
begin
  List := TList<TIntHolder>.Create;
  try
    List.Add(TIntHolder.Create(10));
    List.Add(TIntHolder.Create(20));
    List.Add(TIntHolder.Create(30));

    for var i := 0 to List.Count - 1 do
    begin
      Holder := List[i];
      try
        Writeln(Holder.Value);
      finally
        Holder.Free;
      end;
    end;
  finally
    List.Free;
  end;
end.

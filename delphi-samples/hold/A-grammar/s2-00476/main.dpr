program ExtendTList;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TList<T> = class
  private
    FCount: Integer;
  public
    constructor Create;
    procedure Add(Item: T);
    function GetEnumerator: TEnumerator<T>;
    property Count: Integer read FCount;
    procedure Free;
    procedure PrintAll(PrintProc: TProc<T>);
  end;

type
  TProc<T> = reference to procedure(const Value: T);

procedure TList<T>.PrintAll(PrintProc: TProc<T>);
var
  Enumerator: TEnumerator<T>;
begin
  Enumerator := GetEnumerator;
  try
    while Enumerator.MoveNext do
      PrintProc(Enumerator.Current);
  finally
    Enumerator.Free;
  end;
end;

var
  List: TList<Integer>;
begin
  List := TList<Integer>.Create;
  try
    List.Add(1);
    List.Add(2);
    List.Add(3);
    List.PrintAll(
      procedure(const Item: Integer)
      begin
        Writeln(Item);
      end);
  finally
    List.Free;
  end;
end.

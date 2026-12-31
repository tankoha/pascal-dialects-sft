program ContainerDemo;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  EIndexOutOfRange = class(Exception)
  end;

  TContainer<T> = class
  private
    FData: array of T;
  public
    constructor Create(const Values: array of T);
    destructor Destroy; override;
    procedure Swap(Index1, Index2: Integer);
  end;

{ TContainer<T> }

constructor TContainer<T>.Create(const Values: array of T);
begin
  SetLength(FData, Length(Values));
  Move(Values[0], FData[0], Length(Values) * SizeOf(T));
end;

destructor TContainer<T>.Destroy;
begin
  inherited;
end;

procedure TContainer<T>.Swap(Index1, Index2: Integer);
begin
  if (Index1 < 0) or (Index1 >= Length(FData)) or
     (Index2 < 0) or (Index2 >= Length(FData)) then
    raise EIndexOutOfRange.Create('Index out of range');
  FData[Index1] := FData[Index1] XOR FData[Index2];
  FData[Index2] := FData[Index1] XOR FData[Index2];
  FData[Index1] := FData[Index1] XOR FData[Index2];
end;

var
  Container: TContainer<Integer>;
  Data: array[0..2] of Integer = (1, 2, 3);
begin
  Container := TContainer<Integer>.Create(Data);
  try
    Writeln('Before swap: ', Container.FData[0], ' ', Container.FData[1], ' ', Container.FData[2]);
    Container.Swap(0, 2);
    Writeln('After swap: ', Container.FData[0], ' ', Container.FData[1], ' ', Container.FData[2]);

    try
      Container.Swap(0, 3); // This should raise an exception
    except
      on E: EIndexOutOfRange do
        Writeln('Exception caught: ', E.Message);
    end;
  finally
    Container.Free;
  end;
end.

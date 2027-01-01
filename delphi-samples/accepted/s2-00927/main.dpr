program NumberPrinterDemo;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  INumberPrinter = interface
    procedure Print(numbers: TList<Integer>);
  end;

  TPrintProc = reference to procedure(numbers: TList<Integer>);

  NumberPrinter = class(TInterfacedObject, INumberPrinter)
  private
    FPrint: TPrintProc;
  public
    constructor Create;
    procedure Print(numbers: TList<Integer>); virtual;
  end;

{ NumberPrinter }

constructor NumberPrinter.Create;
begin
  FPrint := procedure(numbers: TList<Integer>)
  var
    sum: Integer;
  begin
    sum := 0;
    for var number in numbers do
      sum := sum + number;
    Writeln('Sum: ', sum);
  end;
end;

procedure NumberPrinter.Print(numbers: TList<Integer>);
begin
  FPrint(numbers);
end;

var
  printer: INumberPrinter;
  numbers: TList<Integer>;
begin
  numbers := TList<Integer>.Create;
  try
    numbers.Add(1);
    numbers.Add(2);
    numbers.Add(3);

    printer := NumberPrinter.Create;
    printer.Print(numbers);
  finally
    numbers.Free;
  end;
end.

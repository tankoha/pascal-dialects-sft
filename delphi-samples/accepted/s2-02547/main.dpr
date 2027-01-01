program TestDrawableCircle;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, DrawableCircle;

type
  TDrawProc = reference to procedure(const Text: string);

var
  C: Circle;
  DrawProc: TDrawProc;
begin
  C := Circle.Create(5);
  try
    DrawProc := procedure(const Text: string)
      begin
        Writeln('Circle with radius ', C.Radius, ': Drawing ''', Text, '''');
      end;
    C.Draw('Hello');
  finally
    C.Free;
  end;
end.

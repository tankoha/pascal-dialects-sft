program CheckNumber;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TNumber = class
  public
    Number: Integer;
    procedure Print;
    function IsEven: Boolean;
  end;

procedure TNumber.Print;
begin
  WriteLn('Number: ', Number);
end;

function TNumber.IsEven: Boolean;
begin
  Result := (Number mod 2) = 0;
end;

var
  N: TNumber;
begin
  N := TNumber.Create;
  try
    N.Number := 42;
    N.Print;
    var isEven := N.IsEven;
    WriteLn('Even: ', BoolToStr(isEven, True));
  finally
    N.Free;
  end;
end.

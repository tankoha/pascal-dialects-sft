program FunctionalExample;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  IDoer = interface
    ['{F7165B71-772E-4A4B-B716-5B71772E4A4B}']
    procedure DoIt;
  end;

  InvalidOperationException = class(Exception)
  end;

  Doer = class(TInterfacedObject, IDoer)
  private
    FCount: Integer;
  public
    constructor Create;
    procedure DoIt;
  end;

{ Doer }

constructor Doer.Create;
begin
  inherited Create;
  FCount := 0;
  Writeln('Doer initialized');
end;

procedure Doer.DoIt;
begin
  Inc(FCount);
  Writeln('DoIt called');
  if FCount > 2 then
    raise InvalidOperationException.Create('Counter exceeded!');
end;

var
  DoerObj: IDoer;
begin
  DoerObj := Doer.Create;
  try
    DoerObj.DoIt;
    DoerObj.DoIt;
    DoerObj.DoIt;
  except
    on E: Exception do
      Writeln(E.ClassName, ': ', E.Message);
  end;
end.

program InheritanceExample;
{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TBase = class
  public
    function GetDescription: string; virtual;
  end;

  TDerived = class(TBase)
  public
    function GetDescription: string; override;
  end;

{ TBase }

function TBase.GetDescription: string;
begin
  Result := 'Base class';
end;

{ TDerived }

function TDerived.GetDescription: string;
begin
  Result := 'Derived class';
end;

var
  Base: TBase;
  Derived: TDerived;
begin
  Base := TBase.Create;
  try
    Writeln(Base.GetDescription);
  finally
    Base.Free;
  end;

  Derived := TDerived.Create;
  try
    Writeln(Derived.GetDescription);
  finally
    Derived.Free;
  end;
end.

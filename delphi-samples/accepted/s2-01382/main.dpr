program ExceptionDemo;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  ExceptionBase = class(Exception)
  public
    procedure ShowMessage; virtual;
  end;

  SpecificException = class(ExceptionBase)
  public
    procedure ShowMessage; override;
  end;

  AnotherException = class(ExceptionBase)
  public
    procedure ShowMessage; override;
  end;

procedure ExceptionBase.ShowMessage;
begin
  Writeln('Base exception message');
end;

procedure SpecificException.ShowMessage;
begin
  Writeln('This is a specific exception');
end;

procedure AnotherException.ShowMessage;
begin
  Writeln('This is another exception');
end;

var
  E: ExceptionBase;
begin
  try
    raise SpecificException.Create('Specific error');
  except
    on E: SpecificException do
      E.ShowMessage;
  end;
  try
    raise AnotherException.Create('Another error');
  except
    on E: AnotherException do
      E.ShowMessage;
  end;
end.

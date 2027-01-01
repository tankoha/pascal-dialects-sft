program ExceptionHierarchy;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes;

type
  CustomException = class(Exception)
  public
    constructor Create(const Msg: string);
  end;

  ValidationError = class(CustomException)
  end;

  DatabaseError = class(CustomException)
  end;

{ CustomException }

constructor CustomException.Create(const Msg: string);
begin
  inherited Create(Msg);
end;

var
  Error: Exception;
begin
  try
    raise ValidationError.Create('Invalid input data');
  except
    on E: ValidationError do
      Writeln('Validation Error: ', E.Message);
  end;

  try
    raise DatabaseError.Create('Connection failed');
  except
    on E: CustomException do
      Writeln('Generic Error: ', E.Message);
  end;
end.

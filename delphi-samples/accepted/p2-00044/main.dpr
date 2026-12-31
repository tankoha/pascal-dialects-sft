program CustomException;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes;

type
  TMyException = class(Exception)
  end;

var
  List: TStringList;
begin
  List := TStringList.Create;
  try
    try
      raise TMyException.Create('カスタム例外が発生しました');
    except
      on E: TMyException do
        Writeln(E.Message);
    end;
  finally
    List.Free;
  end;
end.

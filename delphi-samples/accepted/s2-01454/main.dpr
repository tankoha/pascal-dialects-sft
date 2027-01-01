program ExceptionHandling;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  FileNotFoundException = class(Exception)
  public
    constructor Create(const Msg: string);
  end;

  DirectoryNotFoundException = class(Exception)
  public
    constructor Create(const Msg: string);
  end;

{ FileNotFoundException }

constructor FileNotFoundException.Create(const Msg: string);
begin
  inherited Create(Msg);
end;

{ DirectoryNotFoundException }

constructor DirectoryNotFoundException.Create(const Msg: string);
begin
  inherited Create(Msg);
end;

var
  FileName: string;
  DirName: string;
begin
  FileName := 'nonexistent.txt';
  DirName := 'nonexistent_dir';
  try
    if not FileExists(FileName) then
      raise FileNotFoundException.Create('File ' + FileName + ' not found.');
    if not DirectoryExists(DirName) then
      raise DirectoryNotFoundException.Create('Directory ' + DirName + ' not found.');
    Writeln('File exists.');
  except
    on E: Exception do
      Writeln('Error: ', E.Message);
  end;
end.

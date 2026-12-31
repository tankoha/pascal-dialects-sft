program FileReader;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes;

type
  TTranslator = reference to function(const Msg: string): string;
  TFileReadException = class(Exception)
  public
    constructor Create(const AMsg: string; Translator: TTranslator = nil);
  end;

constructor TFileReadException.Create(const AMsg: string; Translator: TTranslator = nil);
begin
  if Assigned(Translator) then
    inherited Create(Translator(AMsg))
  else
    inherited Create(AMsg);
end;

procedure Translate(const Msg: string): string;
begin
  Result := 'エラー: ' + Msg;
end;

procedure ReadFile(const FileName: string);
var
  FileStream: TFileStream;
  Buffer: array of Byte;
  I: Integer;
begin
  try
    FileStream := TFileStream.Create(FileName, fmOpenRead or fmShareDenyNone);
    try
      SetLength(Buffer, FileStream.Size);
      FileStream.Read(Buffer[0], FileStream.Size);
      for I := 0 to High(Buffer) do
        Write(Buffer[I]);
    finally
      FileStream.Free;
    end;
  except
    on E: Exception do
      raise TFileReadException.Create(E.Message, Translate);
  end;
end;

var
  FileName: string;
begin
  FileName := 'test.txt';
  try
    ReadFile(FileName);
  except
    on E: TFileReadException do
      Writeln(E.Message);
  end;
end.

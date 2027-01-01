program TestColorMixer;

{$APPTYPE CONSOLE}

uses
  ColorMixer, System.SysUtils;

var
  Mixer: TColorMixer;
begin
  Mixer := TColorMixer.Create;
  try
    var MixedColor := Mixer.Mix(Red, Blue);
    Writeln('Mixed color: ', MixedColor);
  finally
    Mixer.Free;
  end;
end.

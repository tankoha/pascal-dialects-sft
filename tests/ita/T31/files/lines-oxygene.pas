namespace Ex;
interface
type
  Program = class
  public
    class method Main(args: array of String): Int32;
  end;
implementation
class method Program.Main(args: array of String): Int32;
begin
  var line := readLn();
  while assigned(line) do begin
    var v: Int32;
    if Int32.TryParse(line, out v) then writeLn(v * 2) else writeLn("bad");
    line := readLn();
  end;
  exit 0;
end;
end.

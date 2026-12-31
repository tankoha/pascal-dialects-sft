program TestCSVParser;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections, CSVParser;

var
  Parser: TCSVParser;
  List: TList<string>;
  Item: string;
begin
  Parser := TCSVParser.Create;
  try
    List := Parser.ParseCSV('apple,  banana,cherry,   date');
    try
      for Item in List do
        Writeln(Item);
    finally
      List.Free;
    end;
  finally
    Parser.Free;
  end;
end.

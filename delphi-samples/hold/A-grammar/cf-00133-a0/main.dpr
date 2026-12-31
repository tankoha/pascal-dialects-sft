program Library;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Collections;

type
  TBook = class
  private
    FTitle: string;
    FYear: Integer;
    FLent: Boolean;
  public
    property Title: string read FTitle write FTitle;
    property Year: Integer read FYear write FYear;
    property Lent: Boolean read FLent write FLent;
  end;

var
  Library: TObjectList<TBook>;
  Book: TBook;

procedure LendBook(const Title: string);
var
  I: Integer;
begin
  for I := 0 to Library.Count - 1 do
  begin
    if Library[I].Title = Title then
    begin
      Library[I].Lent := True;
      Exit;
    end;
  end;
  Writeln('not found: ', Title);
end;

begin
  Library := TObjectList<TBook>.Create(True);
  try
    Book := TBook.Create;
    Book.Title := 'Atlas'; Book.Year := 1999; Book.Lent := False;
    Library.Add(Book);

    Book := TBook.Create;
    Book.Title := 'Garden Guide'; Book.Year := 2010; Book.Lent := False;
    Library.Add(Book);

    Book := TBook.Create;
    Book.Title := 'Chess Basics'; Book.Year := 2010; Book.Lent := False;
    Library.Add(Book);

    LendBook('Garden Guide');
    LendBook('Opera');

    for Book in Library do
    begin
      Writeln(Book.Title, ' (', Book.Year, '): ', ifthen(Book.Lent, 'out', 'in'));
    end;

    var Count2010 := 0;
    for Book in Library do
      if Book.Year = 2010 then
        Inc(Count2010);
    Writeln('Books from 2010: ', Count2010);
  finally
    Library.Free;
  end;
end.

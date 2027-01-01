program LibrarySystem;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes;

type
  TBook = record
    Title, Author: string;
  end;

  TLibrary = record
    Books: array of TBook;
    procedure AddBook(const Title, Author: string);
    procedure ListBooks;
    function FindBook(const Title: string): Integer;
  end;

procedure TLibrary.AddBook(const Title, Author: string);
var
  NewBook: TBook;
begin
  NewBook.Title := Title;
  NewBook.Author := Author;
  SetLength(Books, Length(Books) + 1);
  Books[High(Books)] := NewBook;
end;

procedure TLibrary.ListBooks;
begin
  for var i := 0 to High(Books) do
    WriteLn(Format('"%s" by %s', [Books[i].Title, Books[i].Author]));
end;

function TLibrary.FindBook(const Title: string): Integer;
begin
  for var i := 0 to High(Books) do
    if Books[i].Title = Title then
    begin
      Result := i;
      Exit;
    end;
  Result := -1;
end;

var
  Lib: TLibrary;
begin
  Lib.AddBook('The Great Gatsby', 'F. Scott Fitzgerald');
  Lib.AddBook('To Kill a Mockingbird', 'Harper Lee');
  Lib.AddBook('1984', 'George Orwell');

  Writeln('All books in the library:');
  Lib.ListBooks;

  var SearchTitle := '1984';
  var Index := Lib.FindBook(SearchTitle);
  if Index >= 0 then
    Writeln(Format('Found "%s" at index %d', [SearchTitle, Index]))
  else
    Writeln(Format('Book "%s" not found', [SearchTitle]));
end.

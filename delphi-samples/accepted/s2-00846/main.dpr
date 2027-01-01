program BookList;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TBook = record
    Title, Author: string;
    Year: Integer;
  end;

var
  Books: TList<TBook>;
  Book: TBook;
begin
  Books := TList<TBook>.Create;
  try
    Book.Title := 'The Great Gatsby'; Book.Author := 'F. Scott Fitzgerald'; Book.Year := 1925; Books.Add(Book);
    Book.Title := 'To Kill a Mockingbird'; Book.Author := 'Harper Lee'; Book.Year := 1960; Books.Add(Book);
    Book.Title := '1984'; Book.Author := 'George Orwell'; Book.Year := 1949; Books.Add(Book);

    for Book in Books do
      Writeln('Title: ', Book.Title, ', Author: ', Book.Author, ', Year: ', Book.Year);
  finally
    Books.Free;
  end;
end.

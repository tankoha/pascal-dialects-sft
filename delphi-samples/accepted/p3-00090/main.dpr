program BookLibrary;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections, System.Generics.Defaults;

type
  TBook = record
    Title: string;
    Author: string;
    Year: Integer;
  end;

procedure AddBook(List: TList<TBook>; const Title, Author: string; Year: Integer);
var
  Book: TBook;
begin
  Book.Title := Title;
  Book.Author := Author;
  Book.Year := Year;
  List.Add(Book);
end;

var
  Books: TList<TBook>;
  Book: TBook;
begin
  Books := TList<TBook>.Create;
  try
    AddBook(Books, 'The Great Gatsby', 'F. Scott Fitzgerald', 1925);
    AddBook(Books, 'To Kill a Mockingbird', 'Harper Lee', 1960);
    AddBook(Books, '1984', 'George Orwell', 1949);

    Books.Sort(TComparer<TBook>.Construct(
      function(const A, B: TBook): Integer
      begin
        Result := A.Year - B.Year;
      end));

    for var Book in Books do
      WriteLn(Book.Title, ' by ', Book.Author, ' (', Book.Year, ')');
  finally
    Books.Free;
  end;
end.

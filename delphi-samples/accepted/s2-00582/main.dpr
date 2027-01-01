program BookSorter;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections, System.Generics.Defaults;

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
    Book.Title := 'The Hobbit';
    Book.Author := 'J.R.R. Tolkien';
    Book.Year := 1937;
    Books.Add(Book);

    Book.Title := '1984';
    Book.Author := 'George Orwell';
    Book.Year := 1949;
    Books.Add(Book);

    Book.Title := 'Brave New World';
    Book.Author := 'Aldous Huxley';
    Book.Year := 1932;
    Books.Add(Book);

    Books.Sort(TComparer<TBook>.Construct(
      function(const A, B: TBook): Integer
      begin
        Result := A.Year - B.Year;
      end));

    for var B in Books do
      WriteLn(B.Title, ' by ', B.Author, ' (', B.Year, ')');
  finally
    Books.Free;
  end;
end.

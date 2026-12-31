program BookLibrary;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TBook = record
    Title: string;
    Author: string;
    Year: Integer;
  end;

  TLibrary = class
  private
    FBooks: TList<TBook>;
  public
    constructor Create;
    destructor Destroy; override;
    procedure AddBook(const Title, Author: string; Year: Integer);
    procedure ListBooks;
    function FindBookByTitle(const Title: string): TBook;
  end;

{ TLibrary }

constructor TLibrary.Create;
begin
  FBooks := TList<TBook>.Create;
end;

destructor TLibrary.Destroy;
begin
  FBooks.Free;
  inherited;
end;

procedure TLibrary.AddBook(const Title, Author: string; Year: Integer);
var
  Book: TBook;
begin
  Book.Title := Title;
  Book.Author := Author;
  Book.Year := Year;
  FBooks.Add(Book);
end;

procedure TLibrary.ListBooks;
var
  Book: TBook;
begin
  for Book in FBooks do
    WriteLn(Book.Title, ' by ', Book.Author, ' (', Book.Year, ')');
end;

function TLibrary.FindBookByTitle(const Title: string): TBook;
var
  Book: TBook;
begin
  for Book in FBooks do
    if Book.Title = Title then
    begin
      Result := Book;
      Exit;
    end;
  Result.Title := '';
  Result.Author := '';
  Result.Year := 0;
end;

var
  Library: TLibrary;
  FoundBook: TBook;
begin
  Library := TLibrary.Create;
  try
    Library.AddBook('The Great Gatsby', 'F. Scott Fitzgerald', 1925);
    Library.AddBook('To Kill a Mockingbird', 'Harper Lee', 1960);
    Library.AddBook('1984', 'George Orwell', 1949);

    WriteLn('All books:');
    Library.ListBooks;

    WriteLn('Searching for "1984":');
    FoundBook := Library.FindBookByTitle('1984');
    if FoundBook.Title <> '' then
      WriteLn('Found: ', FoundBook.Title, ' by ', FoundBook.Author, ' (', FoundBook.Year, ')')
    else
      WriteLn('Book not found');
  finally
    Library.Free;
  end;
end.

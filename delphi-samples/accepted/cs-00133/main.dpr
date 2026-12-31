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

  TLib = class
  private
    FBooks: TList<TBook>;
  public
    constructor Create;
    destructor Destroy; override;
    procedure AddBook(const Title, Author: string; Year: Integer);
    procedure ListBooks;
    function FindBookByTitle(const Title: string): TBook;
  end;

{ TLib }

constructor TLib.Create;
begin
  FBooks := TList<TBook>.Create;
end;

destructor TLib.Destroy;
begin
  FBooks.Free;
  inherited;
end;

procedure TLib.AddBook(const Title, Author: string; Year: Integer);
var
  Book: TBook;
begin
  Book.Title := Title;
  Book.Author := Author;
  Book.Year := Year;
  FBooks.Add(Book);
end;

procedure TLib.ListBooks;
var
  Book: TBook;
begin
  for Book in FBooks do
    WriteLn(Book.Title, ' by ', Book.Author, ' (', Book.Year, ')');
end;

function TLib.FindBookByTitle(const Title: string): TBook;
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
  Lib: TLib;
  FoundBook: TBook;
begin
  Lib := TLib.Create;
  try
    Lib.AddBook('The Great Gatsby', 'F. Scott Fitzgerald', 1925);
    Lib.AddBook('To Kill a Mockingbird', 'Harper Lee', 1960);
    Lib.AddBook('1984', 'George Orwell', 1949);

    WriteLn('All books:');
    Lib.ListBooks;

    WriteLn('Searching for "1984":');
    FoundBook := Lib.FindBookByTitle('1984');
    if FoundBook.Title <> '' then
      WriteLn('Found: ', FoundBook.Title, ' by ', FoundBook.Author, ' (', FoundBook.Year, ')')
    else
      WriteLn('Book not found');
  finally
    Lib.Free;
  end;
end.

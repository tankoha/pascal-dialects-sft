program BookLibrary;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TBook = record
    Title, Author: string;
    Year: Integer;
    procedure Print;
    class function FindByName(Books: TList<TBook>; Name: string): Integer; static;
  end;

procedure TBook.Print;
begin
  WriteLn(Format('"%s" by %s (%d)', [
    Title, Author, Year
  ]));
end;

class function TBook.FindByName(Books: TList<TBook>; Name: string): Integer;
var
  i: Integer;
  Current: TBook;
begin
  Result := -1;
  for i := 0 to Books.Count - 1 do
  begin
    Current := Books[i];
    if LowerCase(Current.Title) = LowerCase(Name) then
    begin
      Result := i;
      Exit;
    end;
  end;
end;

var
  Books: TList<TBook>;
  Book: TBook;
  Index: Integer;
begin
  Books := TList<TBook>.Create;
  try
    Book.Title := 'The Hobbit'; Book.Author := 'J.R.R. Tolkien'; Book.Year := 1937; Books.Add(Book);
    Book.Title := '1984'; Book.Author := 'George Orwell'; Book.Year := 1949; Books.Add(Book);
    Book.Title := 'Brave New World'; Book.Author := 'Aldous Huxley'; Book.Year := 1932; Books.Add(Book);

    for Book in Books do
      Book.Print;

    Index := TBook.FindByName(Books, 'the hobbit');
    if Index >= 0 then
      WriteLn('Found at index ', Index)
    else
      WriteLn('Not found');
  finally
    Books.Free;
  end;
end.

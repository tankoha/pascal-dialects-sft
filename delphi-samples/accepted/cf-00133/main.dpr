program Lib;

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
  BookList: TObjectList<TBook>;
  Book: TBook;

procedure LendBook(const Title: string);
var
  I: Integer;
begin
  for I := 0 to BookList.Count - 1 do
  begin
    if BookList[I].Title = Title then
    begin
      BookList[I].Lent := True;
      Exit;
    end;
  end;
  Writeln('not found: ', Title);
end;

begin
  BookList := TObjectList<TBook>.Create(True);
  try
    Book := TBook.Create;
    Book.Title := 'Atlas'; Book.Year := 1999; Book.Lent := False;
    BookList.Add(Book);

    Book := TBook.Create;
    Book.Title := 'Garden Guide'; Book.Year := 2010; Book.Lent := False;
    BookList.Add(Book);

    Book := TBook.Create;
    Book.Title := 'Chess Basics'; Book.Year := 2010; Book.Lent := False;
    BookList.Add(Book);

    LendBook('Garden Guide');
    LendBook('Opera');

    for Book in BookList do
    begin
      Writeln(Book.Title, ' (', Book.Year, '): ', if Book.Lent then 'out' else 'in');
    end;

    var Count2010 := 0;
    for Book in BookList do
      if Book.Year = 2010 then
        Inc(Count2010);
    Writeln('Books from 2010: ', Count2010);
  finally
    BookList.Free;
  end;
end.

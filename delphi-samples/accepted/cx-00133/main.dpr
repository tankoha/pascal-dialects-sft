program LibraryApp;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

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

procedure LendBook(const Title: string; const Books: TObjectList<TBook>);
var
  i: Integer;
begin
  for i := 0 to Books.Count - 1 do
    if Books[i].Title = Title then
    begin
      Books[i].Lent := True;
      Exit;
    end;
  WriteLn('not found: ', Title);
end;

var
  Books: TObjectList<TBook>;
  i: Integer;
  Count2010: Integer;
begin
  Books := TObjectList<TBook>.Create(True);
  try
    Books.Add(TBook.Create);
    Books[0].Title := 'Atlas';
    Books[0].Year := 1999;
    Books[0].Lent := False;

    Books.Add(TBook.Create);
    Books[1].Title := 'Garden Guide';
    Books[1].Year := 2010;
    Books[1].Lent := False;

    Books.Add(TBook.Create);
    Books[2].Title := 'Chess Basics';
    Books[2].Year := 2010;
    Books[2].Lent := False;

    LendBook('Garden Guide', Books);
    LendBook('Opera', Books);

    for i := 0 to Books.Count - 1 do
      WriteLn(Books[i].Title, ' (', Books[i].Year, '): ', if Books[i].Lent then 'out' else 'in');

    Count2010 := 0;
    for i := 0 to Books.Count - 1 do
      if Books[i].Year = 2010 then
        Inc(Count2010);
    WriteLn('Books from 2010: ', Count2010);
  finally
    Books.Free;
  end;
end.

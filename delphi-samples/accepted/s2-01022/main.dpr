program StudentParser;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Collections;

type
  Student = class
  private
    FName: string;
    FGrade: Char;
  public
    constructor Create(Name: string; Grade: Char);
    procedure Report; virtual;
  end;

constructor Student.Create(Name: string; Grade: Char);
begin
  FName := Name;
  FGrade := Grade;
end;

procedure Student.Report;
begin
  WriteLn(FName, ': ', FGrade);
end;

var
  Students: TObjectList<Student>;
  Data: array[0..2] of string = ('Alice B', 'Bob A', 'Charlie C');
  Parts: TArray<string>;
begin
  Students := TObjectList<Student>.Create(True);
  try
    for var D in Data do
    begin
      Parts := D.Split([' '], TStringSplitOptions.None);
      if Length(Parts) >= 2 then
      begin
        Students.Add(Student.Create(Parts[0], Parts[1][1]));
      end;
    end;

    for var S in Students do
      S.Report;
  finally
    Students.Free;
  end;
end.

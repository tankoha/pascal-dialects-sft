program ContactManager;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TContact = record
    Name, Phone: string;
  end;

  TContactManager = class
  private
    FContacts: TList<TContact>;
  public
    constructor Create;
    destructor Destroy; override;
    procedure AddContact(const Name, Phone: string);
    function FindByName(const Prefix: string): TContact;
    procedure PrintAll;
  end;

{ TContactManager }

constructor TContactManager.Create;
begin
  FContacts := TList<TContact>.Create;
end;

destructor TContactManager.Destroy;
begin
  FContacts.Free;
  inherited;
end;

procedure TContactManager.AddContact(const Name, Phone: string);
var
  C: TContact;
begin
  C.Name := Name;
  C.Phone := Phone;
  FContacts.Add(C);
end;

function TContactManager.FindByName(const Prefix: string): TContact;
var
  C: TContact;
begin
  for C in FContacts do
    if C.Name.StartsWith(Prefix) then
      Exit(C);
  Result.Name := '';
  Result.Phone := '';
end;

procedure TContactManager.PrintAll;
var
  C: TContact;
begin
  for C in FContacts do
    WriteLn('Name: ', C.Name, ' ', C.Phone);
end;

var
  Manager: TContactManager;
  Contact: TContact;
begin
  Manager := TContactManager.Create;
  try
    Manager.AddContact('Alice', '123');
    Manager.AddContact('Bob', '456');
    Manager.AddContact('Charlie', '789');

    Contact := Manager.FindByName('Al');
    if Contact.Name <> '' then
      WriteLn('Found: ', Contact.Name, ' ', Contact.Phone);

    Manager.PrintAll;
  finally
    Manager.Free;
  end;
end.

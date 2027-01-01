unit BankAccount;

interface

type
  TTransaction = reference to procedure;
  TBankAccount = class
  private
    FBalance: Integer;
    FAccountNumber: string;
  public
    property Balance: Integer read FBalance write FBalance;
    property AccountNumber: string read FAccountNumber write FAccountNumber;
    constructor Create(AccountNumber: string; InitialBalance: Integer);
    procedure ProcessTransaction(Transaction: TTransaction);
  end;

implementation

constructor TBankAccount.Create(AccountNumber: string; InitialBalance: Integer);
begin
  FAccountNumber := AccountNumber;
  FBalance := InitialBalance;
end;

procedure TBankAccount.ProcessTransaction(Transaction: TTransaction);
begin
  Transaction;
end;

end.

program MonthlyExpensesReport;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections, System.Math;

type
  TExpense = record
    Month: Integer;
    Category: string;
    Amount: Double;
  end;

var
  Expenses: TList<TExpense>;
  TotalByMonth: TDictionary<Integer, Double>;
  Months: TList<Integer>;
  CurrentMonth: Integer;
  Total: Double;
begin
  Expenses := TList<TExpense>.Create;
  try
    Expenses.Add(TExpense.Create(1, 'Rent', 1200.00));
    Expenses.Add(TExpense.Create(1, 'Utilities', 150.00));
    Expenses.Add(TExpense.Create(2, 'Rent', 1200.00));
    Expenses.Add(TExpense.Create(2, 'Marketing', 300.00));
    Expenses.Add(TExpense.Create(3, 'Rent', 1200.00));

    TotalByMonth := TDictionary<Integer, Double>.Create;
    try
      for var Expense in Expenses do
      begin
        if not TotalByMonth.TryGetValue(Expense.Month, Total) then
          Total := 0.0;
        TotalByMonth.AddOrSetValue(Expense.Month, Total + Expense.Amount);
      end;

      Months := TList<Integer>.Create;
      try
        for var Pair in TotalByMonth do
          Months.Add(Pair.Key);

        Months.Sort;

        Writeln('Month'.PadRight(10) + 'Total'.PadRight(20));
        Writeln(Repeat('=', 30));

        for var Month in Months do
        begin
          CurrentMonth := Month;
          Total := TotalByMonth[CurrentMonth];
          Writeln(Format('%d', [CurrentMonth]).PadRight(10) +
                  Format('%.2f', [Total]).PadRight(20));
        end;
      finally
        Months.Free;
      end;
    finally
      TotalByMonth.Free;
    end;
  finally
    Expenses.Free;
  end;
end.

page 52204010 "Loan Calculator"
{
    ApplicationArea = All;
    Caption = 'Loan Calculator';
    PageType = Card;
    
    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                field(LoanAmount; LoanAmount)
                {
                    Caption = 'Loan Amount';
                    DecimalPlaces = 2;
                    ToolTip = 'Enter the total amount of the loan.';
                }
                field(InterestRate; InterestRate)
                {
                    Caption = 'Interest Rate (%)';
                    DecimalPlaces = 2;
                    ToolTip = 'Enter the annual interest rate for the loan.';
                }
                field(MonthsToPay; MonthsToPay)
                {
                    Caption = 'Loan Term (Months)';
                    ToolTip = 'Enter the term of the loan in months.';
                }
                field(MonthlyPayment; MonthlyPayment)
                {
                    Caption = 'Monthly Payment';
                    DecimalPlaces = 2;
                    ToolTip = 'Calculated monthly payment based on the loan amount, interest rate, and term.';
                    Editable = false;
                }

            }
        }
    }
    actions{
        area(Processing)
        {
            action(Calculate)
            {
                ApplicationArea = All;
                Caption = 'Calculate';
                Image = Calculate;
                ToolTip = 'Calculate Monthly Payment';
                Promoted = true;
                PromotedCategory = Process;
                trigger OnAction()
                var
                    MonthlyPayment: Decimal;
                begin
                    MonthlyPayment := CalculateMonthlyPayment(LoanAmount, InterestRate, MonthsToPay);
                    Message('Your monthly payment is: %1', Format(MonthlyPayment));
                end;
            }
        }
    }
    var
        LoanAmount: Decimal;
        InterestRate: Decimal;
        MonthsToPay: Integer;
        MonthlyPayment: Decimal;

    procedure CalculateMonthlyPayment(LoanAmount: Decimal; InterestRate: Decimal; MonthsToPay: Integer): Decimal
    var
        MonthlyRate: Decimal;
        NumberOfPayments: Integer;
        
    begin
        MonthlyRate := (InterestRate / 100 )/ 12;
        NumberOfPayments := MonthsToPay;

        if MonthlyRate = 0 then
            MonthlyPayment := LoanAmount / NumberOfPayments
        else
            MonthlyPayment := LoanAmount * (MonthlyRate * Power(1 + MonthlyRate, NumberOfPayments)) /
                              (Power(1 + MonthlyRate, NumberOfPayments) - 1);

        exit(MonthlyPayment);
    end;
}

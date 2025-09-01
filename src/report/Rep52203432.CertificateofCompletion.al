report 52203432 "Certificate of Completion"
{
    DefaultLayout = Word;
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = all;
    RDLCLayout = './ssrs/Certificate of Completion.rdlc';
    WordLayout = './ssrs/Certificate of Completion.docx';

    dataset
    {
        dataitem(Employee; Employee)
        {
            RequestFilterFields = "No.";
            column(CompanyName; CompanyInformation.Name)
            {
            }
            column(CompanyPicture; CompanyInformation.Picture)
            {
            }
            column(CompanyAddress; CompanyInformation.Address)
            {
            }
            column(CompanyPhone; CompanyInformation."Phone No.")
            {
            }
            column(CompanyLocation; CompanyInformation.Location)
            {
            }
            column(CompanyEmail; CompanyInformation."E-Mail")
            {
            }
            column(CompanyWebsite; CompanyInformation."E-Mail")
            {
            }
            column(CompanyPostCode; CompanyInformation."Post Code")
            {
            }
            column(FullName_Employee; Employee."Full Name")
            {
            }
            column(JobDescription_Employee; Employee."Job Description")
            {
            }
            column(EmploymentDate_Employee; Employee."Employment Date")
            {
            }
            column(DateofLeaving_Employee; Format(Employee."Date of Leaving",0,'<Day,2>/<Month,2>/<Year4>'))
            {
            }
            column(DateOfCompletion;format(DateOfCompletion, 0, '<Day,2>/<Month,2>/<Year4>'))
            {
            }

            trigger OnAfterGetRecord()
            begin
                EmployeeInductionHeader.Reset();
                EmployeeInductionHeader.SetRange("Employee No", Employee."No.");
                EmployeeInductionHeader.SetRange(Nature, EmployeeInductionHeader.Nature::Individual);
                if EmployeeInductionHeader.FindFirst() then
                    DateOfCompletion := Format(EmployeeInductionHeader."Date Closure", 0, '<Year4>/<Month Text>/<Day,2>')
            end;

            trigger OnPreDataItem()
            begin
                CompanyInformation.Get;
                CompanyInformation.CalcFields(Picture);
            end;
        }
    }

    requestpage
    {

        layout
        {
        }

        actions
        {
        }
    }

    labels
    {
    }

    var
        CompanyInformation: Record "Company Information";
        DateOfCompletion: Text;
        EmployeeInductionHeader: Record "Employee Induction Header";
}


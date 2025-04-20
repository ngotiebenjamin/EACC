report 52203599 "Employee Gender Analysis"
{
    Caption = 'Employee Gender Analysis';
    RDLCLayout = './ssrs/EmployeeGenderAnalysis.rdl';
    DefaultLayout = RDLC;
    UsageCategory = ReportsAndAnalysis;
    dataset
    {
        dataitem(Employee; Employee)
        {
            RequestFilterFields = "Global Dimension 1 Code", "Global Dimension 2 Code";
             column(CompanyPicture; CompanyInfo.Picture)
            {

            }
            column(CompanyAddress1; CompanyAddr[1])
            {
            }
            column(CompanyAddress2; CompanyAddr[2])
            {
            }
            column(CompanyAddress3; CompanyAddr[3])
            {
            }
            column(CompanyAddress4; CompanyAddr[4])
            {
            }
            column(CompanyAddress5; CompanyAddr[5])
            {
            }
            column(CompanyAddress6; CompanyAddr[6])
            {
            }
            column(CompanyAddress7; CompanyAddr[7])
            {
            }
            column(CompanyAddress8; CompanyAddr[8])
            {
            }

            column(No; "No.")
            {
            }
            column(FirstName; "First Name")
            {
            }
            column(LastName; "Last Name")
            {
            }
            column(FullName; FullName())
            {
            }
            column(JobDescription; "Job Description")
            {
            }
            column(Global_Dimension_1_Code;"Global Dimension 1 Code")
            {
            }
            column(Global_Dimension_2_Code;"Global Dimension 2 Code")
            {
            }
            column(JobTitle; "Job Title")
            {
            }
            column(Gender; Gender)
            {
            }
            column(ExceedstwoThirdsTxt;ExceedstwoThirdsTxt)
            {
            
            }
        }
        
    }
    requestpage
    {
        layout
        {
            area(Content)
            {
                group(GroupName)
                {
                }
            }
        }
        actions
        {
            area(Processing)
            {
            }
        }
    }
       trigger OnPreReport()
       var
       Emp: Record Employee;
    GenderCount: Integer;
    TotalEmployees: Integer;
    Genders: Enum "Employee Gender";
    Gendersb: Enum "Employee Gender";
    Gender:Text;
    begin
        if CompanyInfo.get() then begin
            CompanyInfo.CalcFields(Picture);
            UserSetup.Get(UserId);
            FormatAddr.GetCompanyAddr(UserSetup."Sales Resp. Ctr. Filter", RespCenter, CompanyInfo, CompanyAddr);
        end;
        Emp.Reset();
        Emp.SetRange(Status, Emp.Status::Active);
        if Emp.FindSet() then
        TotalEmployees := Emp.Count();
        foreach gender in Genders.Names do begin
            Gendersb := GetGenderEnumValue(gender);
            Emp.Reset();
            Emp.SetRange(Status, Emp.Status::Active);
            Emp.SetFilter(Gender,'=%1',Gendersb);
            if Emp.FindSet() then begin
                GenderCount := Emp.Count();
                if GenderCount >= (TotalEmployees * 2 / 3) then begin
                    ExceedstwoThirds := true;
                   ExceedstwoThirdsTxt := StrSubstNo(ExceedstwoThirdLabel,gender,GenderCount,TotalEmployees);
                end;
            end;
        end;
    end;
   

    var
        ResponsibilityCenter: Record "Responsibility Center";
        CompanyInfo: Record "Company Information";
        CompanyAddr: array[8] of Text[100];
        FormatAddr: Codeunit "Format Address";
        RespCenter: Record "Responsibility Center";
        UserSetup: Record "User Setup";
        ShowDetails:Boolean;
        Gender: Enum "Employee Gender";
        Region:Code[20];
        ExceedstwoThirds: Boolean;
        ExceedstwoThirdLabel: Label '%1 Employees are %2  which is more than 2/3 of the total employees (%3) ';
        ExceedstwoThirdsTxt: Text[250];

        Procedure GetGenderEnumValue(GenderText:Text)EmpGender:Enum "Employee Gender"
        begin
            case GenderText of
            'Male':
            exit(EmpGender::Male);
            'Female':
            exit(EmpGender::Female);
            else
            exit(EmpGender::" ");
            end;
        end;
}

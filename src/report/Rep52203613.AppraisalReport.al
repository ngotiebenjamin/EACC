report 52203613 "Appraisal  Report"
{
    Caption = 'Appraisal  Report';
    RDLCLayout = './ssrs/AppraisalReport.rdl';

    dataset
    {
        dataitem(AppraisalHeader; "Appraisal Header")
        {
            RequestFilterFields = "Calender Code","Global Dimension 1 Code", "Global Dimension 2 Code";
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
            column(AppraisalNo; "Appraisal No")
            {
            }
            column(CalenderCode; "Calender Code")
            {
            }
            column(EmployeeNo; "Employee No")
            {
            }
            column(EmployeeName; "Employee Name")
            {
            }
            column(EmployeeStatus; "Employee Status")
            {
            }
            column(AppraisalStatus; "Appraisal Status")
            {
            }
            column(EYAppraisalStatus; "EY Appraisal Status")
            {
            }
            column(GoalSettingStatus; "Goal Setting Status")
            {
            }
            column(MYAppraisalStatus; "MY Appraisal Status")
            {
            }
            column(OverallRating; "Overall Score")
            {
            }
            column(Overall_Score;"End Year Score")
            {
            }
            column(Global_Dimension_1_Code;"Global Dimension 1 Code")
            {
            }
            column(Global_Dimension_2_Code;"Global Dimension 2 Code")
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
       
    }
          var
        ResponsibilityCenter: Record "Responsibility Center";
        CompanyInfo: Record "Company Information";
        CompanyAddr: array[8] of Text[100];
        FormatAddr: Codeunit "Format Address";
        RespCenter: Record "Responsibility Center";
        UserSetup: Record "User Setup";
       trigger OnPreReport()
    begin
        if CompanyInfo.get() then begin
            CompanyInfo.CalcFields(Picture);
            UserSetup.Get(UserId);
            FormatAddr.GetCompanyAddr(UserSetup."Sales Resp. Ctr. Filter", RespCenter, CompanyInfo, CompanyAddr);
        end;
    end;
}

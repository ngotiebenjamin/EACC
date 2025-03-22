report 52203598 "Leave Approval  Notification"
{
    ApplicationArea = All;
    Caption = 'Leave Approval  E-Mail';
    WordLayout = './ssrs/LeaveApprovalEmail.docx';
    DefaultLayout = Word;
    UsageCategory = ReportsAndAnalysis;
    dataset
    {
        dataitem(EmployeeLeaveApplication; "Leave Application")
        {
            column(UserID; "User ID")
            {
            }
            column(EmployeeNo; "Employee No")
            {
            }
            column(EmployeeName; "Employee Name")
            {
            }
            column(StartDate; "Start Date")
            {
            }
            column(ApprovedStartDate; format("Start Date", 0, 4))
            {
            }
            column(ApprovedEndDate; format("End Date", 0, 4))
            {
            }
            column(EndDate; "End Date")
            {
            }
            column(ApplicationNo; "Application No")
            {
            }
            column(DaysApplied; "Days Applied")
            {
            }
            column(days; days)
            {
            }
            column(ApprovedDays; "Days Applied")
            {
            }
            column(EMail; "E-Mail Address")
            {
            }
            column(DutiesTakenOverBy; "Reliever Name")
            {
            }
            column(LeaveCode; "Leave Code")
            {
            }
            column(MobileNo;"Phone No.")
            {
            }
            column(ApprovalDate; format("Posting Date", 0, 4))
            {
            }
            column(DocumentTitleLbl; DocumentTitleLbl)
            {

            }
            column(CompanyPicture; CompanyInfo.Picture)
            {
            }
            column(CompanyAddress1; CompanyAddr[1])
            {
            }
            column(CompanyAddress2; CompanyAddr[2])
            {
            }
            column(ApprovedBy; ApprovedBy)
            {

            }
            trigger OnAfterGetRecord()
            var
                UserRec: Record User;
            begin
                UserRec.Reset();
                UserRec.SetRange("User Name", UserId);
                if UserRec.FindFirst() then
                    ApprovedBy := UserRec."Full Name";
                CompanyInfo.get();

                FormatAddr.Company(CompanyAddr, CompanyInfo);
            end;
        }
    }
    requestpage
    {
        layout
        {
            area(content)
            {
                group(GroupName)
                {
                }
            }
        }
        actions
        {
            area(processing)
            {
            }
        }
    }
    var
        CompanyAddr: array[8] of Text[100];
        DocumentTitleLbl: Label 'Leave Approved';
        CompanyInfo: Record "Company Information";
        PageCaptionLbl: Label 'Page';
        ApprovedBy: Text;
        FormatAddr: Codeunit "Format Address";
}

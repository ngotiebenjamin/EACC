report 52203602 "Job Advert"
{
    Caption = 'Job Advert';
    RDLCLayout = './ssrs/Advert.rdl';
    dataset
    {
        dataitem(JobAdvert; "Job Advert")
        {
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
            column(AdvertNo; "Advert No.")
            {
            }
            column(Description; Description)
            {
            }
            column(StartDate; "Start Date")
            {
            }
            column(EndDate; "End Date")
            {
            }
            column(varPrefix;varPrefix)
            {

            }
            column(varSuffix;varSuffix)
            {

            }
            dataitem("Job Requisition";"Job Requisition")
            {
                DataItemTableView = SORTING("Requisition No");
                DataItemLink = "Advert No." = FIELD("Advert No.");
                Column(Title;Position)
                {
                }
                Column(Reference_No;"Reference No")
                {
                }
                column(Grade;Grade)
                {
                }
                column(No_Posts;"No Posts")
                {

                }
                trigger OnPreDataItem()
                begin
                    SetRange(Status, Status::Approved);
                end;

            }
            trigger OnAfterGetRecord()
            begin
                varSuffix := '';
                varPrefix := '';
                varSuffix := GetSuffix();
                varPrefix := GetPrefix();
            end;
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
        varSuffix: Text;
        varPrefix: Text;

        trigger OnPreReport()
    begin
        if CompanyInfo.get() then begin
            CompanyInfo.CalcFields(Picture);
            UserSetup.Get(UserId);
            FormatAddr.GetCompanyAddr(UserSetup."Sales Resp. Ctr. Filter", RespCenter, CompanyInfo, CompanyAddr);
        end;
    end;
}

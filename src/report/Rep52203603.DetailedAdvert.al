report 52203603 "Detailed Advert"
{
    Caption = 'Detailed Advert';
        RDLCLayout = './ssrs/Detailedadvert.rdl';
    dataset
    {
        dataitem(JobAdvert; "Job Advert")
        {
             column(CompanyPicture; CompanyInfo.Picture)
            {

            }
            column(Mission;CompanyInfo.Mission)
            {
            }
            column(Vision;CompanyInfo.Vision)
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
            column(EndDate; "End Date")
            {
            }
            column(StartDate; "Start Date")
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
                column(Role_Description;"Role Description")
                {
                    
                }
                column(No_Posts;"No Posts")
                {

                }
                column(Job_Description;"Job Description")
                {
                }
                column(Job_Id;"Job Id")
                {
                }
                column(Requisition_No;"Requisition No")
                {
                }
                column(Global_Dimension_1_Code;"Global Dimension 1 Code")
                {
                }
                column(Division_Name;"Division Name")
                {
                }
                column(RefNo;RefNo)
                {
                }
                dataitem("Hr Job Requirements";"Requisition Job Requirements")
                {
                    DataItemLink = "Requisition No." = field("Requisition No"),"Job ID" = FIELD("Job ID");
                    DataItemLinkReference = "Job Requisition";
                    Column(Requirment_Description;"Requirement Description")
                    {
                    }
                    column(ReqSno;ReqNoText)
                    {
                    }
                    dataitem("Job Req. Specifications";"Requisition Req Specification")
                    {
                        DataItemLink = "Requisition No." = field("Requisition No."),"Job Id" = FIELD("Job ID"), "Line No" = FIELD("Line No");
                        DataItemLinkReference = "Hr Job Requirements";
                        Column(Qualification_Sector;"Qualification Sector")
                        {
                        }
                        Column(Requirement_Specifiaction;"Requirement Specifiaction")
                        {
                        }
                    }
                    trigger OnAfterGetRecord()
                    begin
                         ReqSno +=1;
                         ReqNoText:= '';
                       ReqNoText := format(ReqSno)+'.';
                    end;
                   
                }
                dataitem("Hr Job Responsibility";"Job Requisition Responsibility")
                {
                    DataItemLink = "Requisition No" = field("Requisition No"),"Job ID" = FIELD("Job ID");
                    DataItemLinkReference = "Job Requisition";
                    Column(Responsibility;"Responsibility Description")
                    {
                    }
                    column(RespSno;RespNoText)
                    {
                    }
                    trigger OnAfterGetRecord()
                    begin
                       RespSno +=1;
                          RespNoText:= '';
                       RespNoText := format(RespSno)+'.';
                    end;
                   
                }
                trigger OnAfterGetRecord()
                var
                CompanyInfo: Record "Company Information";
                begin
                    ReqSno := 0;
                    RespSno := 0;
                    Abbrev := CompanyInfo.Abbreviation;
                    CompanyInfo.get();
                    RefNo := '';
                    if "No Posts" > 1 then
                    RefNo := Position + ', JOB GRADE-'+Abbrev+'"'+Grade+'" '+Format("No Posts") + ' Posts, REF: ' + "Reference No"
                    else
                    RefNo := Position + ', JOB GRADE-'+Abbrev+'"'+Grade+'" '+Format("No Posts") + ' Post, REF: ' + "Reference No";
                end;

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
        varSuffix: Text;
        varPrefix: Text;
        RefNo: Text;
        Abbrev:Text;
        RespSno:Integer;
        ReqSno:Integer;
        RespNoText:Text;
        ReqNoText:Text;

        trigger OnPreReport()
    begin
        if CompanyInfo.get() then begin
            CompanyInfo.CalcFields(Picture);
            UserSetup.Get(UserId);
            FormatAddr.GetCompanyAddr(UserSetup."Sales Resp. Ctr. Filter", RespCenter, CompanyInfo, CompanyAddr);
        end;
    end;
}

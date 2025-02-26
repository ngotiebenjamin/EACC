report 52203577 "Salary Advance Print Out"
{
    DefaultLayout = RDLC;
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = all;
    RDLCLayout = './ssrs/Salary Advance Print Out.rdl';

    dataset
    {
        dataitem("Request Header"; "Request Header")
        {
            CalcFields = "Imprest Amount";
            PrintOnlyIfDetail = true;
            RequestFilterFields = "No.";
            column(Approver1; Approver[1])
            {

            }
            column(Approver2; Approver[2])
            {

            }
            column(Approver3; Approver[3])
            {

            }
            column(Approver4; Approver[4])
            {

            }
            column(Title1; Title[1])
            {

            }
            column(Title2; Title[2])
            {

            }
            column(Title3; Title[3])
            {

            }
            column(Title4; Title[4])
            {

            }
            column(Caption1; Caption[1])
            {

            }
            column(Caption2; Caption[2])
            {

            }
            column(Caption3; Caption[3])
            {

            }
            column(Caption4; Caption[4])
            {

            }
            column(ApprovalDateTime1; ApprovalDateTime[1])
            {

            }
            column(ApprovalDateTime2; ApprovalDateTime[2])
            {

            }
            column(ApprovalDateTime3; ApprovalDateTime[3])
            {

            }
            column(ApprovalDateTime4; ApprovalDateTime[4])
            {

            }
            column(AppUserSetup1; AppUserSetup[1]."User Signature")
            {

            }
            column(AppUserSetup2; AppUserSetup[2]."User Signature")
            {

            }
            column(AppUserSetup3; AppUserSetup[3]."User Signature")
            {

            }
            column(AppUserSetup4; AppUserSetup[4]."User Signature")
            {

            }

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
            column(SenderID; SenderID)
            {
            }
            column(DateTimeSend; DateTimeSend)
            {
            }
            column(SenderSignature; UserSetup."User Signature")
            {
            }
            column(FirstApproverID; FirstApproverID)
            {
            }
            column(DateTimeFirstApprove; DateTimeFirstApprove)
            {
            }
            column(FirstApproveSignature; UserSetup1."User Signature")
            {
            }
            column(SecondApproverID; SecondApproverID)
            {
            }
            column(DateTimeSecondApprove; DateTimeSecondApprove)
            {
            }
            column(SecondApproveSignature; UserSetup2."User Signature")
            {
            }
            column(ThirdApproverID; ThirdApproverID)
            {
            }
            column(DateTimeThirdApprove; DateTimeThirdApprove)
            {
            }
            column(ThirdApproveSignature; UserSetup3."User Signature")
            {
            }
            column(FourthApproverID; FourthApproverID)
            {
            }
            column(DateTimeFourthApprove; DateTimeFourthApprove)
            {
            }
            column(FourthApproveSignature; UserSetup4."User Signature")
            {
            }
            column(FifthApproverID; FifthApproverID)
            {
            }
            column(DateTimeFifthApprove; DateTimeFifthApprove)
            {
            }
            column(FifthApproveSignature; UserSetup5."User Signature")
            {
            }
            column(No_RequestHeader; "Request Header"."No.")
            {
            }
            column(EmployeeNo_RequestHeader; "Request Header"."Employee No.")
            {
            }
            column(EmployeeName_RequestHeader; "Request Header"."Employee Name")
            {
            }
            column(RequestFor_RequestHeader; "Request Header"."Request For")
            {
            }
            column(RequestType_RequestHeader; "Request Header"."Request Type")
            {
            }
            column(Purpose_RequestHeader; "Request Header"."Purpose Code")
            {
            }
            column(PayingBank_RequestHeader; "Request Header"."Paying Bank")
            {
            }
            column(PayingBankName_RequestHeader; "Request Header"."Paying Bank Name")
            {
            }
            column(BankBalance_RequestHeader; "Request Header"."Bank Balance")
            {
            }
            column(EmployeeBalance_RequestHeader; "Request Header"."Employee Balance")
            {
            }
            column(ImprestAmount_RequestHeader; "Request Header"."Imprest Amount")
            {
            }
            column(PettyCashAmount_RequestHeader; "Request Header"."Petty Cash Amount")
            {
            }
            column(ClaimAmount_RequestHeader; "Request Header"."Claim Amount")
            {
            }
            column(Status_RequestHeader; "Request Header".Status)
            {
            }
            column(CreatedOn_RequestHeader; "Request Header"."Created On")
            {
            }
            column(CreatedBy_RequestHeader; "Request Header"."Created By")
            {
            }
            column(PostingDate_RequestHeader; "Request Header"."Posting Date")
            {
            }
            column(Posted_RequestHeader; "Request Header".Posted)
            {
            }
            column(PostedBy_RequestHeader; "Request Header"."Posted By")
            {
            }
            column(PostedOn_RequestHeader; "Request Header"."Posted On")
            {
            }
            column(GlobalDimension1Code_RequestHeader; "Request Header"."Global Dimension 3 Code")
            {
            }
            column(GlobalDimension2Code_RequestHeader; "Request Header"."Global Dimension 2 Code")
            {
            }
            column(SurrenderAmount_RequestHeader; "Request Header"."Surrender Amount")
            {
            }
            column(ImprestNo_RequestHeader; "Request Header"."Imprest No.")
            {
            }
            column(Surrendered_RequestHeader; "Request Header".Surrendered)
            {
            }
            column(SurrenderBooked_RequestHeader; "Request Header"."Surrender Booked")
            {
            }
            column(SurrenderNo_RequestHeader; "Request Header"."Surrender No")
            {
            }
            column(ExpectedDateofSurrender_RequestHeader; "Request Header"."Expected Date of Surrender")
            {
            }
            column(PayMode_RequestHeader; "Request Header"."Pay Mode")
            {
            }
            column(ChequeNo_RequestHeader; "Request Header"."Cheque No")
            {
            }
            column(EFTNo_RequestHeader; "Request Header"."EFT No")
            {
            }
            column(CurrencyCode_RequestHeader; "Request Header"."Currency Code")
            {
            }
            column(ExchangeRate_RequestHeader; "Request Header"."Exchange Rate")
            {
            }
            column(Amount_in_Words; AmountinWords)
            {
            }
            column(AmountRequested_RequestHeader; "Request Header"."Amount Requested")
            {
            }
            dataitem(Employee; Employee)
            {
                DataItemLink = "No." = FIELD("Employee No.");
                column(FullName_Employee; Employee."Full Name")
                {
                }
                column(BankName_Employee; Employee."Bank Name")
                {
                }
                column(BranchName_Employee; Employee."Branch Name")
                {
                }
                column(BankAccountNo_Employee; Employee."Bank Account No.")
                {
                }
            }

            trigger OnAfterGetRecord()
            begin
                "Request Header".Purpose := UpperCase("Request Header".Purpose);
                Codefactory.GetApprovers("Request Header".RecordId, Approver, Title, Caption, ApprovalDateTime, AppUserSetup);

                ApprovalEntry.Reset();
                ApprovalEntry.SetRange("Table ID", 64020);
                ApprovalEntry.SetRange("Document No.", "Request Header"."No.");
                if ApprovalEntry.FindFirst() then begin
                    SenderID := ApprovalEntry."Sender ID";
                    DateTimeSend := Format(ApprovalEntry."Date-Time Sent for Approval");
                    if UserSetup.Get(SenderID) then begin
                        UserSetup.CalcFields("User Signature");
                    end;
                end;

                ApprovalEntry.Reset();
                ApprovalEntry.SetRange("Table ID", 52203678);
                ApprovalEntry.SetRange("Document No.", "Request Header"."No.");
                ApprovalEntry.SetRange(Status, ApprovalEntry.Status::Approved);
                ApprovalEntry.SetRange("Sequence No.", 1);
                if ApprovalEntry.FindSet then begin
                    FirstApproverID := ApprovalEntry."Approver ID";
                    if ApprovalUserSetup.Get(FirstApproverID) then
                    EmpNo := ApprovalUserSetup."Employee No."
                    else
                    EmpNo := FirstApproverID;
                    DateTimeFirstApprove := Format(ApprovalEntry."Last Date-Time Modified");
                    if UserSetup1.Get(FirstApproverID) then begin
                        UserSetup1.CalcFields("User Signature");
                    end;

                    ApprovalEntry.Reset();
                    ApprovalEntry.SetRange("Table ID", 64020);
                    ApprovalEntry.SetRange("Document No.", "Request Header"."No.");
                    ApprovalEntry.SetRange(Status, ApprovalEntry.Status::Approved);
                    ApprovalEntry.SetRange("Sequence No.", 2);
                    if ApprovalEntry.FindFirst() then begin
                        SecondApproverID := ApprovalEntry."Approver ID";
                        DateTimeSecondApprove := Format(ApprovalEntry."Last Date-Time Modified");
                        if UserSetup2.Get(SecondApproverID) then begin
                            UserSetup2.CalcFields("User Signature");
                        end;
                    end;

                    ApprovalEntry.Reset();
                    ApprovalEntry.SetRange("Table ID", 52203678);
                    ApprovalEntry.SetRange("Document No.", "Request Header"."No.");
                    ApprovalEntry.SetRange(Status, ApprovalEntry.Status::Approved);
                    ApprovalEntry.SetRange("Sequence No.", 3);
                    if ApprovalEntry.FindFirst() then begin
                        ThirdApproverID := ApprovalEntry."Approver ID";
                        DateTimeThirdApprove := Format(ApprovalEntry."Last Date-Time Modified");
                        if UserSetup3.Get(ThirdApproverID) then begin
                            UserSetup3.CalcFields("User Signature");
                        end;
                    end;

                    ApprovalEntry.Reset();
                    ApprovalEntry.SetRange("Table ID", 52203678);
                    ApprovalEntry.SetRange("Document No.", "Request Header"."No.");
                    ApprovalEntry.SetRange(Status, ApprovalEntry.Status::Approved);
                    ApprovalEntry.SetRange("Sequence No.", 4);
                    if ApprovalEntry.FindFirst() then begin
                        FourthApproverID := ApprovalEntry."Approver ID";
                        DateTimeFourthApprove := Format(ApprovalEntry."Last Date-Time Modified");
                        if UserSetup4.Get(FourthApproverID) then begin
                            UserSetup4.CalcFields("User Signature");
                        end;
                    end;
                    ApprovalEntry.Reset();
                    ApprovalEntry.SetRange("Table ID", 52203678);
                    ApprovalEntry.SetRange("Document No.", "Request Header"."No.");
                    ApprovalEntry.SetRange(Status, ApprovalEntry.Status::Approved);
                    ApprovalEntry.SetRange("Sequence No.", 5);
                    if ApprovalEntry.FindFirst() then begin
                        FifthApproverID := ApprovalEntry."Approver ID";
                        DateTimeFifthApprove := Format(ApprovalEntry."Last Date-Time Modified");
                        if UserSetup5.Get(FifthApproverID) then begin
                            UserSetup5.CalcFields("User Signature");
                        end;
                    end;
                end;

                RequestLines.Reset();
                RequestLines.SetRange("Request No", "Request Header"."No.");
                if RequestLines.FindFirst() then begin
                    if "Request Header"."Currency Code" = '' then
                        "Request Header"."Currency Code" := 'KES';
                    RequestLines.CalcSums("Net Allowance Amount");
                    AmountX := Round(RequestLines."Net Allowance Amount");
                    // RepCheck.InitTextVariable;
                    // RepCheck.FormatNoText(NoText, AmountX, "Request Header"."Currency Code");
                    AmountinWords := NoText[1];
                end;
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
        UserSetup: Record "User Setup";
        ApprovalEntry: Record "Approval Entry";
        SenderID: Code[80];
        DateTimeSend: Text;
        SenderSignature: Variant;
        FirstApproverID: Code[80];
        DateTimeFirstApprove: Text;
        FirstApproveSignature: Variant;
        SecondApproverID: Code[80];
        DateTimeSecondApprove: Text;
        SecondApproveSignature: Variant;
        ThirdApproverID: Code[80];
        DateTimeThirdApprove: Text;
        ThirdApproveSignature: Variant;
        FourthApproverID: Code[80];
        DateTimeFourthApprove: Text;
        FourthApproveSignature: Variant;
        FifthApproverID: Code[80];
        DateTimeFifthApprove: Text;
        FifthApproveSignature: Variant;
        UserSetup1: Record "User Setup";
        UserSetup2: Record "User Setup";
        UserSetup3: Record "User Setup";
        UserSetup4: Record "User Setup";
        UserSetup5: Record "User Setup";
        UserSetup6: Record "User Setup";
        Destination: Text;
        AmountX: Decimal;
        AmountinWords: Text;
        NoText: array[2] of Text;
        RepCheck: Report Check;
        RequestLines: Record "Request Lines";
        Codefactory: Codeunit IanSoftFactory;
        Approver: array[8] of Text[100];
        Title: array[8] of Text[100];
        Caption: array[8] of Text[100];
        ApprovalDateTime: array[8] of DateTime;
        AppUserSetup: array[5] of Record "User Setup";
        ApprovalUserSetup:  Record "User Setup";
        Emp: Record Employee;
        EmpNo:Text;

    procedure Header(RequestHeader: Record "Request Header")
    begin
    end;
}


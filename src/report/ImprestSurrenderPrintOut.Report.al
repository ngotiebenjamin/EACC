report 52203495 "Imprest Surrender Print Out"
{
    DefaultLayout = RDLC;
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = all;
    RDLCLayout = './ssrs/Imprest Surrender Print Out.rdlc';

    dataset
    {
        dataitem("Request Header"; "Request Header")
        {
            CalcFields = "Imprest Amount";
            PrintOnlyIfDetail = true;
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
            column(Purpose_RequestHeader; "Request Header".Purpose)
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
            dataitem("Request Lines"; "Request Lines")
            {
                DataItemLink = "Request No" = FIELD("No.");
                column(AccountNo_RequestLines; "Request Lines"."Account No")
                {
                }
                column(AccountName_RequestLines; "Request Lines"."Account Name")
                {
                }
                column(Description_RequestLines; "Request Lines".Description)
                {
                }
                column(Amount_RequestLines; "Request Lines".Amount)
                {
                }
                column(AmountLCY_RequestLines; "Request Lines"."Amount (LCY)")
                {
                }
                column(ExchangeRate_RequestLines; "Request Lines"."Exchange Rate")
                {
                }

                trigger OnAfterGetRecord()
                begin
                    "Request Lines"."Account Name" := UpperCase("Request Lines"."Account Name");
                    "Request Lines".Description := UpperCase("Request Lines".Description);
                end;
            }

            trigger OnAfterGetRecord()
            begin
                "Request Header".Purpose := UpperCase("Request Header".Purpose);
                ApprovalEntry.Reset();
                ApprovalEntry.SetRange("Table ID", 64020);
                ApprovalEntry.SetRange("Document No.", "Request Header"."No.");
                ApprovalEntry.SetRange(Status, ApprovalEntry.Status::Approved);
                if ApprovalEntry.FindFirst() then begin
                    SenderID := ApprovalEntry."Sender ID";
                    DateTimeSend := Format(ApprovalEntry."Date-Time Sent for Approval");
                    if UserSetup.Get(SenderID) then begin
                        UserSetup.CalcFields("User Signature");
                    end;
                end;

                ApprovalEntry.Reset();
                ApprovalEntry.SetRange("Table ID", 64020);
                ApprovalEntry.SetRange("Document No.", "Request Header"."No.");
                ApprovalEntry.SetRange(Status, ApprovalEntry.Status::Approved);
                ApprovalEntry.SetRange("Sequence No.", 1);
                if ApprovalEntry.FindSet then begin
                    FirstApproverID := ApprovalEntry."Approver ID";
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
                    ApprovalEntry.SetRange("Table ID", 64020);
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
                    ApprovalEntry.SetRange("Table ID", 64020);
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
                    ApprovalEntry.SetRange("Table ID", 64020);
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
                    if "Request Header"."Currency Code" = '' then begin
                        "Request Header"."Currency Code" := 'KES';
                        "Request Header"."Exchange Rate" := 1;
                    end;
                    RequestLines.CalcSums(Amount);
                    AmountX := Round(RequestLines.Amount);
//RepCheck.InitTextVariable;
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

    procedure Header(RequestHeader: Record "Request Header")
    begin
    end;
}


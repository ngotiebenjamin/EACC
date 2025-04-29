report 52203483 "Allowance Print Out"
{
       DefaultLayout = RDLC;
    RDLCLayout = './ssrs/AllowancePrintOut.rdl';

    dataset
    {
        dataitem("Request Header"; "Request Header")
        {
            CalcFields = "Imprest Amount";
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
            column(SenderSignature; UserSetup.Signature)
            {
            }
            column(FirstApproverID; FirstApproverID)
            {
            }
            column(DateTimeFirstApprove; DateTimeFirstApprove)
            {
            }
            column(FirstApproveSignature; UserSetup1.Signature)
            {
            }
            column(SecondApproverID; SecondApproverID)
            {
            }
            column(DateTimeSecondApprove; DateTimeSecondApprove)
            {
            }
            column(SecondApproveSignature; UserSetup2.Signature)
            {
            }
            column(ThirdApproverID; ThirdApproverID)
            {
            }
            column(DateTimeThirdApprove; DateTimeThirdApprove)
            {
            }
            column(ThirdApproveSignature; UserSetup3.Signature)
            {
            }
            column(FourthApproverID; FourthApproverID)
            {
            }
            column(DateTimeFourthApprove; DateTimeFourthApprove)
            {
            }
            column(FourthApproveSignature; UserSetup4.Signature)
            {
            }
            column(FifthApproverID; FifthApproverID)
            {
            }
            column(DateTimeFifthApprove; DateTimeFifthApprove)
            {
            }
            column(FifthApproveSignature; UserSetup5.Signature)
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
                column(NetAllowanceAmount_RequestLines; "Request Lines"."Net Allowance Amount")
                {
                }
                column(TaxAmount_RequestLines; "Request Lines"."Tax Amount")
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
                column(EmployeeNo_RequestLines; "Request Lines"."Employee No")
                {
                }
                column(EmployeeName_RequestLines; "Request Lines"."Employee Name")
                {
                }
                column(AHL_Amount; "Request Lines"."AHL Amount")
                {
                }
            }

            trigger OnAfterGetRecord()
            begin

                ApprovalEntry.Reset;
                // ApprovalEntry.SetRange("Table ID", 64020);
                ApprovalEntry.SetRange("Document No.", "Request Header"."No.");
                //ApprovalEntry.SETRANGE(Status,ApprovalEntry.Status::Approved);
                if ApprovalEntry.FindFirst then begin
                    SenderID := ApprovalEntry."Sender ID";
                    DateTimeSend := Format(ApprovalEntry."Date-Time Sent for Approval");
                    if UserSetup.Get(SenderID) then begin
                        UserSetup.CalcFields(Signature);
                    end;
                end;

                ApprovalEntry.Reset;
                //ApprovalEntry.SetRange("Table ID", 64020);
                ApprovalEntry.SetRange("Document No.", "Request Header"."No.");
                ApprovalEntry.SetRange(Status, ApprovalEntry.Status::Approved);
                ApprovalEntry.SetRange("Sequence No.", 1);
                if ApprovalEntry.FindFirst then begin

                    FirstApproverID := ApprovalEntry."Approver ID";
                    DateTimeFirstApprove := Format(ApprovalEntry."Last Date-Time Modified");
                    if UserSetup1.Get(FirstApproverID) then begin
                        UserSetup1.CalcFields(Signature);

                    end;
                    ApprovalEntry.Reset;
                    // ApprovalEntry.SetRange("Table ID", 64020);
                    ApprovalEntry.SetRange("Document No.", "Request Header"."No.");
                    ApprovalEntry.SetRange(Status, ApprovalEntry.Status::Approved);
                    ApprovalEntry.SetRange("Sequence No.", 2);
                    if ApprovalEntry.FindFirst then begin
                        SecondApproverID := ApprovalEntry."Approver ID";
                        DateTimeSecondApprove := Format(ApprovalEntry."Last Date-Time Modified");
                        if UserSetup2.Get(SecondApproverID) then begin
                            UserSetup2.CalcFields(Signature);
                        end;
                    end;

                    ApprovalEntry.Reset;
                    //ApprovalEntry.SetRange("Table ID", 64020);
                    ApprovalEntry.SetRange("Document No.", "Request Header"."No.");
                    ApprovalEntry.SetRange(Status, ApprovalEntry.Status::Approved);
                    ApprovalEntry.SetRange("Sequence No.", 3);
                    if ApprovalEntry.FindFirst then begin
                        ThirdApproverID := ApprovalEntry."Approver ID";
                        DateTimeThirdApprove := Format(ApprovalEntry."Last Date-Time Modified");
                        if UserSetup3.Get(ThirdApproverID) then begin
                            UserSetup3.CalcFields(Signature);
                        end;
                    end;
                    ApprovalEntry.Reset;
                    //ApprovalEntry.SetRange("Table ID", 64020);
                    ApprovalEntry.SetRange("Document No.", "Request Header"."No.");
                    ApprovalEntry.SetRange(Status, ApprovalEntry.Status::Approved);
                    ApprovalEntry.SetRange("Sequence No.", 4);
                    if ApprovalEntry.FindFirst then begin
                        FourthApproverID := ApprovalEntry."Approver ID";
                        DateTimeFourthApprove := Format(ApprovalEntry."Last Date-Time Modified");
                        if UserSetup4.Get(FourthApproverID) then begin
                            UserSetup4.CalcFields(Signature);
                        end;
                    end;

                    ApprovalEntry.Reset;
                    // ApprovalEntry.SetRange("Table ID", 64020);
                    ApprovalEntry.SetRange("Document No.", "Request Header"."No.");
                    ApprovalEntry.SetRange(Status, ApprovalEntry.Status::Approved);
                    ApprovalEntry.SetRange("Sequence No.", 5);
                    if ApprovalEntry.FindFirst then begin
                        FifthApproverID := ApprovalEntry."Approver ID";
                        DateTimeFifthApprove := Format(ApprovalEntry."Last Date-Time Modified");
                        if UserSetup5.Get(FifthApproverID) then begin
                            UserSetup5.CalcFields(Signature);
                        end;
                    end;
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
}


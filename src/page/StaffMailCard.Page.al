page 52203848 "Staff Mail Card"
{
    PageType = Card;
    UsageCategory = Documents;
    Applicationarea = all;
    SourceTable = "Mail Header";


    layout
    {
        area(content)
        {
            group(General)
            {
                Editable = PageEditable;
                field(No; Rec.No)
                {
                    Editable = false;
                    ApplicationArea = all;
                }
                field(Subject; Rec.Subject)
                {
                    Applicationarea = all;
                }
                field("Mail Body"; Rec."Mail Body")
                {
                    ColumnSpan = 10;
                    MultiLine = true;
                    RowSpan = 50;
                    ApplicationArea = all;
                }
            }
            group("Audit Trail")
            {
                Editable = false;
                field(Sent; Rec.Sent)
                {
                    Applicationarea = all;
                }
                field("Created On"; Rec."Created On")
                {
                    Applicationarea = all;
                }
                field("Created By"; Rec."Created By")
                {
                    Applicationarea = all;
                }
                field("Sent On"; Rec."Sent On")
                {
                    Applicationarea = all;
                }
                field("Sent By"; Rec."Sent By")
                {
                    Applicationarea = all;
                }
            }
            part(Control11; "Staff Mail Subform")
            {
                Editable = PageEditable;
                ApplicationArea = all;
                SubPageLink = "Header No" = FIELD(No);
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            action("Assign Employees")
            {
                Enabled = PageEditable;
                Image = Add;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    Clear(MailLookup);
                    Rec.TestField(Subject);
                    Employee.Reset();
                    Employee.SetRange(Status, Employee.Status::Active);
                    Employee.SetFilter("Type of Employee", '%1|%2|%3',
                                       Employee."Type of Employee"::Contract, Employee."Type of Employee"::"Expertriate-Non-Payable",
                                       Employee."Type of Employee"::Seconded);
                    if Employee.FindSet then begin
                        MailLookup.SetTableView(Employee);
                        MailLookup.LookupMode := true;
                        MailLookup.InitializePaarams(Rec.No, 0);
                        MailLookup.RunModal;
                    end;
                end;
            }
            action("Send Mail")
            {
                Enabled = PageEditable;
                Image = SendMail;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    Rec.TestField(Sent, false);
                    Rec.TestField(Subject);
                    Rec.TestField("Mail Body");
                    MailLines.Reset();
                    MailLines.SetRange("Header No", Rec.No);
                    if not MailLines.FindFirst() then
                        Error('No recepients found');

                    IanSoftFactory.IanSentEmailToSelectedReceivers(Rec);
                    MailLines.Reset();
                    MailLines.SetRange("Header No", Rec.No);
                    MailLines.SetRange(Sent, false);
                    if not MailLines.FindFirst() then begin
                        Rec.Sent := true;
                        Rec."Sent By" := UserId;
                        Rec."Sent On" := CreateDateTime(Today, Time);
                        Rec.Modify;
                        CurrPage.Close();
                    end else
                        Message('Not all staff got the mail, kindly retry');
                end;
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        PageEditable := true;
        if Rec.Sent then
            PageEditable := false;
    end;

    trigger OnOpenPage()
    begin
        PageEditable := true;
        if Rec.Sent then
            PageEditable := false;
    end;

    var
        MailLookup: Page "Mail Lookup";
        Employee: Record Employee;
        IanSoftFactory: Codeunit IanSoftFactory;
        MailLines: Record "Mail Lines";
        PageEditable: Boolean;
}


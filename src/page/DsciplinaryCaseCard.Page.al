page 52203508 "Disciplinary Case Card"
{
    PageType = Card;
    UsageCategory = Documents;
    Applicationarea = all;
    SourceTable = "Disciplinary Case Header";

    layout
    {
        area(content)
        {
            group("Header Details")
            {
                Editable = HRAdmin;
                field(No; Rec.No)
                {
                    Applicationarea = all;
                }
                field("Employee No"; Rec."Employee No")
                {
                    Applicationarea = all;
                }
                field("Employee Name"; Rec."Employee Name")
                {
                    Applicationarea = all;
                }
                field("Global Dimension 1 Code"; Rec."Global Dimension 1 Code")
                {
                    Applicationarea = all;
                }
                field("Global Dimension 2 Code"; Rec."Global Dimension 2 Code")
                {
                    Applicationarea = all;
                }
                field(Offender; Rec.Offender)
                {
                    Applicationarea = all;
                }
                field("Name of Offender"; Rec."Name of Offender")
                {
                    Applicationarea = all;
                }
                field("Type of Offense"; Rec."Type of Offense")
                {
                    Applicationarea = all;
                }
                field("Offense Description"; Rec."Offense Description")
                {
                    Applicationarea = all;
                }
                field(Witness; Rec.Witness)
                {
                    Applicationarea = all;
                }
                field("Witness Name"; Rec."Witness Name")
                {
                    Applicationarea = all;
                }
                field("Policy Violated"; Rec."Policy Violated")
                {
                    Applicationarea = all;
                }
                field("Disciplinary Findings"; Rec."Disciplinary Findings")
                {
                    Applicationarea = all;
                }
                field(Verdict; Rec.Verdict)
                {
                    Applicationarea = all;
                }
                field("Surcharge Employee"; Rec."Surcharge Employee")
                {
                    Applicationarea = all;
                }
                field(Amount; Rec.Amount)
                {
                    Applicationarea = all;
                }
                field(Status; Rec.Status)
                {
                    Applicationarea = all;
                }
                field("HRO Name"; Rec."HRO Name")
                {
                    Applicationarea = all;
                }
                field("HRO Emp No"; Rec."HRO Emp No")
                {
                    Applicationarea = all;
                }
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            action("Report Case")
            {
                Image = Register;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Visible = NewVisible AND NOT ArchiveVisible;

                trigger OnAction()
                begin
                    Rec.TestField(Status, Rec.Status::New);
                    if not Confirm('Are you sure you want to report the case no. ' + Format(Rec.No) + ' ?') then
                        exit;

                    Disciplinarymanagement.IanOnReportDisciplinaryCase(Rec);
                end;
            }
            action("Archive Case")
            {
                Image = Archive;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Visible = ReportedVisible AND NOT ArchiveVisible;

                trigger OnAction()
                begin

                    Rec.TestField(Status, Rec.Status::Reported);
                    if not Confirm('Are you sure you want to Archive the case no. ' + Format(Rec.No) + ' ?') then
                        exit;

                    GrievanceDisciplinary.IanCloseDisciplinary(Rec.No);
                end;
            }
            action(Attachments)
            {
                ApplicationArea = All;
                Caption = 'Attachments';
                Image = Attach;
                Promoted = true;
                PromotedCategory = Category9;
                ToolTip = 'Add a file as an attachment. You can attach images as well as documents.';

                trigger OnAction()
                var
                    DocumentAttachmentDetails: Page "Document Attachment Details";
                    RecRef: RecordRef;
                begin
                    RecRef.GetTable(Rec);
                    DocumentAttachmentDetails.OpenForRecRef(RecRef);
                    DocumentAttachmentDetails.RunModal;
                end;
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin

        IanControlAppearance();
    end;

    trigger OnAfterGetRecord()
    begin

        IanControlAppearance();
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Rec.Validate(Type, Rec.Type::Disciplinary);
    end;

    trigger OnOpenPage()
    begin

        IanControlAppearance();
    end;

    var
        Disciplinarymanagement: Codeunit "Disciplinary management";
        NewVisible: Boolean;
        ReportedVisible: Boolean;
        ArchiveVisible: Boolean;
        Text0001: Label 'Disciplinary,Grievance';
        GrievanceLinesVisible: Boolean;
        DisciplinaryLinesVisible: Boolean;
        GrievanceDisciplinary: Codeunit "Grievance & Disciplinary";
        HRAdmin: Boolean;

    local procedure IanControlAppearance()
    var
    UserSetup: Record "User Setup";
    begin
       if UserSetup.Get(UserId) then begin
            if UserSetup."Is HR Admin" then
            HRAdmin := true;
        end;
        if Rec.Status in [Rec.Status::New] then begin
            NewVisible := true;
        end else
            NewVisible := false;

        if Rec.Status in [Rec.Status::Reported] then begin
            ReportedVisible := true;
        end else
            ReportedVisible := false;


        if Rec.Status in [Rec.Status::Resolved] then begin
            ArchiveVisible := true;
        end else
            ArchiveVisible := false;

        if Rec.Type in [Rec.Type::Disciplinary] then
            DisciplinaryLinesVisible := true
        else
            DisciplinaryLinesVisible := false;

        if Rec.Type in [Rec.Type::Grievance] then
            GrievanceLinesVisible := true
        else
            GrievanceLinesVisible := false;
    end;
}


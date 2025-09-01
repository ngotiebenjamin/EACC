page 52203468 "Change Request Card"
{
    PageType = Card;
    UsageCategory = Documents;
    Applicationarea = all;
    SourceTable = "Employee Change Request";


    layout
    {
        area(content)
        {
            group(General)
            {
                field("No."; Rec."No.")
                {
                    Editable = false;
                }
                field("Nature of Change"; Rec."Nature of Change")
                {

                    trigger OnValidate()
                    begin
                        IanControlAppearance;
                        CurrPage.Update();
                    end;
                }
                field("Employee No"; Rec."Employee No")
                {
                    Applicationarea = all;
                }
                field("Employee Name"; Rec."Employee Name")
                {
                    Editable = false;
                    ApplicationArea = all;
                }

                field("Current Grade"; Rec."Current Grade")
                {
                    Editable = false;
                    ApplicationArea = all;
                }
                field("Current Step"; Rec."Current Step")
                {
                    Editable = false;
                    ApplicationArea = all;
                }
                group("New Terms")
                {
                    ShowCaption = false;
                    Visible = IncrementVisible;
                field("New Grade"; Rec."New Grade")
                {
                    //  Visible = IncrementVisible;
                    ApplicationArea = all;
                }
                field("New Step"; Rec."New Step")
                {
                    //  Visible = IncrementVisible;
                    ApplicationArea = all;
                }
               
                }
                group(Station)
                {
                    ShowCaption =false;
                    Visible = StationVisible;
                    field("Current Department"; Rec."Current Department")
                    {
                        ApplicationArea = all;
                    }
                    field("Current Department Name"; Rec."Current Department Name")
                    {
                        ApplicationArea = all;
                        Editable = false;
                    }
                    field("New Department"; Rec."New Department")
                    {
                        ApplicationArea = all;
                    }
                    field("New Department Name"; Rec."New Department Name")
                    {
                        ApplicationArea = all;
                        Editable = false;
                    }

                }
                 field("Effective Date"; Rec."Effective Date")
                {
                    // Visible = IncrementVisible;
                    ApplicationArea = all;
                }
                field("Current Job"; Rec."Current Job")
                {
                    Editable = false;
                    ApplicationArea = all;
                    Visible = false;
                }
                field("Approval Status"; Rec."Approval Status")
                {
                    Applicationarea = all;
                }
                field("Approval Entries"; Rec."Approval Entries")
                {
                    Applicationarea = all;
                }
            }
            part("Depedants Change Subform"; "Employee Dependants C")
            {
                Caption = 'Depedants Change Subform';
                Applicationarea = all;
                SubPageLink = "Employee No." = FIELD("Employee No"),
                              "Change No" = FIELD("No.");
                Visible = MedicalDependantsVisible;
            }
            part("Relatives Change Subform"; "Employee Relatives Change")
            {
                Caption = 'Relatives Change Subform';
                Applicationarea = all;
                SubPageLink = "Employee No." = FIELD("Employee No"),
                              "Change No" = FIELD("No.");
                Visible = NextofKinVisible;
            }
            part("Beneficiaries Change Subform"; "Employee Beneficiaries Change")
            {
                Caption = 'Beneficiaries Change Subform';
                Applicationarea = all;
                SubPageLink = "Employee No." = FIELD("Employee No"),
                              "Change No" = FIELD("No.");
                Visible = BeneficiariesVisible;
            }
            part("Work Exp Change Subform"; "Employee Work History Change")
            {
                Caption = 'Work Exp Change Subform';
                Applicationarea = all;
                SubPageLink = "Employee No." = FIELD("Employee No"),
                              "Change No" = FIELD("No.");
                Visible = WorkHistoryVisible;
            }
            part("Professional Bodies Change Subform"; "Employee Proffesional Bodies C")
            {
                Caption = 'Professional Bodies Change Subform';
                Applicationarea = all;
                SubPageLink = "Employee No." = FIELD("Employee No"),
                              "Change No" = FIELD("No.");
                Visible = ProffesionalBodiesVisible;
            }
            part("Qualifications Change Subform"; "Employee Qualifications Change")
            {
                Caption = 'Qualifications Change Subform';
                Applicationarea = all;
                SubPageLink = "Employee No." = FIELD("Employee No"),
                              "Change No" = FIELD("No.");
                Visible = QualificationVisible;
            }
            part("Emergency Contacts Change Subform"; "Employee Emergency Contacts C")
            {
                Caption = 'Emergency Contacts Change Subform';
                Applicationarea = all;
                SubPageLink = "Employee No." = FIELD("Employee No"),
                              "Change No" = FIELD("No.");
                Visible = EmergencyContactVisible;
            }
            part("Asset Assignment Subform"; "Misc. artical information ch")
            {
                Caption = 'Asset Assignment Subform';
                Applicationarea = all;
                SubPageLink = "Employee No." = FIELD("Employee No"),
                              "Change No" = FIELD("No.");
                Visible = AssetVisible;
            }
            part(Control18; "Employee Bio Data Change")
            {
                Applicationarea = all;
                SubPageLink = "Change No." = FIELD("No.");
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            action("Send Approval Request")
            {
                Image = SendApprovalRequest;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    if not Confirm('Are you sure you want to effect change') then
                        exit;

                    if ApprovalsMgmtCust.CheckEmployeeChangeRequestApprovalPossible(Rec) then
                        ApprovalsMgmtCust.OnSendEmployeeChangeRequestForApproval(Rec);
                end;
            }
            action("Cancel Approval Request")
            {
                Image = CancelApprovalRequest;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    if not Confirm('Are you sure you want to effect change') then
                        exit;

                    if ApprovalsMgmtCust.CheckEmployeeChangeRequestApprovalPossible(Rec) then
                        ApprovalsMgmtCust.OnCancelEmployeeChangeRequestApprovalRequest(Rec);
                end;
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        IanControlAppearance;
    end;

    trigger OnOpenPage()
    begin
        IanControlAppearance;
    end;

    var
        QualificationVisible: Boolean;
        WorkHistoryVisible: Boolean;
        EmergencyContactVisible: Boolean;
        NextofKinVisible: Boolean;
        BeneficiariesVisible: Boolean;
        AssetVisible: Boolean;
        MedicalDependantsVisible: Boolean;
        ProffesionalBodiesVisible: Boolean;
        EmployeeChangeRequest: Codeunit "Change Request Management";
        ApprovalsMgmtCust: Codeunit "Approvals Mgmt. Ext";
        IncrementVisible: Boolean;
        StationVisible: Boolean;

    local procedure IanControlAppearance()
    begin
        if Rec."Nature of Change" in [Rec."Nature of Change"::Qualifications] then
            QualificationVisible := true
        else
            QualificationVisible := false;

        if Rec."Nature of Change" in [Rec."Nature of Change"::"Work History"] then
            WorkHistoryVisible := true
        else
            WorkHistoryVisible := false;


        if Rec."Nature of Change" in [Rec."Nature of Change"::"Next Of Kin"] then
            NextofKinVisible := true
        else
            NextofKinVisible := false;


        if Rec."Nature of Change" in [Rec."Nature of Change"::Beneficiaries] then
            BeneficiariesVisible := true
        else
            BeneficiariesVisible := false;

        if Rec."Nature of Change" in [Rec."Nature of Change"::"Emergency Contacts"] then
            EmergencyContactVisible := true
        else
            EmergencyContactVisible := false;


        if Rec."Nature of Change" in [Rec."Nature of Change"::"Proffesional Bodies"] then
            ProffesionalBodiesVisible := true
        else
            ProffesionalBodiesVisible := false;

        if Rec."Nature of Change" in [Rec."Nature of Change"::"Medical Dependants"] then
            MedicalDependantsVisible := true
        else
            MedicalDependantsVisible := false;

        if Rec."Nature of Change" in [Rec."Nature of Change"::"Asset Assignment"] then
            AssetVisible := true
        else
            AssetVisible := false;
        if Rec."Nature of Change" in [Rec."Nature of Change"::"Employment Terms"] then
            IncrementVisible := true
        else
            IncrementVisible := false;
        if Rec."Nature of Change" in [Rec."Nature of Change"::Transfer] then
            StationVisible := true
        else
            StationVisible := false;
    end;
}


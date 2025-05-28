page 52203990 "Shortlisting Criteria Card"
{
    ApplicationArea = All;
    Caption = 'Shortlisting Criteria Card';
    PageType = Card;
    SourceTable = "R. Shortlisting Criteria";
    
    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                 field("Shortlist No."; Rec."Shortlist No.")
                {
                    ApplicationArea = All;

                }
                field("Stage Code"; Rec."Stage Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Stage Code field.', Comment = '%';
                }
                field(Stage;Rec.Stage)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Stage field.', Comment = '%';
                }
               
                field("Qualification Type"; Rec."Qualification Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Qualification Type field.', Comment = '%';
                }
                field(Level; Rec.Level)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Level field.', Comment = '%';
                }
                field(Qualification; Rec.Qualification)
                {
                    Width = 50;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Qualification field.', Comment = '%';
                }
                field("Qualification Description"; Rec."Qualification Description")
                {
                    Width = 50;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Qualification Description field.', Comment = '%';
                }
                field("Unsuccessful Reason";Rec."Unsuccessful Reason")
                {
                    ApplicationArea = All;
                }
            
                field("Final Stage"; Rec."Final Stage")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Final Stage field.', Comment = '%';
                }
                field(Completed; Rec.Completed)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Done field.', Comment = '%';
                }
                field(Initialized;Rec.Initialized)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Initialized field.', Comment = '%';
                }
                
                // field(CommitteeFilter;CommitteeFilter)
                // {
                //     ApplicationArea = All;
                //     Caption = 'Committee Filter';
                //     ToolTip = 'Filter to show only entries for the selected committee.';
                //     TableRelation = "Shortlisting Members"."Commitee No" where("ShortList No"=field("Shortlist No."));
                //     trigger OnValidate()
                //     var
                //     ShortlistMemberEntries: Record "Shortlist Member Entries";
                //     begin
                     
                //     end;
                // }
            }
            part(ShortlistMemberEntries; "Shortlisting Entries")
            {
                ApplicationArea = All;
                Caption = 'Shortlist Member Entries';
                SubPageLink = "Shortlist No" = field("Shortlist No."),
                              "Stage Code" = field("Stage Code");
                              UpdatePropagation = Both;
            }
        }
    }
    actions{
        area(Processing)
        {
            action(Initialize)
            {
                ApplicationArea = All;
                Caption = 'Initialize';
                ToolTip = 'Initializes the shortlisting criteria for the selected stage.';
                Promoted = true;
                PromotedCategory = Process;
                trigger OnAction()
                var
                    ShortlistingCommittee: Record "Shortlisting Committee";
                    ConfirmManagement: Codeunit "Confirm Management";

                begin
                    ShortlistingCommittee.Get(Rec."Shortlist No.");
                    if not ConfirmManagement.GetResponseOrDefault(StrSubstNo('Do you want to initialize the shortlisting criteria for stage %1 of requisition %2?', Rec."Stage Code", ShortlistingCommittee."Requisition No"), false) then
                        exit;
                    ShortList.InitializeShortlistingStage(Rec."Shortlist No.", Rec."Stage Code");
                end;

            }
            action("Run Shortlisting")
            {
                ApplicationArea = All;
                Caption = 'Run Shortlisting';
                ToolTip = 'Runs the shortlisting process for the selected stage.';
                Image = Process;
                Promoted = true;
                PromotedCategory = Process;
                trigger OnAction()
                var
                    ShortlistingCommittee: Record "Shortlisting Committee";
                    ConfirmManagement: Codeunit "Confirm Management";

                begin
                    ShortlistingCommittee.Get(Rec."Shortlist No.");
                    if not ConfirmManagement.GetResponseOrDefault(StrSubstNo('Do you want to run the shortlisting process for stage %1 of requisition %2?', Rec."Stage Code", ShortlistingCommittee."Requisition No"), false) then
                        exit;
                    ShortList.Shortlist(Rec."Shortlist No.", Rec."Stage Code");
                end;
            }
            action("Consolidate Results")
            {
                ApplicationArea = All;
                Caption = 'Consolidate Results';
                ToolTip = 'Consolidates the results of the shortlisting process for the selected stage.';
                Image = Process;
                Promoted = true;
                PromotedCategory = Process;
                trigger OnAction()
                var
                    ShortlistingCommittee: Record "Shortlisting Committee";
                    ConfirmManagement: Codeunit "Confirm Management";

                begin
                    ShortlistingCommittee.Get(Rec."Shortlist No.");
                    if not ConfirmManagement.GetResponseOrDefault(StrSubstNo('Do you want to consolidate the results for stage %1 of requisition %2?', Rec."Stage Code", ShortlistingCommittee."Requisition No"), false) then
                        exit;
                    ShortList.ConsolidateShortlistingStage(Rec."Shortlist No.", Rec."Stage Code");
                end;
            }
        }
    }
    var
    CommitteeFilter: Code[20];
        ShortList: Codeunit "Shortlisting Management";

        trigger OnAfterGetRecord()
        begin
            if Rec.Completed then
            CurrPage.Editable := false
        end;
    
}

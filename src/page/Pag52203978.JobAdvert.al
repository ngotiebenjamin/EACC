page 52203978 "Job Advert"
{
    ApplicationArea = All;
    Caption = 'Job Advert';
    PageType = Card;
    SourceTable = "Job Advert";
    
    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                
                field("Advert No."; Rec."Advert No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Advert No. field.', Comment = '%';
                }
                field("Start Date";Rec."Start Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Start Date field.', Comment = '%';
                }
                field("End Date";Rec."End Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the End Date field.', Comment = '%';
                }
            }
            group(Desc)
            {
                ShowCaption = false;
                field(Description; Rec.Description)
                {
                    MultiLine = true;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Description field.', Comment = '%';
                }
            }
            group(PrefixGroup)
            {
                ShowCaption = false;
                field(VarPrefix;VarPrefix)
                {
                    Caption = 'Prefix';
                    ExtendedDatatype = RichContent;
                    MultiLine = true;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Prefix field.', Comment = '%';
                    trigger OnValidate()
                    begin
                        Rec.SetPrefix(VarPrefix);
                    end;
                }
              
            }
            group(SuffixGroup)
             
               {
                ShowCaption = false;
                field(VarSuffix;VarSuffix)
                {
                    Caption = 'Suffix';
                    ApplicationArea = All;
                     ExtendedDatatype = RichContent;
                    MultiLine = true;
                    ToolTip = 'Specifies the value of the Suffix field.', Comment = '%';
                    trigger OnValidate()
                    begin
                        Rec.SetSuffix(VarSuffix);
                        
                    end;
                }
               }
            part("Advert Channels"; "Advert Channels")
            {
                UpdatePropagation = Both;
                ApplicationArea = All;
                Caption = 'Channels';
                SubPageLink = "Advert No." = field("Advert No.");
            }
        }
    }
    actions{
        area(Processing)
        {
              action(Print)
                {
                    ApplicationArea = all;
                    Caption = 'Print';
                   Promoted = true;
                   PromotedCategory = Report;
                    trigger OnAction()
                    var
                    Advert: Record "Job Advert";
                    begin
                        Advert.Reset();
                        Advert.SetRange("Advert No.", Rec."Advert No.");
                        if Advert.FindFirst() then begin
                            REPORT.Run(Report::"Job Advert", true, false, Advert);
                        end else
                            Message('No Job Advert Found');
                    end;
                }
                action("Detailed Advert")
                {
                    ApplicationArea = All;
                    Caption = 'Detailed Advert';
                    Promoted = true;
                    PromotedCategory = Report;
                    trigger OnAction()
                    var
                        JobAdvert: Record "Job Advert";
                    begin
                        JobAdvert.Reset();
                        JobAdvert.SetRange("Advert No.", Rec."Advert No.");
                        if JobAdvert.FindFirst() then begin
                            REPORT.Run(Report::"Detailed Advert", true, false, JobAdvert);
                        end else
                            Message('No Job Advert Found');
                    end;
                }
        }
    }

    trigger OnAfterGetRecord()
    begin
        SetControlAppearance;
    end;
    var
    VarSuffix: Text;
    VarPrefix: Text;
    procedure SetControlAppearance()
    begin
        VarSuffix := Rec.GetSuffix();
        VarPrefix := Rec.GetPrefix();
    end;
}

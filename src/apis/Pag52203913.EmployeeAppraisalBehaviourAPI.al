page 52203913 EmployeeAppraisalBehaviourAPI
{
    APIGroup = 'apiGroup';
    APIPublisher = 'publisherName';
    APIVersion = 'v4.0';
    ApplicationArea = All;
    Caption = 'employeeAppraisalBehaviourAPI';
    DelayedInsert = true;
    EntityName = 'EmployeeAppraisalBehaviour';
    EntitySetName = 'EmployeeAppraisalBehaviour';
    PageType = API;
    SourceTable = "Employee Appraisal Behaviour";
    
    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(LineNo; Rec."Line No")
                {
                    Applicationarea = all;
                    
                }
                field(CategoryLineNo; Rec."Category Line No")
                {
                    Applicationarea = all;
                    
                }
                field(EmployeeNo; Rec."Employee No")
                {
                    Applicationarea = all;
                }
                field(AppraisalCode; Rec."Appraisal Code")
                {
                    Applicationarea = all;
                    
                }
                field(BehaviourName; Rec."Behaviour Name")
                {
                    Applicationarea = all;
                }
                field(Applicable; rec.Applicable)
                {
                    Applicationarea = all;
                }
                field(CurrentProficiencyLevel; Rec."Current Proficiency Level")
                {
                    Applicationarea = all;
                }
                field(ExpectedProficiencyLevel; Rec."Expected Proficiency Level")
                {
                    Applicationarea = all;
                }
                field(BehaviourDescription; Rec."Behaviour Description")
                {
                    Applicationarea = all;
                }
                field(SelfRating; Rec."Self Rating")
                {
                    Applicationarea = all;
                }
                field(AppraiserRating; Rec."Appraiser Rating")
                {
                    Applicationarea = all;
                }
                field(Peer1; Rec."Peer 1")
                {
                    Applicationarea = all;
                }
                field(Peer2; Rec."Peer 2")
                {
                    Applicationarea = all;
                }
                field(AgreedRating; Rec."Agreed Rating")
                {
                    Applicationarea = all;
                }
                field(OverallRemarks; Rec."Overall Remarks")
                {
                    Applicationarea = all;
                }
                field(AppraiseeRemark; Rec."Appraisee Remark")
                {
                    Applicationarea = all;
                }
                field(Peer1Remark; Rec."Peer 1 Remark")
                {
                    Applicationarea = all;
                }
                field(Peer2Remark; Rec."Peer 2 Remark")
                {
                    Applicationarea = all;
                }
                field(Weight; rec.Weight)
                {
                    Applicationarea = all;
                }
                field(Agree; rec.Agree)
                {
                    Applicationarea = all;
                }
                field(DisagreementComments; Rec."Disagreement Comments")
                {
                    Applicationarea = all;
                }
                field(MidYearAgreement; Rec."Mid Year Agreement")
                {
                    Applicationarea = all;
                }
                field(MidYearDisagreementComments; Rec."Mid Year Disagreement Comments")
                {
                    Applicationarea = all;
                }
                field(MidYearAppraiseeScore;Rec."Mid Year Appraisee Score")
                {
                    Applicationarea =All;
                }
                field(MidYearEmployeeRating; Rec."Mid Year Employee Rating")
                {
                    Applicationarea = all;
                }
                field(MidYearSupervisorRating; Rec."Mid Year Supervisor Rating")
                {
                    Applicationarea = all;
                }
                field(MidYearEmployeeComments; Rec."Mid Year Employee Comments")
                {
                    Applicationarea = all;
                }
                field(MidYearSupervisorComments; Rec."Mid Year Supervisor Comments")
                {
                    Applicationarea = all;
                }
            }
        }
    }
}

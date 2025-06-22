codeunit 52203491 "Document Attachment Mgmt Ext"
{
    [EventSubscriber(ObjectType::Page, Page::"Document Attachment Factbox", 'OnBeforeDrillDown', '', false, false)]
    local procedure DocumentAttachmentOnBeforeDrillDown(DocumentAttachment: Record "Document Attachment"; var RecRef: RecordRef)
    var
        RequestHeader: Record "Request Header";
        BankAccReconciliation: Record "Bank Acc. Reconciliation";
        LeaveApplication: Record "leave Application";
        TrainingApp: Record "Training Application";
        TrainingEvaluation: Record "Training Evaluation";
        ShortlistingCommittee: Record "ShortListing Committee";
        InterviewingCommittee: Record "Interviewing Committee";
        TrainingNeed:Record "Training Need";
        GroupTraining:Record "Group Training Header";
    begin
        case DocumentAttachment."Table ID" of
          
            DATABASE::"Request Header":
                begin
                    RecRef.Open(DATABASE::"Request Header");
                    if RequestHeader.Get(DocumentAttachment."No.") then RecRef.GetTable(RequestHeader);
                end;
         
            DATABASE::"Bank Acc. Reconciliation":
                begin
                    RecRef.Open(DATABASE::"Bank Acc. Reconciliation");
                    BankAccReconciliation.Reset();
                    BankAccReconciliation.SetRange("Bank Account No.", DocumentAttachment."No.");
                    if BankAccReconciliation.FindFirst then
                        RecRef.GetTable(BankAccReconciliation);
                end;
                Database::"leave Application":
                begin
                    RecRef.Open(DATABASE::"leave Application");
                    if LeaveApplication.Get(DocumentAttachment."No.") then
                     RecRef.GetTable(LeaveApplication);
                end;
                Database::"Training Application":
                begin
                    RecRef.Open(DATABASE::"Training Application");
                    if LeaveApplication.Get(DocumentAttachment."No.") then
                     RecRef.GetTable(TrainingApp);
                end;
                Database::"Training Evaluation":
                begin
                    RecRef.Open(DATABASE::"Training Evaluation");
                    if TrainingEvaluation.Get(DocumentAttachment."No.") then
                     RecRef.GetTable(TrainingEvaluation);
                end;
                Database::"ShortListing Committee":
                begin
                    RecRef.Open(DATABASE::"ShortListing Committee");
                    if ShortlistingCommittee.Get(DocumentAttachment."No.") then
                        RecRef.GetTable(ShortlistingCommittee);
                end;
                Database::"Interviewing Committee":
                begin
                    RecRef.Open(DATABASE::"Interviewing Committee");
                    if InterviewingCommittee.Get(DocumentAttachment."No.") then
                        RecRef.GetTable(InterviewingCommittee);
                end;
                Database::"Training Need":
                begin
                    RecRef.Open(DATABASE::"Training Need");
                    if TrainingNeed.Get(DocumentAttachment."No.") then
                        RecRef.GetTable(TrainingNeed);
                end;
                Database::"Group Training Header":
                begin
                    RecRef.Open(DATABASE::"Group Training Header");
                    if GroupTraining.Get(DocumentAttachment."No.") then
                        RecRef.GetTable(GroupTraining);
                end;
        end;
    end;

    [EventSubscriber(ObjectType::Page, Page::"Document Attachment Details", 'OnAfterOpenForRecRef', '', false, false)]
    local procedure DocumentAtachmentOnAfterOpenForRecRef(var DocumentAttachment: Record "Document Attachment"; var RecRef: RecordRef)
    var
        FieldRef: FieldRef;
        RecNo: Code[20];
        LineNo: Integer;
        RequestType: Enum "Request Type";
    begin
        case RecRef.Number of
            DATABASE::"Bank Acc. Reconciliation":
                begin
                    FieldRef := RecRef.Field(489);
                    RecNo := FieldRef.Value;
                    DocumentAttachment.SetRange("No.", RecNo);
                end;
            Database::"leave Application":
                begin
                     FieldRef := RecRef.Field(2);
                    RecNo := FieldRef.Value;
                    DocumentAttachment.SetRange("No.", RecNo);
                end;
                Database::"Training Application":
                begin
                    FieldRef := RecRef.Field(1);
                    RecNo := FieldRef.Value;
                    DocumentAttachment.SetRange("No.", RecNo);
                    DocumentAttachment.SetRange("Document Type", Enum::"Attachment Document Type"::"Training Application");
                end;
                Database::"Training Evaluation":
                begin
                    FieldRef := RecRef.Field(1);
                    RecNo := FieldRef.Value;
                    DocumentAttachment.SetRange("No.", RecNo);
                end;
                Database::"ShortListing Committee":
                begin
                    FieldRef := RecRef.Field(1);
                    RecNo := FieldRef.Value;
                    DocumentAttachment.SetRange("No.", RecNo);
                    DocumentAttachment.SetRange("Document Type", Enum::"Attachment Document Type"::"Shortlisting Committee");
                end;
                Database::"Interviewing Committee":
                begin
                    FieldRef := RecRef.Field(1);
                    RecNo := FieldRef.Value;
                    DocumentAttachment.SetRange("No.", RecNo);
                    DocumentAttachment.SetRange("Document Type", Enum::"Attachment Document Type"::"Interview Committee");
                end;
                Database::"Request Header":
                begin
                    FieldRef := RecRef.Field(1);
                    RecNo := FieldRef.Value;
                    DocumentAttachment.SetRange("No.", RecNo);
                    FieldRef := RecRef.Field(5);
                    RequestType := FieldRef.Value;
                    DocumentAttachment.SetRange("Document Type", GetRequestHeaderDocumentType(RequestType));
                end;
                Database::"Training Need":
                begin
                    FieldRef := RecRef.Field(1);
                    RecNo := FieldRef.Value;
                    DocumentAttachment.SetRange("No.", RecNo);
                    DocumentAttachment.SetRange("Document Type", Enum::"Attachment Document Type"::"Training Need");
                end;
                Database::"Group Training Header":
                begin
                    FieldRef := RecRef.Field(1);
                    RecNo := FieldRef.Value;
                    DocumentAttachment.SetRange("No.", RecNo);
                    DocumentAttachment.SetRange("Document Type", Enum::"Attachment Document Type"::"Training Need");
                end;
        end;
    end;

    local Procedure GetRequestHeaderDocumentType(RequestType: Enum "Request Type")AttachmentDocumentType: Enum "Attachment Document Type"
    var
    begin
        case RequestType of
            RequestType::Imprest:
                AttachmentDocumentType := AttachmentDocumentType::Imprest;
            RequestType::Surrender:
                AttachmentDocumentType := AttachmentDocumentType::Surrender;
            RequestType::Claim:
                AttachmentDocumentType := AttachmentDocumentType::Claim;
            RequestType::"Petty Cash":
                AttachmentDocumentType := AttachmentDocumentType::"Petty Cash";
            RequestType::"Staff_Board Allowance":
                AttachmentDocumentType := AttachmentDocumentType::"Staff-Board Allowance";
            RequestType::"Re-imbursement":
                AttachmentDocumentType := AttachmentDocumentType::"Re-imbursement";
            RequestType::"Salary Advance":
                AttachmentDocumentType := AttachmentDocumentType::"Salary Advance";
            RequestType::"Car Loan":
                AttachmentDocumentType := AttachmentDocumentType::"Car Loan";
            RequestType::Mortgage:
                AttachmentDocumentType := AttachmentDocumentType::Mortgage;
        end;
        exit(AttachmentDocumentType);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Document Attachment", 'OnAfterInitFieldsFromRecRef', '', false, false)]
    local procedure DocAttachmentOnAfterInitFieldsFromRecRef(var DocumentAttachment: Record "Document Attachment"; var RecRef: RecordRef)
    var
        FieldRef: FieldRef;
        RecNo: Code[20];
        LineNo: Integer;
        AttachmentDocumentType: Enum "Attachment Document Type";
        RequestType: Enum "Request Type";
    begin
        DocumentAttachment.Validate("Table ID", RecRef.Number);
        case RecRef.Number of
                Database::"leave Application":
                begin
                    FieldRef := RecRef.Field(2);
                    RecNo := FieldRef.Value;
                    DocumentAttachment.Validate("No.", RecNo);
                end;
                Database::"Training Application":
                begin
                    FieldRef := RecRef.Field(1);
                    RecNo := FieldRef.Value;
                    DocumentAttachment.Validate("No.", RecNo);
                end;
                Database::"Training Evaluation":
                begin
                    FieldRef := RecRef.Field(1);
                    RecNo := FieldRef.Value;
                    DocumentAttachment.Validate("No.", RecNo);
                end;
                Database::"ShortListing Committee":
                begin
                    FieldRef := RecRef.Field(1);
                    RecNo := FieldRef.Value;
                    DocumentAttachment.Validate("No.", RecNo);
                    DocumentAttachment.Validate("Document Type", AttachmentDocumentType::"Shortlisting Committee");
                end;
                Database::"Interviewing Committee":
                begin
                    FieldRef := RecRef.Field(1);
                    RecNo := FieldRef.Value;
                    DocumentAttachment.Validate("No.", RecNo);
                    DocumentAttachment.Validate("Document Type", AttachmentDocumentType::"Interview Committee");
                end;
                Database::"Request Header":
                begin
                    FieldRef := RecRef.Field(1);
                    RecNo := FieldRef.Value;
                    DocumentAttachment.Validate("No.", RecNo);
                    FieldRef := RecRef.Field(5);
                    RequestType := FieldRef.Value;
                    DocumentAttachment.Validate("Document Type", GetRequestHeaderDocumentType(RequestType));
                end;
                Database::"Training Need":
                begin
                    FieldRef := RecRef.Field(1);
                    RecNo := FieldRef.Value;
                    DocumentAttachment.Validate("No.", RecNo);
                    DocumentAttachment.Validate("Document Type", AttachmentDocumentType::"Training Need");
                end;
                Database::"Group Training Header":
                begin
                    FieldRef := RecRef.Field(1);
                    RecNo := FieldRef.Value;
                    DocumentAttachment.Validate("No.", RecNo);
                    DocumentAttachment.Validate("Document Type", AttachmentDocumentType::"Training Need");
                end;
        end;
    end;

    procedure PortalDocumentAttchment(RecordID: RecordID; Base64: Text; FileName: Text)
    var
        DocAttachment: Record "Document Attachment";
        RecRef: RecordRef;
        FieldRef: FieldRef;
        RecNo: Code[20];
        Base64Convert: Codeunit "Base64 Convert";
        TempBlob: Codeunit "Temp Blob";
        varInstream: InStream;
        varOutstream: OutStream;
    begin
        RecRef := RecordID.GetRecord;
        case RecRef.Number of 
          Database::"leave Application":
                begin
                     FieldRef := RecRef.Field(2);
                    RecNo := FieldRef.Value;
                end;
                Database::"Training Application":
                begin
                    FieldRef := RecRef.Field(1);
                    RecNo := FieldRef.Value;
                    
                end;
                Database::"Training Evaluation":
                begin
                    FieldRef := RecRef.Field(1);
                    RecNo := FieldRef.Value;
                end;
        end;
        TempBlob.CreateOutStream(varOutstream);
        TempBlob.CreateInStream(varInstream);
        Base64Convert.FromBase64(Base64, VarOutStream);
        DocAttachment.InitFieldsFromRecRef(RecRef);
        DocAttachment."Document Flow Sales" := RecRef.Number() = Database::"Sales Header";
        DocAttachment."Document Flow Purchase" := RecRef.Number() = Database::"Purchase Header";
        DocAttachment.SaveAttachmentFromStream(varInstream, RecRef, StrSubstNo('%1.pdf', FileName));
    end;

     procedure HasAttachment(TableId:Integer;DocNo: Code[20]; DocType: Enum "Attachment Document Type"):Boolean
    var
        DocumentAttachments: Record "Document Attachment";
    begin
        DocumentAttachments.Reset();
        DocumentAttachments.SetRange("Table ID",TableId);
        DocumentAttachments.SetRange("No.", DocNo);
        DocumentAttachments.SetRange("Document Type", DocType);
        if DocumentAttachments.FindSet() then
            exit(true)
        else
            exit(false);
          
    end;
}

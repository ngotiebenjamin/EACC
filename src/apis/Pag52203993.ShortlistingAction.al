page 52203993 ShortlistingAction
{
    APIGroup = 'apiGroup';
    APIPublisher = 'publisherName';
    APIVersion = 'v1.0';
    ApplicationArea = All;
    Caption = 'shortlistingAction';
    DelayedInsert = true;
    EntityName = 'entityName';
    EntitySetName = 'entitySetName';
    PageType = API;
    SourceTable = "ShortListing Committee";
    procedure HandleAction(CommitteeNo: Code[20]; ActionText: Text)
    var
    ShortListingManagement: Codeunit "ShortListing Management";
    begin
      case
        ActionText of
        'Approve':
            ShortListingManagement.ApproveShortlisting(CommitteeNo);
        'Reject':
            ShortListingManagement.RejectShortlisting(CommitteeNo);
        else
            Error('Invalid action specified.');
      end;  
    end;

}

codeunit 52203498 "Page Management Ext"
{
    trigger OnRun()
    begin

    end;

        [EventSubscriber(ObjectType::Codeunit, Codeunit::"Page Management", 'OnAfterGetPageID', '', true, true)]
    local Procedure OnAfterGetPageID(RecordRef: RecordRef; var PageId: Integer)
    begin
        if PageId = 0 then
            PageId := GetConditionalCardPageID(RecordRef);
    end;

      local procedure GetConditionalCardPageID(RecordRef: RecordRef): Integer
      var
      RequestHeader: Record "Request Header";
    begin
        case RecordRef.Number of
            DATABASE::"HR Jobs":
                exit(Page::"Hr Jobs Card");
            DATABASE::"Leave Application":
                exit(Page::"Leave Application Header");
            DATABASE::"Leave Plan":
                exit(Page::"Leave Plan Card");
            DATABASE::"Leave Recall":
                exit(Page::"Leave Recall Card");
            DATABASE::"Employee Overtime Application":
                exit(Page::"Overtime Card");
            DATABASE::"Job Requisition":
                exit(Page::"Hr Job Requisition Card");
            DATABASE::"Training Application":
                exit(Page::"Training Application Card");
            DATABASE::"Training Plan":
                exit(Page::"Training Plan");
            DATABASE::Employee:
                exit(Page::"Employee Card");
            DATABASE::"Committee Header":
                exit(Page::Committee);
            Database::"Request Header":
            begin
                RecordRef.GetTable(RequestHeader);
                exit(GetRequestHeaderPageID(RequestHeader));
            end;
        end;
        exit(0);
    end;

    Procedure GetRequestHeaderPageID(RequestHeader: Record "Request Header"): Integer
    var
    begin
        case RequestHeader."Request Type" of
            RequestHeader."Request Type"::"Salary Advance":
                exit(Page::"Salary Advance Card");

        end;
    end;
        
}

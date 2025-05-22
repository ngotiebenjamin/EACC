table 52203794 "Job Advert"
{
    Caption = 'Job Advert';
    LookupPageId ="Job Adverts";
    DrillDownPageId ="Job Adverts";
    
    fields
    {
        field(1; "Advert No."; Text[50])
        {
            Caption = 'Advert No.';
        }
        field(2; Description; Text[100])
        {
            Caption = 'Description';
        }
        field(3;"Approval Status";Enum "App Status")
        {
            Caption = 'Approval Status';
        }
        field(4;"Employee No.";Code[20])
        {
            Caption = 'Employee No.';
            TableRelation = Employee."No.";
        }
          field(5; "Start Date"; Date)
        {
            Caption = 'Start Date';
        }
        field(6; "End Date"; Date)
        {
            Caption = 'End Date';
        }
        field(7;Prefix;Blob)
        {
            Caption = 'Prefix';
        }
        field(8;Suffix;Blob)
        {
            Caption = 'Suffix';
        }
       
    }
    keys
    {
        key(PK; "Advert No.")
        {
            Clustered = true;
        }
    }
     procedure SetPrefix(NewPrefix: Text)
    var
        OutStream: OutStream;
    begin
        Clear(Prefix);
        Prefix.CreateOutStream(OutStream, TEXTENCODING::UTF8);
        OutStream.WriteText(NewPrefix);
        Modify();
    end;

    procedure GetPrefix(): Text
    var
        TypeHelper: Codeunit "Type Helper";
        InStream: InStream;
    begin
        CalcFields(Prefix);
        Prefix.CreateInStream(InStream, TEXTENCODING::UTF8);
        exit(TypeHelper.TryReadAsTextWithSepAndFieldErrMsg(InStream, TypeHelper.LFSeparator(), FieldName(Prefix)));
    end;
     procedure SetSuffix(NewSuffix: Text)
    var
        OutStream: OutStream;
    begin
        Clear(Suffix);
        Suffix.CreateOutStream(OutStream, TEXTENCODING::UTF8);
        OutStream.WriteText(NewSuffix);
        Modify();
    end;

    procedure GetSuffix(): Text
    var
        TypeHelper: Codeunit "Type Helper";
        InStream: InStream;
    begin
        CalcFields(Suffix);
        Suffix.CreateInStream(InStream, TEXTENCODING::UTF8);
        exit(TypeHelper.TryReadAsTextWithSepAndFieldErrMsg(InStream, TypeHelper.LFSeparator(), FieldName(Suffix)));
    end;
}

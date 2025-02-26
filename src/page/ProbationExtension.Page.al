page 52203794 "Probation Extension"
{
    PageType = StandardDialog;

    layout
    {
        area(content)
        {
            field("Extension Period";ExtensionPeriod)
            {
            }
            field("Reason For Extension";ReasonsForExtension)
            {
                MultiLine = true;
            }
        }
    }

    actions
    {
    }

    var
        ExtensionPeriod: DateFormula;
        ReasonsForExtension: Text;

    procedure IanGetExtensionPeriod(): Text
    begin
        exit(Format(ExtensionPeriod));
    end;

    procedure IanGetReasons(): Text
    begin
        exit(ReasonsForExtension);
    end;
}


table 50506 "IAM Region"
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Region Code"; Code[50])
        {
            Caption = 'Region Code';
            DataClassification = ToBeClassified;
        }
        field(2; "Region Name"; Text[50])
        {
            Caption = 'Region Name';
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(PK; "Region Code")
        {
            Clustered = true;
        }
    }
    fieldgroups
    {
        fieldgroup(DropDown; "Region Code", "Region Name") { }
    }
}
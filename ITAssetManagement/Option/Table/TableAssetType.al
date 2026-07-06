table 50500 "IAM Asset Type"
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Asset Code"; Code[50])
        {
            Caption = 'Asset Code';
            DataClassification = ToBeClassified;
        }
        field(2; "Asset Type"; Text[50])
        {
            Caption = 'Asset Type';
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(PK; "Asset Code")
        {
            Clustered = true;
        }
    }
    fieldgroups
    {
        fieldgroup(DropDown; "Asset Code", "Asset Type") { }
    }

}
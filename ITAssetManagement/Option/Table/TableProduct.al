table 50505 "IAM Product Brand"
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Brand Code"; Code[50])
        {
            Caption = 'Brand Code';
            DataClassification = ToBeClassified;
        }
        field(2; "Brand Name"; Text[50])
        {
            Caption = 'Brand Name';
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(PK; "Brand Code")
        {
            Clustered = true;
        }
    }
    fieldgroups
    {
        fieldgroup(DropDown; "Brand Code", "Brand Name") { }
    }
}
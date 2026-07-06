table 50503 "IAM User Level"
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Level Code"; Code[50])
        {
            Caption = 'Level Code';
            DataClassification = ToBeClassified;
        }
        field(2; "Level Name"; text[50])
        {
            Caption = 'Level Name';
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(PK; "Level Code")
        {
            Clustered = true;
        }
    }
    fieldgroups
    {
        fieldgroup(DropDown; "Level Code", "Level Name") { }
    }
}
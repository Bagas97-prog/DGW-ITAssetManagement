table 50507 "IAM User"
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "User Code"; Code[50])
        {
            Caption = 'User Code';
            DataClassification = ToBeClassified;
        }
        field(2; "User Name"; Text[50])
        {
            Caption = 'User Name';
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(PK; "User Code")
        {
            Clustered = true;
        }
    }
    fieldgroups
    {
        fieldgroup(DropDown; "User Code", "User Name") { }
    }
}
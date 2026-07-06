table 50502 "IAM Division"
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Division Code"; Code[50])
        {
            Caption = 'Division Code';
            DataClassification = ToBeClassified;
        }
        field(2; "Division"; Text[50])
        {
            Caption = 'Division';
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(PK; "Division Code")
        {
            Clustered = true;
        }
    }
    fieldgroups
    {
        fieldgroup(DropDown; "Division Code", "Division") { }
    }

}
table 50501 "IAM Business Unit"
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "BU Code"; Code[5])
        {
            Caption = 'BU Code';
            DataClassification = ToBeClassified;
        }
        field(2; "Business Unit"; Text[50])
        {
            Caption = 'Business Unit';
            DataClassification = ToBeClassified;
        }
        field(3; Picture; BLOB)
        {
            Caption = 'Picture';
            SubType = Bitmap;
        }
    }

    keys
    {
        key(PK; "BU Code")
        {
            Clustered = true;
        }
    }
    fieldgroups
    {
        fieldgroup(DropDown; "BU Code", "Business Unit") { }
    }
}
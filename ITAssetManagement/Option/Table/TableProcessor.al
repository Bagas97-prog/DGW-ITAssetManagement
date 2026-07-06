table 50504 "IAM Processor"
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Processor Code"; Code[5])
        {
            Caption = 'Processor Code';
            DataClassification = ToBeClassified;
        }
        field(2; "Processor"; Text[50])
        {
            Caption = 'Processor';
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(PK; "Processor Code")
        {
            Clustered = true;
        }
    }
    fieldgroups
    {
        fieldgroup(DropDown; "Processor Code", Processor) { }
    }
}
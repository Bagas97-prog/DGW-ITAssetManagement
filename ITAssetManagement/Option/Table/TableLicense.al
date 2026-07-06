table 50513 "IAM License"
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "License Code"; Code[200])
        {
            Caption = 'License Code';
            DataClassification = ToBeClassified;
        }
        field(2; "Expired Date"; Date)
        {
            Caption = 'Expired Date';
            DataClassification = ToBeClassified;
        }
        field(3; "Quantity"; Integer)
        {
            Caption = 'Quantity';
            DataClassification = ToBeClassified;
        }
        field(4; "Installed Quantity"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("IT Asset Installed App"
        where("License Code" = field("License Code")));
        }
    }

    keys
    {
        key(PK; "License Code")
        {
            Clustered = true;
        }
    }
    fieldgroups
    {
        fieldgroup(DropDown; "License Code") { }
    }
}
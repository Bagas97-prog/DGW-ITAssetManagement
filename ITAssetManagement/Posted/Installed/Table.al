table 50510 "IT Asset Installed App"
{
    DataClassification = ToBeClassified;


    fields
    {
        field(1; "Entry No"; Integer)
        {
            Caption = 'Entry No';
            DataClassification = ToBeClassified;
        }
        field(2; "IT Label"; Code[100])
        {
            Caption = 'IT Label';
            DataClassification = ToBeClassified;
        }
        field(3; "Line No"; Integer)
        {
            Caption = 'Line No';
            DataClassification = ToBeClassified;
            AutoIncrement = true;
        }
        field(4; "App Name"; Text[100])
        {
            Caption = 'App Name';
            DataClassification = ToBeClassified;
        }
        field(5; "Remark"; Text[200])
        {
            Caption = 'Remark';
            DataClassification = ToBeClassified;
        }
        field(6; "Applied"; Boolean)
        {
            Caption = 'Applied';
            DataClassification = ToBeClassified;
        }
        field(7; "License Code"; Code[50])
        {
            Caption = 'License Code';
            DataClassification = ToBeClassified;
            TableRelation = "IAM License"."License Code";
        }
        field(8; "Business Unit"; code[5])
        {
            Caption = 'Business Unit';
            FieldClass = FlowField;
            CalcFormula = Lookup("IT Asset Management"."Business Unit" where("Entry No." = field("Entry No")));
        }
    }

    keys
    {
        key(PK; "Entry No", "IT Label", "Line No")
        {
            Clustered = true;
        }
    }

}
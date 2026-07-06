table 50508 "IT Asset Management"
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            DataClassification = ToBeClassified;
            AutoIncrement = true;
        }
        field(2; "Business Unit"; Code[5])
        {
            Caption = 'Business Unit';
            DataClassification = ToBeClassified;
            TableRelation = "IAM Business Unit"."BU Code";
        }
        field(3; "Division"; Code[50])
        {
            Caption = 'Division';
            DataClassification = ToBeClassified;
            TableRelation = "IAM Division"."Division Code";
        }
        field(4; "Asset Type"; Code[50])
        {
            Caption = 'Asset Type';
            DataClassification = ToBeClassified;
            TableRelation = "IAM Asset Type"."Asset Code";
        }
        field(5; "Brand"; Code[50])
        {
            Caption = 'Brand';
            DataClassification = ToBeClassified;
            TableRelation = "IAM Product Brand"."Brand Code";
        }
        field(6; "No Asset Accounting"; Code[50])
        {
            Caption = 'No Asset Accounting';
            DataClassification = ToBeClassified;
        }
        field(7; "Requester"; Code[50])
        {
            Caption = 'Requester';
            DataClassification = ToBeClassified;
            TableRelation = "IAM User"."User Code";
        }
        field(8; "Order No"; code[50])
        {
            Caption = 'Order No';
            DataClassification = ToBeClassified;
        }
        field(9; "Amount"; Decimal)
        {
            Caption = 'Amount';
            DataClassification = ToBeClassified;
        }
        field(10; "Condition"; Option)
        {
            Caption = 'Condition';
            DataClassification = ToBeClassified;
            OptionMembers = "Good","Broke","On Service","ASA";
        }
        field(11; "Received Date"; Date)
        {
            Caption = 'Received Date';
            DataClassification = ToBeClassified;
        }
        field(12; "Descriptions"; Text[500])
        {
            Caption = 'Descriptions';
            DataClassification = ToBeClassified;
        }
        field(13; "Serial Number"; Text[100])
        {
            Caption = 'Serial Number';
            DataClassification = ToBeClassified;
        }
        field(14; "Processor"; Code[5])
        {
            Caption = 'Processor';
            DataClassification = ToBeClassified;
            TableRelation = "IAM Processor"."Processor Code";
        }
        field(15; "Label IT"; Code[100])
        {
            Caption = 'Label IT';
            DataClassification = ToBeClassified;
        }
        field(16; "Status"; Option)
        {
            Caption = 'Status';
            DataClassification = ToBeClassified;
            OptionMembers = "Draft","Posted","Dispossed";
        }
        field(17; "Region"; Code[50])
        {
            Caption = 'Region';
            DataClassification = ToBeClassified;
            TableRelation = "IAM Region"."Region Code";
        }
        field(18; "Used RunNo"; Integer)
        {
            Caption = 'RunNo';
            DataClassification = ToBeClassified;
        }
        field(19; "KeepByIT"; Boolean)
        {
            Caption = 'KeepByIT';
            DataClassification = ToBeClassified;
        }
        field(20; "Current User"; Text[100])
        {
            Caption = 'Current User';
            DataClassification = ToBeClassified;
        }
        field(21; "Current Region"; Code[50])
        {
            Caption = 'Current Region';
            DataClassification = ToBeClassified;
        }
        field(22; "Current Division"; Code[50])
        {
            Caption = 'Current Division';
            DataClassification = ToBeClassified;
        }
        field(23; "Level"; Code[50])
        {
            Caption = 'Level';
            DataClassification = ToBeClassified;
            TableRelation = "IAM User Level"."Level Code";
        }
        field(24; "Current Level"; Code[50])
        {
            Caption = 'Current Level';
            DataClassification = ToBeClassified;
            TableRelation = "IAM User Level"."Level Code";
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
    }
    fieldgroups
    {
        fieldgroup(DropDown; "Label IT", "Asset Type", Brand, "No Asset Accounting", Processor) { }
    }
}
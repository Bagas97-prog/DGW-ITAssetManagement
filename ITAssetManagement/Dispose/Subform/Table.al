table 50512 "Disposed IT Asset Lines"
{
    DataClassification = ToBeClassified;


    fields
    {
        field(1; "Entry No"; Integer)
        {
            Caption = 'Entry No';
            DataClassification = ToBeClassified;
        }
        field(2; "Line No"; Integer)
        {
            Caption = 'Line No';
            DataClassification = ToBeClassified;
            AutoIncrement = true;
        }
        field(3; "BU Code"; Code[10])
        {
            Caption = 'BU Code';
            DataClassification = ToBeClassified;
        }
        field(4; "Label IT"; Code[100])
        {
            Caption = 'Label IT';
            DataClassification = ToBeClassified;
            TableRelation = "IT Asset Management"."Label IT" where(KeepByIT = const(true), "Business Unit" = field("BU Code"), Status = const("Posted"));
            ValidateTableRelation = false;
        }
        field(5; "No Asset Accounting"; Code[50])
        {
            Caption = 'No Asset Accounting';
            DataClassification = ToBeClassified;
        }
        field(6; "Asset Type"; Code[10])
        {
            Caption = 'Asset Type';
            DataClassification = ToBeClassified;
            TableRelation = "IAM Asset Type"."Asset Code";
        }
        field(7; "Brand"; Code[10])
        {
            Caption = 'Brand';
            DataClassification = ToBeClassified;
            TableRelation = "IAM Product Brand"."Brand Code";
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
            OptionMembers = "Good","Broke","On Service";
        }
        field(11; "Received Date"; Date)
        {
            Caption = 'Received Date';
            DataClassification = ToBeClassified;
        }
        field(12; "Descriptions"; Text[200])
        {
            Caption = 'Descriptions';
            DataClassification = ToBeClassified;
        }
        field(13; "Serial Number"; Text[100])
        {
            Caption = 'Serial Number';
            DataClassification = ToBeClassified;
        }
        field(14; "Processor"; Code[50])
        {
            Caption = 'Processor';
            DataClassification = ToBeClassified;
            TableRelation = "IAM Processor"."Processor Code";
        }
        field(15; "Current User"; Text[100])
        {
            Caption = 'Current User';
            DataClassification = ToBeClassified;
        }
        field(16; "Current Region"; Code[10])
        {
            Caption = 'Current Region';
            DataClassification = ToBeClassified;
        }
        field(17; "Current Division"; Code[10])
        {
            Caption = 'Current Division';
            DataClassification = ToBeClassified;
        }
        field(18; "Current Level"; Code[20])
        {
            Caption = 'Current Level';
            DataClassification = ToBeClassified;
            TableRelation = "IAM User Level"."Level Code";
        }
    }

    keys
    {
        key(PK; "Entry No", "BU Code", "Line No")
        {
            Clustered = true;
        }
    }

}
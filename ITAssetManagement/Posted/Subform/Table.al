table 50509 "IT Asset Management Subform"
{
    DataClassification = ToBeClassified;


    fields
    {
        field(1; "IT Label"; Code[100])
        {
            Caption = 'IT Label';
            DataClassification = ToBeClassified;
        }
        field(2; "Line No"; Integer)
        {
            Caption = 'Line No';
            DataClassification = ToBeClassified;
            AutoIncrement = true;
        }
        field(3; "User Name"; Text[100])
        {
            Caption = 'User Name';
            DataClassification = ToBeClassified;
        }
        field(4; "Tanggal Penyerahan"; Date)
        {
            Caption = 'Tanggal Penyerahan';
            DataClassification = ToBeClassified;
        }
        field(5; "Tanggal Pengembalian"; Date)
        {
            Caption = 'Tanggal Pengembalian';
            DataClassification = ToBeClassified;
        }
        field(6; "Division"; Code[50])
        {
            Caption = 'Division';
            DataClassification = ToBeClassified;
            TableRelation = "IAM Division"."Division Code";
        }
        field(7; "Region"; Code[50])
        {
            Caption = 'Region';
            DataClassification = ToBeClassified;
            TableRelation = "IAM Region"."Region Code";
        }
        field(8; "Alasan Pengembalian"; Text[250])
        {
            Caption = 'Alasan Pengembalian';
            DataClassification = ToBeClassified;
        }
        field(9; "Entry No"; Integer)
        {
            Caption = 'Entry No';
            DataClassification = ToBeClassified;
        }
        field(10; "Level"; Code[50])
        {
            Caption = 'Level';
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(PK; "IT Label", "Entry No", "Line No")
        {
            Clustered = true;
        }
    }

}
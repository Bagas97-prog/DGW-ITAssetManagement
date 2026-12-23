table 50511 "Disposed IT Asset"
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
        field(2; "Business Unit"; Code[10])
        {
            Caption = 'Business Unit';
            DataClassification = ToBeClassified;
            TableRelation = "IAM Business Unit"."BU Code";
        }
        field(3; "Dispose Date"; Date)
        {
            Caption = 'Dispose Date';
            DataClassification = ToBeClassified;
        }
        field(4; "Descriptions"; Text[200])
        {
            Caption = 'Descriptions';
            DataClassification = ToBeClassified;
        }
        field(5; "Used RunNo"; Integer)
        {
            Caption = 'RunNo';
            DataClassification = ToBeClassified;
        }
        field(6; "Status"; Option)
        {
            Caption = 'Status';
            DataClassification = ToBeClassified;
            OptionMembers = Draft,Posted;
        }
        field(7; "Dispose No."; code[30])
        {
            Caption = 'Dispose No.';
            DataClassification = ToBeClassified;
        }
        field(8; "Bought by user"; Boolean)
        {
            Caption = 'Bought by user';
            DataClassification = ToBeClassified;
        }
        field(9; "Bought Price"; Decimal)
        {
            Caption = 'Bought Price';
            DataClassification = ToBeClassified;
        }
        field(10; "Payment Date"; Date)
        {
            Caption = 'Payment Date';
            DataClassification = ToBeClassified;
        }
        field(11; "Nama Karyawan"; code[50])
        {
            Caption = 'Nama Karyawan';
            DataClassification = ToBeClassified;
            TableRelation = "IAM User"."User Code";
        }
        field(12; Jabatan; code[50])
        {
            Caption = 'Jabatan';
            DataClassification = ToBeClassified;
            TableRelation = "IAM User Level"."Level Code";
        }
        field(13; Divisi; code[50])
        {
            Caption = 'Divisi';
            DataClassification = ToBeClassified;
            TableRelation = "IAM Division"."Division Code";
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
    }
    // trigger OnDelete()
    // begin
    //     if Rec.Status = Rec.Status::Posted then
    //         Error('Cannot delete posted record');
    // end;
}
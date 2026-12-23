table 50514 "IT Asset Permission Access"
{
    Caption = 'IT Asset Permission Access';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            DataClassification = ToBeClassified;
        }
        field(2; Password; Text[50])
        {
            Caption = 'Password';
        }
        field(3; "Session ID"; Integer)
        {
            Caption = 'Session ID';
        }
        field(4; "Authorize Date"; Date)
        {
            Caption = 'Authorize Date';
        }

        field(5; "Authorized By"; Code[50])
        {
            Caption = 'Authorized By';
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
    }
}
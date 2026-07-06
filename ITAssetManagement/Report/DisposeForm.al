report 50502 "IT Dispose Asset Form"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Rdlc/DisposeForm.rdl';
    Caption = 'DisposeForm';
    dataset
    {
        dataitem(Header; "Disposed IT Asset")
        {
            column(Entry_No_; "Entry No.") { }
            column(Dispose_No_; "Dispose No.") { }
            column(Business_Unit; "Business Unit") { }
            column(Dispose_Date; "Dispose Date") { }
            column(BulanTahun; BulanTahun("Dispose Date")) { }
            dataitem("Disposed IT Asset Lines"; "Disposed IT Asset Lines")
            {
                DataItemLinkReference = Header;
                // DataItemLink = "Entry No" = field("Entry No.");
                DataItemLink = "Entry No" = field("Entry No.");

                column(Entry_No;
                "Entry No")
                { }
                column(Label_IT; "Label IT") { }
                column(No_Asset_Accounting; "No Asset Accounting") { }
                column(Asset_Type; "Asset Type") { }
                column(Brand; Brand) { }
                column(Condition; Condition) { }
                column(Serial_Number; "Serial Number") { }
                column(Processor; Processor) { }
                column(Description; GetAsetDetail("Label IT")) { }
            }
        }
    }
    local procedure GetAsetDetail(Label: Code[100]) Detail: Text[200]
    var
        IAM: Record "IT Asset Management";
    begin
        IAM.Reset();
        IAM.SetRange("Label IT", Label);
        if IAM.FindFirst() then
            exit(IAM.Descriptions);
    end;

    local procedure BulanTahun(Tgl: Date) BT: Text[20]
    var
        Month: Integer;
        Year: Integer;
    begin
        if Tgl = 0D then
            exit('');

        Month := Date2DMY(Tgl, 2);
        Year := Date2DMY(Tgl, 3);

        case Month of
            1:
                BT := 'Januari ' + Format(Year);
            2:
                BT := 'Februari ' + Format(Year);
            3:
                BT := 'Maret ' + Format(Year);
            4:
                BT := 'April ' + Format(Year);
            5:
                BT := 'Mei ' + Format(Year);
            6:
                BT := 'Juni ' + Format(Year);
            7:
                BT := 'Juli ' + Format(Year);
            8:
                BT := 'Agustus ' + Format(Year);
            9:
                BT := 'September ' + Format(Year);
            10:
                BT := 'Oktober ' + Format(Year);
            11:
                BT := 'November ' + Format(Year);
            12:
                BT := 'Desember ' + Format(Year);
        end;
    end;
}
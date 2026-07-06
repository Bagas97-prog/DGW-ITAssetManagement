report 50501 "IT User Buy Aset"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Rdlc/BoughtByUser.rdl';
    Caption = 'BoughtByUser';
    dataset
    {
        dataitem(Header; "Disposed IT Asset")
        {
            column(Entry_No_; "Entry No.") { }
            column(Dispose_No_; "Dispose No.") { }
            column(Business_Unit; "Business Unit") { }
            column(Dispose_Date; "Dispose Date") { }
            column(Bought_Price; "Bought Price") { }
            column(Payment_Date; "Payment Date") { }
            column(Nama_Karyawan; "Nama Karyawan") { }
            column(Jabatan; Jabatan) { }
            column(Divisi; Divisi) { }
            dataitem("IAM Business Unit"; "IAM Business Unit")
            {
                DataItemLinkReference = Header;
                DataItemLink = "BU Code" = field("Business Unit");
                column(Current_BU; "Business Unit") { }
                column(BU_Picture; Picture) { }
                column(Description; Description) { }
                column(Label_IT; Label_IT) { }
                column(No_Asset_Accounting; No_Asset_Accounting) { }
                column(Brand; Brand) { }
                column(AssetType; AssetType) { }
                column(Condition; Condition) { }
                column(Serial_Number; Serial_Number) { }
                column(Processor; Processor) { }
                column(Current_User; Current_User) { }
                column(Current_Division; Current_Division) { }
                column(Current_Region; Current_Region) { }
                column(Current_Level; Current_Level) { }
                column(Current_AT; Current_AT) { }
                trigger OnAfterGetRecord()
                begin
                    "IAM Business Unit".CalcFields(Picture);
                    GetData(Header."Entry No.");
                end;
            }
        }
    }
    var
        Description: Text[200];
        Label_IT: Code[100];
        No_Asset_Accounting: Code[50];
        Brand: Code[50];
        Condition: Option "Good","Broke","On Service";
        Serial_Number: Text[100];
        AssetType: Code[50];
        Processor: Code[50];
        Current_User: Text[100];
        Current_Division: Text[50];
        Current_Region: Text[50];
        Current_Level: Text[50];
        Current_AT: Text[50];

    local procedure GetData(EntryNo: Integer)
    var
        DisLine: Record "Disposed IT Asset Lines";
        IAMAT: Record "IAM Asset Type";
        IAMLEV: Record "IAM User Level";
        IAMREG: Record "IAM Region";
        IAMDIV: Record "IAM Division";
        IAMUS: Record "IAM User";
    begin
        "IAM Business Unit".CalcFields(Picture);
        DisLine.Reset();
        DisLine.SetRange("Entry No", EntryNo);
        DisLine.SetFilter("Label IT", '<>%1', '');
        if DisLine.FindFirst() then begin
            Description := DisLine.Descriptions;
            Label_IT := DisLine."Label IT";
            No_Asset_Accounting := DisLine."No Asset Accounting";
            Brand := DisLine.Brand;
            AssetType := DisLine."Asset Type";
            Condition := DisLine.Condition;
            Serial_Number := DisLine."Serial Number";
            Processor := DisLine.Processor;
            if IAMAT.Get(DisLine."Asset Type") then Current_AT := IAMAT."Asset Type";
            if IAMLEV.Get(DisLine."Current Level") then Current_level := IAMLEV."Level Name";
            if IAMUS.Get(DisLine."Current User") then Current_User := IAMUS."User Name";
            if IAMREG.Get(DisLine."Current Region") then Current_Region := IAMREG."Region Name";
            if IAMDIV.Get(DisLine."Current Division") then Current_Division := IAMDIV.Division;
        end;
    end;
}
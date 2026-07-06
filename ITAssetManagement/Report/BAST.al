report 50500 "IT Received Asset Form"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Rdlc/BAST.rdl';
    Caption = 'BAST';
    dataset
    {
        dataitem("IT Asset Management Subform"; "IT Asset Management Subform")
        {
            column(LIT_Label; "IT Label") { }
            column(LEntry_No; "Entry No") { }
            column(LLine_No; "Line No") { }
            column(LUser_Name; "User Name") { }
            column(LTanggal_Pengembalian; "Tanggal Pengembalian") { }
            column(LTanggal_Penyerahan; "Tanggal Penyerahan") { }
            column(LDivision; Division) { }
            column(LRegion; Region) { }
            column(LLevel; Level) { }
            column(LITAlasan_Pengembalian; "Alasan Pengembalian") { }
            column(txt_Reg; txt_Reg) { }
            column(txt_Lev; txt_Lev) { }
            column(txt_Div; txt_Div) { }
            column(FormType; Format(FormType)) { }
            dataitem("IT Asset Management"; "IT Asset Management")
            {
                DataItemLink = "Entry No." = field("Entry No");
                DataItemLinkReference = "IT Asset Management Subform";

                column(Entry_No_; "Entry No.") { }
                column(Business_Unit; "Business Unit") { }
                column(Division; Division) { }
                column(Asset_Type; "Asset Type") { }
                column(Brand; Brand) { }
                column(No_Asset_Accounting; "No Asset Accounting") { }
                column(Requester; Requester) { }
                column(Order_No; "Order No") { }
                column(Amount; Amount) { }
                column(Condition; Condition) { }
                column(Received_Date; "Received Date") { }
                column(Descriptions; Descriptions) { }
                column(Serial_Number; "Serial Number") { }
                column(Processor; Processor) { }
                column(Label_IT; "Label IT") { }
                column(Status; Status) { }
                column(Region; Region) { }
                column(Level; Level) { }
                column(Current_Level; "Current Level") { }
                column(Used_RunNo; "Used RunNo") { }
                column(KeepByIT; KeepByIT) { }
                column(Current_User; "Current User") { }
                column(Current_Region; "Current Region") { }
                column(Current_Division; "Current Division") { }
                column(txt_BU; txt_BU) { }
                column(txt_AT; txt_AT) { }
                column(txt_Brand; txt_Brand) { }

                dataitem("IAM Business Unit"; "IAM Business Unit")
                {
                    DataItemLinkReference = "IT Asset Management";
                    DataItemLink = "BU Code" = field("Business Unit");

                    column(txt_BU2; "Business Unit") { }
                    column(BU_Picture; Picture) { }
                }

                trigger OnAfterGetRecord()
                var
                    IAMBU: Record "IAM Business Unit";
                    IAMAT: Record "IAM Asset Type";
                    IAMBrand: Record "IAM Product Brand";
                    IAMReg: Record "IAM Region";
                    IAMLev: Record "IAM User Level";
                    IAMDiv: Record "IAM Division";
                begin
                    IAMBU.Reset();
                    IAMBU.SetRange("BU Code", "IT Asset Management"."Business Unit");
                    if IAMBU.FindFirst() then
                        txt_BU := IAMBU."Business Unit";
                    IAMAT.Reset();
                    IAMAT.SetRange("Asset Code", "IT Asset Management"."Asset Type");
                    if IAMAT.FindFirst() then
                        txt_AT := IAMAT."Asset Type";
                    IAMBrand.Reset();
                    IAMBrand.SetRange("Brand Code", "IT Asset Management".Brand);
                    if IAMBrand.FindFirst() then
                        txt_Brand := IAMBrand."Brand Name";
                    IAMReg.Reset();
                    IAMReg.SetRange("Region Code", "IT Asset Management Subform".Region);
                    if IAMReg.FindFirst() then
                        txt_Reg := IAMReg."Region Name";
                    IAMLev.Reset();
                    IAMLev.SetRange("Level Code", "IT Asset Management Subform".Level);
                    if IAMReg.FindFirst() then
                        txt_Lev := IAMLev."Level Name";
                    IAMDiv.Reset();
                    IAMDiv.SetRange("Division Code", "IT Asset Management Subform".Division);
                    if IAMDiv.FindFirst() then
                        txt_Div := IAMDiv.Division;
                    "IAM Business Unit".CalcFields(Picture);
                end;
            }
            dataitem("IT Asset Installed App"; "IT Asset Installed App")
            {
                DataItemLink = "Entry No" = field("Entry No");
                DataItemLinkReference = "IT Asset Management Subform";

                column(App_Name; "License Code") { }
                column(Remark; Remark) { }
                column(Applied; Applied) { }
            }
        }
    }
    requestpage
    {
        layout
        {
            area(content)
            {
                group(Options)
                {
                    Caption = 'Options';

                    field(FormType; FormType)
                    {
                        ApplicationArea = All;
                        Caption = 'Form Type';
                        ToolTip = 'Tentukan jenis form yang di gunakan';
                    }
                }
            }
        }
    }
    trigger OnPreReport()
    begin
        if FormType = FormType::" " then Error('Jenis Form belum di isi!');
    end;

    var
        txt_BU: Text[50];
        txt_AT: Text[50];
        txt_Brand: Text[50];
        txt_Reg: Text[50];
        txt_Lev: Text[50];
        txt_Div: Text[50];
        FormType: Option " ",Penyerahan,Pengembalian;
}


report 50504 "IT Asset Report Per BU"
{
    Caption = 'IT Asset Report Per BU';
    UsageCategory = Administration;
    ApplicationArea = All;
    RDLCLayout = './Rdlc/ITAssetReportPerBU.rdl';

    dataset
    {
        dataitem("IAM Business Unit"; "IAM Business Unit")
        {
            column("BU_Code"; "BU Code") { }
            column("BU_Name"; "Business Unit") { }
            column(Picture; Picture) { }
            dataitem(IT_Asset_Management; "IT Asset Management")
            {
                column(Label_IT; "Label IT") { }
                column(Brand; "Brand") { }
                column(Received_Date; "Received Date") { }
                column("CurrentUser"; "Current User") { }

                column(Business_Unit; "Business Unit") { }
                column(Asset_Type; "Asset Type") { }
                column(Condition; "Condition") { }
                column(Processor; Processor) { }
                column(Status; Status) { }
                column(KeepByIT; KeepByIT) { }
                column(AssetAge; AssetAge) { }
                column(InputBU; InputBU) { }
                trigger OnAfterGetRecord()
                begin
                    if "Received Date" = 0D then begin
                        AssetAge := 0;
                        exit;
                    end;

                    AssetAge := Date2DMY(Today, 3) - Date2DMY("Received Date", 3);
                end;
            }
            dataitem("IAM Asset Type"; "IAM Asset Type")
            {
                column("Asset_Code"; "Asset Code") { }
                column(CountAsset; CountAsset) { }
                column(CountAssetInIT; CountAssetInIT) { }
                trigger OnPostDataItem()
                begin
                    SetFilter("Asset Code", '<>%1', 'LAPTOP');
                end;

                trigger OnAfterGetRecord()
                var
                    ITASMT: Record "IT Asset Management";
                begin
                    CountAsset := 0;
                    CountAssetInIT := 0;
                    ITASMT.Reset();
                    ITASMT.SetRange("Asset Type", "Asset Code");
                    ITASMT.SetRange("Business Unit", InputBU);
                    ITASMT.SetRange("Condition", ITASMT.Condition::Good);
                    ITASMT.SetRange(Status, ITASMT.Status::Posted);
                    ITASMT.SetRange(KeepByIT, false);
                    CountAsset := ITASMT.Count();
                    ITASMT.Reset();
                    ITASMT.SetRange("Asset Type", "Asset Code");
                    ITASMT.SetRange("Business Unit", InputBU);
                    ITASMT.SetRange("Condition", ITASMT.Condition::Good);
                    ITASMT.SetRange(Status, ITASMT.Status::Posted);
                    ITASMT.SetRange(KeepByIT, true);
                    CountAssetInIT := ITASMT.Count();
                end;
            }
            dataitem("IAM License"; "IAM License")
            {
                column("License_Code"; "License Code") { }
                column(Quantity; Quantity) { }
                column(Installed_Quantity; "Installed Quantity") { }
                column(Expired_Date; "Expired Date") { }
                column(CountLicense; CountLicense) { }

                trigger OnAfterGetRecord()
                var
                    ITInsApp: Record "IT Asset Installed App";
                begin
                    CountLicense := 0;
                    ITInsApp.Reset();
                    ITInsApp.SetRange("License Code", "License Code");
                    ITInsApp.SetRange("Business Unit", InputBU);
                    CountLicense := ITInsApp.Count();
                end;
            }
            trigger OnPreDataItem()
            begin
                SetRange("BU Code", InputBU);
            end;
        }
    }
    requestpage
    {
        layout
        {
            area(Content)
            {
                group(GroupName)
                {
                    field("Business Unit"; InputBU)
                    {
                        ApplicationArea = All;
                        TableRelation = "IAM Business Unit"."BU Code";
                    }
                }
            }
        }
    }
    var
        AssetAge: Integer;
        InputBU: Code[20];
        CountAsset: Integer;
        CountAssetInIT: Integer;
        CountLicense: Integer;

    trigger OnPreReport()
    begin
        if InputBU = '' then
            Error('Business Unit wajib diisi sebelum report dijalankan.');
    end;
}
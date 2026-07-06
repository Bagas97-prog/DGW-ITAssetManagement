report 50503 "IT Asset Report"
{
    Caption = 'IT Asset Report';
    UsageCategory = Administration;
    ApplicationArea = All;
    RDLCLayout = './Rdlc/ITAssetReport.rdl';

    dataset
    {
        dataitem(Integer; "IAM Business Unit")
        {

            DataItemTableView = Where("BU Code" = filter('DGI'));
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
                    ITASMT.SetRange("Condition", ITASMT.Condition::Good);
                    ITASMT.SetRange(Status, ITASMT.Status::Posted);
                    ITASMT.SetRange(KeepByIT, false);
                    CountAsset := ITASMT.Count();
                    ITASMT.Reset();
                    ITASMT.SetRange("Asset Type", "Asset Code");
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
                    CountLicense := ITInsApp.Count();
                end;
            }
        }
    }
    var
        AssetAge: Integer;
        CountAsset: Integer;
        CountAssetInIT: Integer;
        CountLicense: Integer;
}
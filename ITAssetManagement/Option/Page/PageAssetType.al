page 50500 "IAM Asset Type"
{
    Caption = 'IAM Asset Type';
    PageType = List;
    UsageCategory = Lists;
    ApplicationArea = All;
    SourceTable = "IAM Asset Type";
    AccessByPermission = tabledata "IAM Asset Type" = R;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Asset Code"; Rec."Asset Code")
                {
                    ApplicationArea = All;
                }
                field("Asset Type"; Rec."Asset Type")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}
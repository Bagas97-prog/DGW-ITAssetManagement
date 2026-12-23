page 50520 "IT Asset Permission Access"
{
    Caption = 'IT Asset Permission Access';
    SourceTable = "IT Asset Permission Access";
    Editable = true;
    PageType = List;
    UsageCategory = Lists;
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Editable = true;
                field(Password; Rec.Password)
                {
                    Editable = true;
                    ApplicationArea = All;
                    ExtendedDatatype = Masked;
                }
            }
        }
    }
}
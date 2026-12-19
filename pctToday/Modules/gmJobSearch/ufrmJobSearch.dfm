inherited frmJobSearch: TfrmJobSearch
  Left = 2043
  Top = 209
  Caption = 'Job Search'
  ClientHeight = 826
  ClientWidth = 1231
  Position = poMainFormCenter
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 807
    Width = 1231
  end
  object pcSearch: TcxPageControl [1]
    Left = 0
    Top = 41
    Width = 1231
    Height = 766
    Align = alClient
    TabOrder = 1
    Properties.ActivePage = tsJobSearch
    Properties.CustomButtons.Buttons = <>
    OnChange = pcSearchChange
    ClientRectBottom = 766
    ClientRectRight = 1231
    ClientRectTop = 24
    object tsJobSearch: TcxTabSheet
      Caption = 'Job Search'
      ImageIndex = 0
      object pnlSearchCriteria: TJvCaptionPanel
        Left = 0
        Top = 0
        Width = 1231
        Height = 117
        Align = alTop
        AutoDrag = False
        Buttons = []
        Caption = 'Search Criteria'
        CaptionPosition = dpTop
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clDefault
        CaptionFont.Height = -13
        CaptionFont.Name = 'Tahoma'
        CaptionFont.Style = [fsBold]
        OutlookLook = True
        Resizable = False
        TabOrder = 0
        object lblJob_Num: TLabel
          Left = 41
          Top = 32
          Width = 28
          Height = 13
          Caption = 'Job #'
        end
        object lblBuyer: TLabel
          Left = 343
          Top = 59
          Width = 28
          Height = 13
          Caption = 'Buyer'
        end
        object lblOwner: TLabel
          Left = 339
          Top = 87
          Width = 32
          Height = 13
          Caption = 'Owner'
        end
        object lblJob_Name: TLabel
          Left = 324
          Top = 32
          Width = 47
          Height = 13
          Caption = 'Job Name'
        end
        object lblContractor: TLabel
          Left = 17
          Top = 87
          Width = 52
          Height = 13
          Caption = 'Contractor'
        end
        object lblStreet_Num: TLabel
          Left = 632
          Top = 32
          Width = 41
          Height = 13
          Caption = 'Street #'
        end
        object lblStreet_Name: TLabel
          Left = 613
          Top = 59
          Width = 60
          Height = 13
          Caption = 'Street Name'
        end
        object lblJob_Location: TLabel
          Left = 613
          Top = 87
          Width = 60
          Height = 13
          Caption = 'Job Location'
        end
        object lblSalesInitial: TLabel
          Left = 15
          Top = 59
          Width = 54
          Height = 13
          Caption = 'Sales Initial'
        end
        object Label1: TLabel
          Left = 924
          Top = 32
          Width = 51
          Height = 13
          Caption = 'Search All:'
        end
        object Label6: TLabel
          Left = 949
          Top = 59
          Width = 26
          Height = 13
          Caption = 'Lot #'
        end
        object Label7: TLabel
          Left = 911
          Top = 86
          Width = 64
          Height = 13
          Caption = 'Project Name'
        end
        object cbContractor: TcxDBLookupComboBox
          Left = 75
          Top = 83
          DataBinding.DataField = 'Contractor'
          DataBinding.DataSource = dmJobSearch.dsSearch
          Properties.ClearKey = 46
          Properties.KeyFieldNames = 'name'
          Properties.ListColumns = <
            item
              FieldName = 'name'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dmJobSearch.dsContractor
          TabOrder = 1
          OnKeyDown = edStreet_NameKeyDown
          Width = 200
        end
        object edtSearchAll: TEdit
          Left = 981
          Top = 29
          Width = 200
          Height = 21
          TabOrder = 8
          OnKeyDown = edtSearchAllKeyDown
        end
        object btnClearSearchAll: TJvXPToolButton
          Left = 1185
          Top = 31
          ImageIndex = 0
          OnClick = btnClearSearchAllClick
        end
        object edOwner: TcxTextEdit
          Left = 377
          Top = 83
          TabOrder = 4
          OnKeyDown = edStreet_NameKeyDown
          Width = 200
        end
        object edJob_Name: TcxTextEdit
          Left = 377
          Top = 29
          TabOrder = 2
          OnKeyDown = edStreet_NameKeyDown
          Width = 200
        end
        object edBuyer: TcxTextEdit
          Left = 377
          Top = 56
          TabOrder = 3
          OnKeyDown = edStreet_NameKeyDown
          Width = 200
        end
        object edStreet_Num: TcxTextEdit
          Left = 679
          Top = 29
          TabOrder = 5
          OnKeyDown = edStreet_NameKeyDown
          Width = 200
        end
        object edStreet_Name: TcxTextEdit
          Left = 679
          Top = 56
          TabOrder = 6
          OnKeyDown = edStreet_NameKeyDown
          Width = 200
        end
        object cbSalesInitial: TcxComboBox
          Left = 75
          Top = 56
          Properties.DropDownWidth = 300
          TabOrder = 0
          OnKeyDown = edStreet_NameKeyDown
          Width = 100
        end
        object cbJobLocation: TcxComboBox
          Left = 679
          Top = 83
          TabOrder = 7
          OnKeyDown = edStreet_NameKeyDown
          Width = 200
        end
        object edLot_Num: TcxTextEdit
          Left = 981
          Top = 56
          TabOrder = 10
          OnKeyDown = edStreet_NameKeyDown
          Width = 120
        end
        object edProjectName: TcxTextEdit
          Left = 981
          Top = 83
          TabOrder = 11
          OnKeyDown = edStreet_NameKeyDown
          Width = 200
        end
        object edJob_Num: TcxTextEdit
          Left = 75
          Top = 29
          Properties.Alignment.Horz = taLeftJustify
          TabOrder = 12
          OnKeyDown = edStreet_NameKeyDown
          Width = 100
        end
      end
      object pnlSearchResults: TJvCaptionPanel
        Left = 0
        Top = 117
        Width = 1231
        Height = 625
        Align = alClient
        AutoDrag = False
        Buttons = []
        Caption = 'Search Results'
        CaptionPosition = dpTop
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clDefault
        CaptionFont.Height = -13
        CaptionFont.Name = 'Tahoma'
        CaptionFont.Style = [fsBold]
        OutlookLook = True
        Resizable = False
        TabOrder = 1
        object ToolBar2: TToolBar
          Left = 1
          Top = 24
          Width = 1223
          Height = 39
          ButtonHeight = 38
          ButtonWidth = 39
          Caption = 'ToolBar2'
          Images = dmJobSearch.imgList
          TabOrder = 0
          object ToolButton7: TToolButton
            Left = 0
            Top = 0
            Width = 8
            Caption = 'ToolButton7'
            ImageIndex = 24
            Style = tbsSeparator
          end
          object btnOutsideServices: TToolButton
            Left = 8
            Top = 0
            Hint = 'View all workorders'
            Caption = 'btnOutsideServices'
            Enabled = False
            ImageIndex = 17
            ParentShowHint = False
            ShowHint = True
            OnClick = btnOutsideServicesClick
          end
          object btnErrors: TToolButton
            Left = 47
            Top = 0
            Caption = 'btnErrors'
            Enabled = False
            ImageIndex = 19
          end
        end
        object grdSearchResults: TcxGrid
          Left = 1
          Top = 63
          Width = 1223
          Height = 555
          Align = alClient
          TabOrder = 1
          object tvSearchResults: TcxGridDBTableView
            DragMode = dmAutomatic
            Navigator.Buttons.First.Visible = True
            Navigator.Buttons.PriorPage.Visible = True
            Navigator.Buttons.Prior.Visible = True
            Navigator.Buttons.Next.Visible = True
            Navigator.Buttons.NextPage.Visible = True
            Navigator.Buttons.Last.Visible = True
            Navigator.Buttons.Insert.Visible = True
            Navigator.Buttons.Append.Visible = False
            Navigator.Buttons.Delete.Visible = True
            Navigator.Buttons.Edit.Visible = True
            Navigator.Buttons.Post.Visible = True
            Navigator.Buttons.Cancel.Visible = True
            Navigator.Buttons.Refresh.Visible = True
            Navigator.Buttons.SaveBookmark.Visible = True
            Navigator.Buttons.GotoBookmark.Visible = True
            Navigator.Buttons.Filter.Visible = True
            OnCanFocusRecord = tvSearchResultsCanFocusRecord
            OnCellClick = tvSearchResultsCellClick
            OnCellDblClick = tvSearchResultsCellDblClick
            OnEditing = tvSearchResultsEditing
            OnEditKeyDown = tvSearchResultsEditKeyDown
            DataController.DataSource = dmJobSearch.dsResults
            DataController.Filter.Options = [fcoSoftCompare]
            DataController.KeyFieldNames = 'ID'
            DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
            DataController.Summary.DefaultGroupSummaryItems = <
              item
                Kind = skCount
                Position = spFooter
                FieldName = 'JobNum'
                Column = tvSearchResultsJobNum
              end>
            DataController.Summary.FooterSummaryItems = <
              item
                Kind = skCount
                FieldName = 'JobNum'
                Column = tvSearchResultsJobNum
              end>
            Filtering.ColumnFilteredItemsList = True
            OptionsBehavior.FocusCellOnTab = True
            OptionsCustomize.ColumnHidingOnGrouping = False
            OptionsCustomize.ColumnsQuickCustomization = True
            OptionsData.Appending = True
            OptionsData.Deleting = False
            OptionsData.Inserting = False
            OptionsView.CellAutoHeight = True
            OptionsView.Footer = True
            OptionsView.FooterAutoHeight = True
            OptionsView.GroupFooters = gfAlwaysVisible
            OptionsView.HeaderAutoHeight = True
            OptionsView.Indicator = True
            Styles.ContentEven = dmJobSearch.styOddRow
            OnColumnHeaderClick = tvSearchResultsColumnHeaderClick
            OnCustomDrawColumnHeader = tvSearchResultsCustomDrawColumnHeader
            object tvSearchResultsctjobid: TcxGridDBColumn
              Caption = 'Job ID'
              DataBinding.FieldName = 'ID'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 60
            end
            object tvSearchResultsJobNum: TcxGridDBColumn
              Caption = 'Job #'
              DataBinding.FieldName = 'JobNum'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 50
            end
            object tvSearchResultsPart: TcxGridDBColumn
              DataBinding.FieldName = 'Part'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 40
            end
            object tvSearchResultsLot_Num: TcxGridDBColumn
              Caption = 'Lot #'
              DataBinding.FieldName = 'Lot_Num'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 50
            end
            object tvSearchResultsSales_Class: TcxGridDBColumn
              Caption = 'Sales Class'
              DataBinding.FieldName = 'Sales_Class'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 50
            end
            object tvSearchResultssales_initial: TcxGridDBColumn
              Caption = 'Sales Initial'
              DataBinding.FieldName = 'sales_initial'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 58
            end
            object tvSearchResultsContractor: TcxGridDBColumn
              DataBinding.FieldName = 'Contractor'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 100
            end
            object tvSearchResultsJob_Name: TcxGridDBColumn
              Caption = 'Job Name'
              DataBinding.FieldName = 'Job_Name'
              PropertiesClassName = 'TcxRichEditProperties'
              Properties.Alignment = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 110
            end
            object tvSearchResultsProjectName: TcxGridDBColumn
              Caption = 'Project Name'
              DataBinding.FieldName = 'ProjectName'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 110
            end
            object tvSearchResultsBuyer: TcxGridDBColumn
              DataBinding.FieldName = 'Buyer'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 117
            end
            object tvSearchResultsOwner: TcxGridDBColumn
              DataBinding.FieldName = 'Owner'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 117
            end
            object tvSearchResultsStreet_Num: TcxGridDBColumn
              Caption = 'Street #'
              DataBinding.FieldName = 'Street_Num'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 45
            end
            object tvSearchResultsStreet_Name: TcxGridDBColumn
              Caption = 'Street Name'
              DataBinding.FieldName = 'Street_Name'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 96
            end
            object tvSearchResultsJob_Location: TcxGridDBColumn
              Caption = 'City'
              DataBinding.FieldName = 'Job_Location'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 68
            end
            object tvSearchResultsLinkedCount: TcxGridDBColumn
              Caption = 'Dup. Bids'
              DataBinding.FieldName = 'LinkedCount'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = ',#'
              HeaderAlignmentHorz = taCenter
              Width = 35
            end
            object tvSearchResultsJoblinkID: TcxGridDBColumn
              Caption = 'Linked Job ID'
              DataBinding.FieldName = 'JoblinkID'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              Visible = False
            end
            object tvSearchResultsJobFolderLink: TcxGridDBColumn
              Caption = 'Job Folder Link'
              DataBinding.FieldName = 'JobFolderLink'
              PropertiesClassName = 'TcxHyperLinkEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.ReadOnly = True
              Properties.SingleClick = True
              Properties.UsePrefix = upNever
              HeaderAlignmentHorz = taCenter
              Width = 240
            end
          end
          object lvSearchResults: TcxGridLevel
            GridView = tvSearchResults
          end
        end
      end
    end
    object tsJobLink: TcxTabSheet
      Caption = 'Link Duplicate Jobs'
      ImageIndex = 1
      object pnlLinkedJobs: TJvCaptionPanel
        Left = 0
        Top = 0
        Width = 1231
        Height = 101
        Align = alTop
        AutoDrag = False
        Buttons = []
        Caption = 'Link Jobs'
        CaptionPosition = dpTop
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clDefault
        CaptionFont.Height = -13
        CaptionFont.Name = 'Tahoma'
        CaptionFont.Style = [fsBold]
        OutlookLook = True
        Resizable = False
        TabOrder = 0
        DesignSize = (
          1225
          95)
        object Label2: TLabel
          Left = 32
          Top = 37
          Width = 25
          Height = 13
          Caption = 'Job#'
        end
        object Label3: TLabel
          Left = 16
          Top = 64
          Width = 41
          Height = 13
          Caption = 'Street #'
        end
        object Label4: TLabel
          Left = 214
          Top = 64
          Width = 60
          Height = 13
          Caption = 'Street Name'
        end
        object Label5: TLabel
          Left = 432
          Top = 64
          Width = 60
          Height = 13
          Caption = 'Job Location'
        end
        object lbLinked: TLabel
          Left = 136
          Top = 40
          Width = 62
          Height = 13
          Caption = 'Has a Link ID'
          Visible = False
        end
        object edtStreetNumber: TEdit
          Left = 63
          Top = 61
          Width = 60
          Height = 21
          Enabled = False
          TabOrder = 1
          OnKeyDown = edtStreetNumberKeyDown
        end
        object edtStreetName: TEdit
          Left = 280
          Top = 61
          Width = 121
          Height = 21
          Enabled = False
          TabOrder = 2
          OnKeyDown = edtStreetNumberKeyDown
        end
        object edtJobLocation: TEdit
          Left = 498
          Top = 61
          Width = 121
          Height = 21
          Enabled = False
          TabOrder = 3
          OnKeyDown = edtStreetNumberKeyDown
        end
        object edtJobNumber: TEdit
          Left = 63
          Top = 34
          Width = 60
          Height = 21
          TabOrder = 0
          OnKeyDown = edtJobNumberKeyDown
        end
        object btnLinkResults: TButton
          Left = 1476
          Top = 59
          Width = 121
          Height = 25
          Anchors = [akTop, akRight]
          Caption = 'Find Matching Jobs'
          Enabled = False
          TabOrder = 4
          OnClick = btnLinkResultsClick
          ExplicitLeft = 892
        end
        object btnLink: TButton
          Left = 877
          Top = 59
          Width = 70
          Height = 25
          Caption = 'Update Link'
          Enabled = False
          TabOrder = 5
          OnClick = btnLinkClick
        end
      end
      object pnlLinkResults: TJvCaptionPanel
        Left = 0
        Top = 101
        Width = 1231
        Height = 641
        Align = alClient
        AutoDrag = False
        Buttons = []
        Caption = 'Search Results'
        CaptionPosition = dpTop
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clDefault
        CaptionFont.Height = -13
        CaptionFont.Name = 'Tahoma'
        CaptionFont.Style = [fsBold]
        OutlookLook = True
        Resizable = False
        TabOrder = 1
        ExplicitWidth = 1220
        ExplicitHeight = 519
        object grdLinkResults: TcxGrid
          Left = 1
          Top = 24
          Width = 1212
          Height = 548
          Align = alClient
          TabOrder = 0
          ExplicitHeight = 488
          object tvLinkResults: TcxGridDBTableView
            OnEditing = tvLinkResultsEditing
            DataController.DataSource = dsLinkResults
            DataController.Filter.Options = [fcoCaseInsensitive]
            DataController.KeyFieldNames = 'ID'
            DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
            DataController.Summary.FooterSummaryItems = <
              item
                Format = ',0'
                Kind = skCount
                Column = tvLinkResultsJobNumPart
              end>
            OptionsCustomize.ColumnsQuickCustomization = True
            OptionsData.Deleting = False
            OptionsData.DeletingConfirmation = False
            OptionsData.Inserting = False
            OptionsView.CellAutoHeight = True
            OptionsView.Footer = True
            OptionsView.HeaderAutoHeight = True
            Styles.ContentOdd = dmJobSearch.styOddRow
            Styles.OnGetContentStyle = tvLinkResultsStylesGetContentStyle
            object tvLinkResultsID: TcxGridDBColumn
              Caption = 'Job ID'
              DataBinding.FieldName = 'ID'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 46
            end
            object tvLinkResultsJobNum: TcxGridDBColumn
              Caption = 'Job#'
              DataBinding.FieldName = 'JobNum'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              Visible = False
              HeaderAlignmentHorz = taCenter
            end
            object tvLinkResultsPart: TcxGridDBColumn
              DataBinding.FieldName = 'Part'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              Visible = False
              HeaderAlignmentHorz = taCenter
            end
            object tvLinkResultsJobNumPart: TcxGridDBColumn
              Caption = 'Job#'
              DataBinding.FieldName = 'JobNumPart'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              FooterAlignmentHorz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 61
            end
            object tvLinkResultsJob_Name: TcxGridDBColumn
              Caption = 'Job Name'
              DataBinding.FieldName = 'Job_Name'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 110
            end
            object tvLinkResultsContractor: TcxGridDBColumn
              DataBinding.FieldName = 'Contractor'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 130
            end
            object tvLinkResultsBuyer: TcxGridDBColumn
              DataBinding.FieldName = 'Buyer'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 100
            end
            object tvLinkResultsOwner: TcxGridDBColumn
              DataBinding.FieldName = 'Owner'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 100
            end
            object tvLinkResultsStreet_Num: TcxGridDBColumn
              Caption = 'Street#'
              DataBinding.FieldName = 'Street_Num'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 63
            end
            object tvLinkResultsStreet_Name: TcxGridDBColumn
              Caption = 'Street Name'
              DataBinding.FieldName = 'Street_Name'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 125
            end
            object tvLinkResultsJob_Location: TcxGridDBColumn
              Caption = 'Job Location'
              DataBinding.FieldName = 'Job_Location'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 100
            end
            object tvLinkResultsSales_Initial: TcxGridDBColumn
              Caption = 'Sales Initial'
              DataBinding.FieldName = 'Sales_Initial'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 44
            end
            object tvLinkResultsLinkID: TcxGridDBColumn
              Caption = 'Link ID'
              DataBinding.FieldName = 'LinkID'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 47
            end
            object tvLinkResultsLinked: TcxGridDBColumn
              DataBinding.FieldName = 'Linked'
              PropertiesClassName = 'TcxCheckBoxProperties'
              Properties.Alignment = taCenter
              Properties.ValueChecked = '1'
              Properties.ValueUnchecked = '0'
              HeaderAlignmentHorz = taCenter
              Width = 50
            end
          end
          object lvLinkResults: TcxGridLevel
            GridView = tvLinkResults
          end
        end
      end
    end
  end
  object pnlTop: TPanel [2]
    Left = 0
    Top = 0
    Width = 1231
    Height = 41
    Align = alTop
    Color = 13160660
    ParentBackground = False
    TabOrder = 2
    object Image2: TImage
      Left = 353
      Top = 1
      Width = 877
      Height = 39
      Align = alClient
      Center = True
      Picture.Data = {
        0B544A76474946496D616765AA0C0000474946383961BC003800F700007E7DA6
        4848FE1717FFB491036F7295FE1919B00201E8B9000023B030AC30E9CF6CA9A6
        D4D4C3BB7978E9C9AE465D0000012ACC6666FE504ED3FA39380208680234FC8F
        C78A9FABE2E501015959FFFDDC5AFE59596BBC687171FF0000E9FA6565CF0000
        B8B6B9383790FE282775600D1242FF907402FD0202889BE6D3A904AAA8C0CBC9
        BB476BFD7184D4DBD2B379C3768A00003B3BFFCDB96F0303FEDAB3AC9BA7DB1E
        A51EFDD948FECB015778FED3999300024FE5898401019C95A4E60000B92525FF
        FFD736717EB5C6C2CB7E211F3232FF0000D93D63FCCC4543E499943133A90101
        C72C2CFE049704E7D696B5CCADD3C5936383FFE7D386F6CA1B768BE4C8B4ADCD
        A400132D94DBB9B2716FA7E97974345CFCAE746F3249AA8181FF1C6A1B4B49B1
        5A77EC0086005553958D8BD8C6C2C4CBC3AA9B99C63955C7FFD0160000AAFE4C
        4CF2C200B3B8D3CA615D0E3CEF8495DDFD4242BEAE72716FD78785E4B8B5CDFE
        E170002EE7FE0B0B6A84EE9191FC2E2DCE45B445D66F6BFFD52BC1908AF7CE28
        7F7DD4323773BBBCCF5452E80D0DFEC86F6BB8B4C4BE2322789972E6A19DBCA8
        5DED6562B6AC8C2B55FF5ABB59004E006664EC934C4AFB71714846EA7F7DE362
        B95FCBC9CDC7C6CB8D8BB9CB7D78E2ADA846AD43000087B8B8C29593E2001F99
        F20000002F000000F5EBC4280075001C711B9B9CAAD9C26B7F7DC3FFCE0ADDB1
        00474878001A81A73735BA615DC2C4D56373B6F3CD36F187841C25741C1CD6C2
        9B00BEC1D06361BB4D70FF9B99B31C1C82E8716D7E98FDAEADD1E6817CA3A1E2
        D47D78D5CBBF1414B8D7CDAD1C3FC81C1CCC9C916B716FBB1F4BFD6376C60067
        009D6F6BD7D1BF8F8DE16361A49593DE1C7F1B7472E6EDC00DEA4543DF5350F4
        53514760C5606588CAA6A0E31C1BDFA7A1E2D5A5F22A28DC3735C1BECFFB3030
        748EF8A9B0DE8D96C0A09DD7928FDE403FF3C4A528E8928E8DBA853635F49BA1
        BD3E3DF06361D5E3BA1B6378D1716FC5FAC800394577EECD502A2AE0E0D29DA5
        8B289987431C1CA41E1EFE5590502A4CD61C1C922A50E88D8EA2D4D0C82C0000
        0000BC0038000008FF00FF091C48B0A0C18308132A5CC8B0A1C38710234A9C48
        B1A2C58B18336ADCC8B1A3C78F20438A1C49B2A4C9932853AA5CC9B2A54B872B
        2C707A49B3E6C927161ED94867B3A7CF8D162CBCB0C02141939F22C5E9B1F8C9
        1CD2861C863E7AC4A7493492D00244F0A2478F970801F2159A51285F8C0C1DBC
        780106AC21A64A0D8008C8C7248656B643088AFB1A00C88C1902CE72F5D22100
        130102800440DB21438C7C4F1F3E4960438C2993BE1A74E810A1C8A825B8CE0C
        ACB478738600BE123A5347680EC121732829CE902102B04BFF80652832638912
        64044D0B083430502426459814AA15F921A726A5BE9CC4443BC68C61870CD659
        7C1A48A13ADACD51FF028F70813920450204A8F4EF13100F6A00188CB0DB43AA
        820BF28D3282AFB9C3E7D1A114490C0218210242E4301100811EB453903302B8
        C6102180E513C93FD218D1431607A957C812F21554C7303FF0E35F43004A7752
        2402C0274842E6E493CF0C46EC415003F948D890041E7820C13FF074420B4245
        BCD743880521D3C32E2732A493182A9AC4A2073DBC8850256379600473024592
        0F251095412218FF6441013644E643259204A9D009934D2A6449655196240D10
        A3A8716079858CA2A58D180A50487610E1D2C31865EEE00F423118C926414BC6
        29279D2835C0C40C3FEC89509F4618F163252DE22251269D204AC00EA730EA28
        42F8982829427342FF59296F992A548896469C51478B3F101A66A90C35BAE6AB
        12C55A27490D14F1A1A607D1B8848D84ECA78448C21E295112E86CF0C107934C
        A2C8260E392185061AD861AE13DC2C740B1C2C3872440EE188C390B10C25A105
        3813ACB1C12C8A50D40081464C8BD0101E2C314C1D43CCE0C10FCF50BBEA433C
        8C50001E27E05140BE1B68BB8D4252F891862A38A89246103790AB413D070D92
        C716280CC46E14515C801BAC942644C304BC3020100F6BE8FB011612FD5BA0C0
        079161C40FA249A3707C0E0FDB1016D68CD087CE02F5A10D1E23C411C7083C1C
        E4C20D80A022CC4032B8A38A1F37DC108414055D70C41106B5914B1439B09047
        0D07D18B501271D0FF60D0071BAC3181DF10FDAB26D10649B08468FF10D2A21A
        BA346D2D43584C3001427D8452C00823E0D135412E04210B4232B091861F4104
        81B2403EE4920C2607A1C0C211C95400C1ED77C03190DE0629B206D00631B0C1
        D6DD4464B807C3A870D002C6282F50116A422EF9A30761B106380AE98081C578
        E041F53F5F03A21014079C1D8406CDFC234E0EC9B48010265BD47E0DCDB21AB4
        C906BF24A445012780A049E10053430F9C37903948202F02194491F214B99054
        8B7A0511C6070AA0838518020315C3831604D20C0DA4010A0B91C10146A60127
        6022075BB8C33A121206DB5D817EC7FA873026B186EF198406180081015C5138
        652D410459E8841AFF9660047ACC01810359400C98C0C0E92D846FC563081242
        7182CD09A463A46888037080360DA0E008B6F3040BEF808056C0B0771F60C442
        0C0003183CA0879862564294482B086EE4810A91E008DCD0101A507173346886
        1F7020838610C374A90B4309C8284684840102ADB0924178279019C6A17F0630
        0008A8788213E4908D0F0865151E62A93836848EBDE190031F8610456CA000FF
        6B48352C368224484115AB286443E621B23424E30E104000010D72044812E08C
        0471650182F19152EAA921BE484E218C40A6553A0D21B358031E62C9101E58AC
        003C98071B6C2107874801076C58451710000A5008012197780328685106640E
        249BDB6C266F9EC9FF104C00412E0BAB2748F098900F5C929B0B61400126F68B
        29AC6200E56C4833E2F1506CB4E2A257809D41A800812B84202194FCC7242E69
        087D9AB2217211C067EE3350561E640D247DC8C44E900436A400A20FC181154C
        D00841508002A0408341C47107257C14A4351BC8062670023E7A245927650825
        0A9125635873720889C304F080848780C3930C58450A6CE180874CC116245841
        195841815620A01F78FB072CE05001340814A9F51B8835B68A0893D6AA216418
        C55FF6A3A38E1014211300470130604385E001037D4D410AC43AB686C4630024
        18C8290080803B24C36E7928C13B1A12D2382896B14F8D4121FEDA905A786014
        B0F5C0023EB244F8FFD851205BE35F1F9ED6BF929E23050738002A1AE2820398
        E01809F18123A8E090A258A620D658E80976DB900D3AA41204FAE1435241C4D7
        8E221FE479081DD8A39000788669096104F7F0403885F0000306D0D92252C006
        1C4C83180C91C24E5780101FE4200C0F294A132E43905F740F0FA168AFFE7821
        DEBE040C2260F8011105CB84D440931D944022424EB3DADBFEC38F9D3C411415
        520003FC412066B0C5017080832C2E640A03680442D697833C3CE40555B90A41
        1880E04E16A0B1D0A50644E81096073FA40C4A50C30F8C308AB290778ED1220E
        431C83295526A41A20C040284271B984F00204AF208803ACB00A36B061740951
        80151691102AE482FF055B08C3201A8263AB18241859A6E2048057101A80C31B
        1189049E7ED083889441049DE8C19267908F22D0E1130FA2837E24E02B857CA3
        08055243C314C200446852CBDDE03341B480813013441803180099D90008171C
        4401AB607342E010BF64942019775B081F2AB30CFE1604099FAEA216DA8B0E6B
        8402D010C1041397D0834E781821414CF4929B4C172630412CFBD903E31A528E
        69AAA11314B82B42B28108187C3A148CE89740923001109CD82066B087090660
        8B322B6075FF70822C72A9AE45DEE10E1548C6117281027919E40936800E2412
        7110576432CB555C288241E0D4872C80120B03F70E2860E587A880AD1448B492
        97B0841FFC400D60FFC80444B0A4218DD342E59C96441BCD9DE750E41009A344
        C80AEE410213CCDB0A0730F30156E1003334E41AEC04050220500147B0201739
        F001412CC06B48589DE106E1C2CC33C97522BCDB21745018B329B083B26FBC13
        C089480808C00AB3FF9400C784082568F4834E98BDEC14E841A50F52056610E1
        0133770517807C10331C830488F7B93DE4E0EB84D4800A64EC0201FC41005AB8
        F50E25D8C2DB58D0060E24BC14901085E8450F097D18A4EF7F0FA524B840ACD6
        33E416287044058AF1CE829C8200A0607A326CFD068DBAFEF71DB9840F585082
        7D8C6321422806C081597BE03B1F23B0E8452E2AA08C87A02198AD40D3F3B74F
        91E847A17D10F1458F19291077EE9BFF212888C211DE109141947107473DBFFC
        1782C2120815227000C599E6CF7F856CA10277500CC9560CAD200FFD778007D1
        02C18400CDB71098D00F08F06C08287FB1D04E08507D0B01076F700DC334811E
        F80FEB20024A07012DA03B05410554F0062DD0481FD88203E10942100B4BF76F
        FFA6822D60612E98833AB8833CD8833EF8834018843D1810003B}
      ExplicitLeft = 544
      ExplicitTop = 2
      ExplicitWidth = 188
    end
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 352
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmJobSearch.imgList
      TabOrder = 0
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        Style = tbsSeparator
      end
      object btnSearch: TToolButton
        Left = 8
        Top = 0
        Hint = 'Search for Job...'
        Caption = 'btnSearch'
        ImageIndex = 15
        ParentShowHint = False
        ShowHint = True
        OnClick = btnSearchClick
      end
      object btnClear: TToolButton
        Left = 47
        Top = 0
        Hint = 'Clear...'
        Caption = 'btnClear'
        ImageIndex = 12
        OnClick = btnClearClick
      end
      object ToolButton4: TToolButton
        Left = 86
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
        ImageIndex = 1
        Style = tbsSeparator
      end
      object btnPrint: TPCTPrint
        Left = 94
        Top = 0
        Hint = 'Print'
        Caption = 'Print'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object btnPrintPreview: TPCTPrintPreview
        Left = 133
        Top = 0
        Hint = 'Print Preview'
        Caption = 'Print Preview'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object btnPageSetup: TPCTPageSetup
        Left = 172
        Top = 0
        Hint = 'Page Setup'
        Caption = 'Print Page Setup'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object ToolButton3: TToolButton
        Left = 211
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object btnCollapase: TPCTCollapseAll
        Left = 219
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'Collapse All'
        ImageIndex = 7
        ParentShowHint = False
        ShowHint = True
        GridLink = grdSearchResults
      end
      object btnExpand: TPCTExpandAll
        Left = 258
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'Expand All'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        GridLink = grdSearchResults
      end
      object ToolButton5: TToolButton
        Left = 297
        Top = 0
        Width = 8
        Caption = 'ToolButton5'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object btnJobPictures: TToolButton
        Left = 305
        Top = 0
        Hint = 'View Job Pictures...'
        Enabled = False
        ImageIndex = 22
        ParentShowHint = False
        ShowHint = True
        OnClick = btnJobPicturesClick
      end
      object ToolButton6: TToolButton
        Left = 344
        Top = 0
        Width = 8
        Caption = 'ToolButton6'
        ImageIndex = 23
        Style = tbsSeparator
      end
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 682
    Top = 104
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 746
    Top = 112
  end
  inherited tmrCheckUpdate: TTimer
    Left = 368
    Top = 8
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 212
    Top = 472
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 486
    Top = 32
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = grdSearchResults
      PrinterPage.CenterOnPageH = True
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.GrayShading = True
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 500
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageFooter.CenterTitle.Strings = (
        '[Date & Time Printed]')
      PrinterPage.PageHeader.CenterTitle.Strings = (
        'Job Search Results')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 45582.436413159720000000
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = grdSearchResults
    PopupMenus = <>
    Left = 368
    Top = 48
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 360
    Top = 435
  end
  object datLinkID: TADODataSet
    Connection = dmJobSearch.dbMPCS
    CommandText = 'SELECT LinkID, LinkDate '#13#10'FROM LinkedJobsID'
    Parameters = <>
    Left = 232
    Top = 344
  end
  object qryLinkResults: TADODataSet
    Connection = dmJobSearch.dbMPCS
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    CommandText = 
      'DECLARE @STREETNUM VARCHAR(20) = :StreetNumber'#13#10'DECLARE @STREETN' +
      'AME VARCHAR(50) = :StreetName'#13#10'DECLARE @JOBLOCATION VARCHAR(50) ' +
      '= :JobLocation'#13#10'DECLARE @EXCLUDE INT = :JobNum'#13#10'DECLARE @LINKID ' +
      'INT = :LinkID'#13#10#13#10'DECLARE @SQL'#9#9'VARCHAR(MAX)'#13#10'DECLARE @WHERE'#9#9'VAR' +
      'CHAR(MAX)'#13#10'DECLARE'#9'@ORDERBY'#9'VARCHAR(MAX) = '#39'ORDER BY LJ.LinkID D' +
      'ESC, CTL.Street_Num, CTL.Street_Name, JD.Job_Location'#39' '#13#10'DECLARE' +
      ' @tblWHERE'#9'TABLE (WhereText VARCHAR(MAX))'#13#10#13#10'SET @SQL ='#13#10#9#39'SELEC' +
      'T '#13#10#9#9'JD.ID'#13#10#9#9',JD.JobNum'#13#10#9#9',JD.Part'#13#10#9#9',CASE WHEN LEN(JD.Part)' +
      ' = 0 THEN CAST(JD.JobNum AS VARCHAR(10)) ELSE CAST(JD.JobNum AS ' +
      'VARCHAR(10))+'#39#39'-'#39#39'+JD.Part END AS JobNumPart'#13#10#9#9',JD.Job_Name'#13#10#9#9 +
      ',JD.Contractor'#13#10#9#9',JD.Buyer'#13#10#9#9',JD.Owner'#13#10#9#9',JD.Sales_Initial'#13#10#9 +
      #9',CTL.Street_Num'#13#10#9#9',CTL.Street_Name'#13#10#9#9',JD.Job_Location'#13#10#9#9',LJ.' +
      'LinkID'#13#10#9#9',CASE WHEN LJ.LinkID IS NULL THEN 0 ELSE 1 END AS Link' +
      'ed'#13#10#9#9',PP.ProjectName'#13#10#9'FROM PCJobData JD'#13#10#9#9'INNER JOIN customte' +
      'amlog CTL ON CTL.jobnum = JD.ID '#13#10#9#9'LEFT OUTER JOIN ProductProje' +
      'cts PP ON PP.ID = JD.ProjectID'#13#10#9#9'LEFT OUTER JOIN LinkedJobs LJ ' +
      'ON LJ.JobID = JD.ID '#39#13#10#13#10'INSERT INTO @tblWHERE VALUES ('#39'JD.Part ' +
      'IN ('#39#39#39#39','#39#39'A'#39#39') '#39')'#13#10'INSERT INTO @tblWHERE VALUES ('#39'JD.JobNum <> ' +
      #39'+CAST(@EXCLUDE AS VARCHAR(10))+ '#39#39')'#13#10#13#10'IF @LINKID > 0'#13#10'BEGIN'#13#10#9 +
      'INSERT INTO @tblWHERE VALUES ('#39'(LJ.LinkID IS NULL OR LJ.LinkID =' +
      ' '#39'+CAST(@LINKID AS VARCHAR(10))+'#39' ) '#39')'#13#10'END'#13#10'ELSE'#13#10'BEGIN'#13#10#9'INSER' +
      'T INTO @tblWHERE VALUES ('#39'(LJ.LinkID IS NULL ) '#39')'#13#10'END'#13#10#13#10'IF LEN' +
      '(@STREETNUM) > 0'#13#10'BEGIN'#13#10#9'INSERT INTO @tblWHERE VALUES ('#39'CTL.Str' +
      'eet_Num LIKE '#39#39#39'+ @STREETNUM+ '#39#39#39' '#39')'#13#10'END'#13#10#13#10'IF LEN(@STREETNAME)' +
      ' > 0'#13#10'BEGIN'#13#10#9'INSERT INTO @tblWHERE VALUES ('#39'CTL.Street_Name LIK' +
      'E '#39#39#39'+ @STREETNAME+ '#39#39#39' '#39')'#13#10'END'#13#10#13#10'IF LEN(@JOBLOCATION) > 0'#13#10'BEG' +
      'IN'#13#10#9'INSERT INTO @tblWHERE VALUES ('#39'JD.Job_Location LIKE '#39#39#39'+ @J' +
      'OBLOCATION+ '#39#39#39' '#39')'#13#10'END'#13#10#9#13#10'SELECT @WHERE = '#39#39#13#10'SELECT @WHERE = ' +
      'CASE @WHERE'#13#10#9'WHEN '#39#39' THEN ISNULL(WhereText, '#39#39')'#13#10#9'ELSE @WHERE +' +
      ' '#39' AND '#39' + ISNULL(WhereText, '#39#39')'#13#10#9'END'#13#10'FROM @tblWHERE'#13#10#9#13#10'IF LE' +
      'N(@WHERE) > 0'#13#10'BEGIN'#13#10#9'SET @WHERE = '#39' WHERE '#39' + @WHERE'#13#10'END'#13#10#9#13#10 +
      'SET @SQL = @SQL+CHAR(10)+@WHERE+CHAR(10)+@ORDERBY'#13#10#9#13#10'EXEC (@SQL' +
      ')'#13#10
    Parameters = <
      item
        Name = 'StreetNumber'
        DataType = ftString
        Size = 50
        Value = '145'
      end
      item
        Name = 'StreetName'
        DataType = ftString
        Size = 50
        Value = 'Middlefield Court'
      end
      item
        Name = 'JobLocation'
        DataType = ftString
        Size = 50
        Value = 'Brentwood'
      end
      item
        Name = 'JobNum'
        DataType = ftInteger
        Size = -1
        Value = 99998
      end
      item
        Name = 'LinkID'
        DataType = ftInteger
        Size = -1
        Value = 1
      end>
    Left = 116
    Top = 255
    object qryLinkResultsID: TBCDField
      FieldName = 'ID'
      ReadOnly = True
      Precision = 19
      Size = 0
    end
    object qryLinkResultsJobNum: TFloatField
      FieldName = 'JobNum'
      ProviderFlags = []
    end
    object qryLinkResultsPart: TWideStringField
      FieldName = 'Part'
      ProviderFlags = []
      Size = 10
    end
    object qryLinkResultsJobNumPart: TWideStringField
      FieldName = 'JobNumPart'
      ProviderFlags = []
      ReadOnly = True
      Size = 21
    end
    object qryLinkResultsStreet_Num: TWideStringField
      FieldName = 'Street_Num'
      ProviderFlags = []
      Size = 50
    end
    object qryLinkResultsStreet_Name: TWideStringField
      FieldName = 'Street_Name'
      ProviderFlags = []
      Size = 80
    end
    object qryLinkResultsJob_Location: TWideStringField
      FieldName = 'Job_Location'
      ProviderFlags = []
      Size = 125
    end
    object qryLinkResultsLinkID: TIntegerField
      FieldName = 'LinkID'
      ProviderFlags = []
    end
    object qryLinkResultsLinked: TIntegerField
      FieldName = 'Linked'
      ProviderFlags = []
    end
    object qryLinkResultsContractor: TWideStringField
      FieldName = 'Contractor'
      Size = 125
    end
    object qryLinkResultsSales_Initial: TWideStringField
      FieldName = 'Sales_Initial'
      Size = 10
    end
    object qryLinkResultsBuyer: TWideStringField
      FieldName = 'Buyer'
      Size = 125
    end
    object qryLinkResultsOwner: TWideStringField
      FieldName = 'Owner'
      Size = 125
    end
    object qryLinkResultsJob_Name: TWideStringField
      FieldName = 'Job_Name'
      Size = 125
    end
  end
  object dspLinkResults: TDataSetProvider
    DataSet = qryLinkResults
    UpdateMode = upWhereKeyOnly
    Left = 116
    Top = 303
  end
  object cdsLinkResults: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspLinkResults'
    Left = 116
    Top = 355
  end
  object dsLinkResults: TDataSource
    DataSet = cdsLinkResults
    Left = 116
    Top = 411
  end
  object qryJobInfo: TADODataSet
    Connection = dmJobSearch.dbMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9'JD.ID'#13#10#9',JD.JobNum'#13#10#9',JD.Part'#13#10#9',CASE WHEN LEN(JD.Part' +
      ') = 0 THEN CAST(JD.JobNum AS VARCHAR(10)) ELSE CAST(JD.JobNum AS' +
      ' VARCHAR(10))+'#39'-'#39'+JD.Part END AS JobNumPart'#13#10#9',CTL.Street_Num'#13#10#9 +
      ',CTL.Street_Name'#13#10#9',JD.Job_Location'#13#10#9',LJ.LinkID'#13#10'FROM PCJobData' +
      ' JD'#13#10#9'INNER JOIN customteamlog CTL ON CTL.jobnum = JD.ID'#13#10#9'LEFT ' +
      'OUTER JOIN LinkedJobs LJ ON LJ.JobID = JD.ID'#13#10'WHERE JD.JobNum = ' +
      ':JobNum AND JD.PART IN ('#39#39','#39'A'#39')'
    Parameters = <
      item
        Name = 'JobNum'
        Attributes = [paSigned]
        DataType = ftFloat
        NumericScale = 255
        Precision = 15
        Size = 8
        Value = Null
      end>
    Left = 312
    Top = 272
  end
  object datLinkedJobs: TADODataSet
    Connection = dmJobSearch.dbMPCS
    CursorType = ctStatic
    CommandText = 'SELECT LinkID, JobID'#13#10'FROM LinkedJobs '#13#10
    Parameters = <>
    Left = 432
    Top = 344
  end
  object dxComponentPrinter2: TdxComponentPrinter
    CurrentLink = dxComponentPrinter2Link1
    Version = 0
    Left = 486
    Top = 64
    PixelsPerInch = 96
    object dxComponentPrinter2Link1: TdxGridReportLink
      Active = True
      Component = grdLinkResults
      PageNumberFormat = pnfNumeral
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.GrayShading = True
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 500
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 45582.436413194450000000
      ShrinkToPageWidth = True
      TimeFormat = 0
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object delSingleLinks: TADOCommand
    CommandText = 
      'DELETE FROM LinkedJobs'#13#10'WHERE LinkID IN'#13#10#9'(SELECT LinkID'#13#10#9' FROM' +
      ' LinkedJobs'#13#10#9' GROUP BY LinkID'#13#10#9' HAVING COUNT(JobID) = 1)'
    Connection = dmJobSearch.dbMPCS
    Parameters = <>
    Left = 620
    Top = 424
  end
end

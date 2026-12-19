inherited frmDoorOrderingFinish: TfrmDoorOrderingFinish
  Left = 2223
  Top = 167
  Caption = '`'
  ClientHeight = 766
  ClientWidth = 1411
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 747
    Width = 1411
  end
  object ToolBar1: TToolBar [1]
    Left = 0
    Top = 0
    Width = 1411
    Height = 39
    ButtonHeight = 39
    ButtonWidth = 39
    Caption = 'ToolBar1'
    Color = clBtnFace
    GradientEndColor = 11982554
    Images = dmDoorOrderingFinish.imgList
    ParentColor = False
    TabOrder = 1
    ExplicitWidth = 658
    object ToolButton1: TToolButton
      Left = 0
      Top = 0
      Width = 8
      Caption = 'ToolButton1'
      Style = tbsSeparator
    end
    object btnPost: TToolButton
      Left = 8
      Top = 0
      Action = acSave
    end
    object btnCancel: TToolButton
      Left = 47
      Top = 0
      Action = acCancel
    end
    object ToolButton2: TToolButton
      Left = 86
      Top = 0
      Width = 8
      Caption = 'ToolButton2'
      ImageIndex = 1
      Style = tbsSeparator
    end
    object btnRemake: TToolButton
      Left = 94
      Top = 0
      Action = acRemake
    end
    object ToolButton4: TToolButton
      Left = 133
      Top = 0
      Width = 8
      Caption = 'ToolButton4'
      ImageIndex = 2
      Style = tbsSeparator
    end
    object btnDoorCoverPage: TToolButton
      Left = 141
      Top = 0
      Caption = 'btnDoorCoverPage'
      ImageIndex = 20
      OnClick = btnDoorCoverPageClick
    end
    object btnDovetailCoverPage: TToolButton
      Left = 180
      Top = 0
      Caption = 'btnDovetailCoverPage'
      ImageIndex = 19
      OnClick = btnDovetailCoverPageClick
    end
    object ToolButton6: TToolButton
      Left = 219
      Top = 0
      Width = 8
      Caption = 'ToolButton6'
      ImageIndex = 4
      Style = tbsSeparator
    end
    object btnCalDoorFrm: TToolButton
      Left = 227
      Top = 0
      Hint = 'Cal Door Form'
      Caption = 'Cal Door Form'
      ImageIndex = 24
      ParentShowHint = False
      ShowHint = True
      OnClick = btnCalDoorFrmClick
    end
    object ToolButton5: TToolButton
      Left = 266
      Top = 0
      Width = 8
      Caption = 'ToolButton5'
      ImageIndex = 5
      Style = tbsSeparator
    end
  end
  object JvCaptionPanel1: TJvCaptionPanel [2]
    Left = 0
    Top = 39
    Width = 1411
    Height = 114
    Align = alTop
    Buttons = []
    Caption = 'Job Information'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    TabOrder = 2
    ExplicitWidth = 658
    object Label1: TLabel
      Left = 440
      Top = 24
      Width = 80
      Height = 13
      Caption = 'Door Order Date'
    end
    object Label2: TLabel
      Left = 423
      Top = 51
      Width = 97
      Height = 13
      Caption = 'Door Expected Date'
    end
    object Label3: TLabel
      Left = 460
      Top = 77
      Width = 60
      Height = 13
      Caption = 'Door Vendor'
    end
    object Label4: TLabel
      Left = 818
      Top = 24
      Width = 96
      Height = 13
      Caption = 'Dovetail Order Date'
    end
    object Label5: TLabel
      Left = 801
      Top = 51
      Width = 113
      Height = 13
      Caption = 'Dovetail Expected Date'
    end
    object Label6: TLabel
      Left = 838
      Top = 76
      Width = 76
      Height = 13
      Caption = 'Dovetail Vendor'
    end
    object dbDoorOrderDate: TcxDBDateEdit
      Left = 526
      Top = 21
      DataBinding.DataField = 'Doors_Needed'
      DataBinding.DataSource = dmDoorOrderingFinish.dsDoorOrdering
      Properties.DateButtons = [btnClear, btnToday]
      Properties.OnEditValueChanged = dbDoorOrderDatePropertiesEditValueChanged
      TabOrder = 0
      Width = 100
    end
    object dbDoorDueDate: TcxDBDateEdit
      Left = 526
      Top = 48
      DataBinding.DataField = 'Doors_Due'
      DataBinding.DataSource = dmDoorOrderingFinish.dsDoorOrdering
      Properties.DateButtons = [btnClear, btnToday]
      Properties.OnEditValueChanged = dbDoorDueDatePropertiesEditValueChanged
      TabOrder = 1
      Width = 100
    end
    object edDoorVendor: TcxDBTextEdit
      Left = 526
      Top = 72
      DataBinding.DataField = 'Door_Vendor'
      DataBinding.DataSource = dmDoorOrderingFinish.dsDoorOrdering
      Properties.OnEditValueChanged = edDoorVendorPropertiesEditValueChanged
      TabOrder = 2
      Width = 100
    end
    object lblJobnum: TcxLabel
      Left = 59
      Top = 22
      Caption = 'Job #'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 3
      Transparent = True
    end
    object edJobnum: TcxDBTextEdit
      Left = 97
      Top = 21
      DataBinding.DataField = 'JobNum'
      DataBinding.DataSource = dmDoorOrderingFinish.dsDoorOrdering
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Style.BorderColor = clWindowFrame
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clWindow
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clWindowText
      Style.TransparentBorder = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      Width = 65
    end
    object lblPart: TcxLabel
      Left = 192
      Top = 22
      Caption = 'Part'
      TabOrder = 5
    end
    object lblContractor: TcxLabel
      Left = 35
      Top = 49
      Caption = 'Contractor'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 6
      Transparent = True
    end
    object edContractor: TcxDBTextEdit
      Left = 97
      Top = 48
      TabStop = False
      DataBinding.DataField = 'Contractor'
      DataBinding.DataSource = dmDoorOrderingFinish.dsDoorOrdering
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 7
      Width = 160
    end
    object lblJobName: TcxLabel
      Left = 40
      Top = 74
      Caption = 'Job Name'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 8
      Transparent = True
    end
    object edJobName: TcxDBTextEdit
      Left = 97
      Top = 73
      TabStop = False
      DataBinding.DataField = 'Job_Name'
      DataBinding.DataSource = dmDoorOrderingFinish.dsDoorOrdering
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 9
      Width = 160
    end
    object edPart: TcxDBTextEdit
      Left = 222
      Top = 21
      DataBinding.DataField = 'Part'
      DataBinding.DataSource = dmDoorOrderingFinish.dsDoorOrdering
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Style.BorderColor = clWindowFrame
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clWindow
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clWindowText
      Style.TransparentBorder = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 10
      Width = 35
    end
    object dvDovetailOrder: TcxDBDateEdit
      Left = 920
      Top = 21
      DataBinding.DataField = 'Drawers_Needed'
      DataBinding.DataSource = dmDoorOrderingFinish.dsDoorOrdering
      Properties.DateButtons = [btnClear, btnToday]
      Properties.OnEditValueChanged = dvDovetailOrderPropertiesEditValueChanged
      TabOrder = 11
      Width = 100
    end
    object dbDovetailsDue: TcxDBDateEdit
      Left = 920
      Top = 48
      DataBinding.DataField = 'Drawers_Due'
      DataBinding.DataSource = dmDoorOrderingFinish.dsDoorOrdering
      Properties.DateButtons = [btnClear, btnToday]
      Properties.OnEditValueChanged = dbDovetailsDuePropertiesEditValueChanged
      TabOrder = 12
      Width = 100
    end
    object edDovetailsVendor: TcxDBTextEdit
      Left = 920
      Top = 73
      DataBinding.DataField = 'Drawers_Vendor'
      DataBinding.DataSource = dmDoorOrderingFinish.dsDoorOrdering
      Properties.OnEditValueChanged = edDovetailsVendorPropertiesEditValueChanged
      TabOrder = 13
      Width = 100
    end
  end
  object JvCaptionPanel2: TJvCaptionPanel [3]
    Left = 0
    Top = 153
    Width = 1411
    Height = 260
    Align = alTop
    Buttons = []
    Caption = 'Door & Drawer Face Order Information'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    TabOrder = 3
    ExplicitWidth = 658
    object cxGrid1: TcxGrid
      Left = 1
      Top = 24
      Width = 1395
      Height = 221
      Align = alClient
      TabOrder = 0
      LookAndFeel.ScrollbarMode = sbmClassic
      ExplicitWidth = 642
      object gvDoorOrderingFinish: TcxGridDBTableView
        OnKeyDown = gvDoorOrderingFinishKeyDown
        OnMouseDown = gvDoorOrderingFinishMouseDown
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
        OnCanFocusRecord = gvDoorOrderingFinishCanFocusRecord
        OnEditing = gvDoorOrderingFinishEditing
        OnEditKeyDown = gvDoorOrderingFinishEditKeyDown
        DataController.DataSource = dmDoorOrderingFinish.dsDoorOrderingFinish
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoSortByDisplayText, dcoFocusTopRowAfterSorting]
        DataController.Summary.FooterSummaryItems = <
          item
            Kind = skCount
            Column = gvDoorOrderingFinishWood
          end
          item
            Format = ',0;(,0)'
            Kind = skSum
            Column = gvDoorOrderingFinishDoorReceiving_TotalQty
          end
          item
            Format = ',0;(,0)'
            Kind = skSum
            Column = gvDoorOrderingFinishDoorBoring_TotalQty
          end
          item
            Format = ',0;(,0)'
            Kind = skSum
            Column = gvDoorOrderingFinishDoorSanding_TotalQty
          end>
        Filtering.ColumnFilteredItemsList = True
        NewItemRow.InfoText = 'Click here to add a new door order'
        NewItemRow.Visible = True
        OptionsBehavior.FocusCellOnTab = True
        OptionsBehavior.GoToNextCellOnEnter = True
        OptionsBehavior.IncSearch = True
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        OptionsView.Indicator = True
        OnColumnHeaderClick = gvDoorOrderingFinishColumnHeaderClick
        object gvDoorOrderingFinishID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soAscending
          Width = 50
        end
        object gvDoorOrderingFinishJobID: TcxGridDBColumn
          DataBinding.FieldName = 'JobID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object gvDoorOrderingFinishStyle: TcxGridDBColumn
          Caption = 'Door Style'
          DataBinding.FieldName = 'Style'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DropDownAutoSize = True
          Properties.DropDownListStyle = lsEditList
          Properties.KeyFieldNames = 'PCT_Name'
          Properties.ListColumns = <
            item
              FieldName = 'PCT_Name'
            end>
          Properties.ListSource = dmDoorOrderingFinish.dsDStyle
          Properties.OnValidate = gvDoorOrderingFinishStylePropertiesValidate
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object gvDoorOrderingFinishDoorConstruction_Type: TcxGridDBColumn
          Caption = 'Cabinet Construction'
          DataBinding.FieldName = 'DoorConstruction_Type'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DropDownAutoSize = True
          Properties.DropDownListStyle = lsEditList
          Properties.KeyFieldNames = 'Construction_Type'
          Properties.ListColumns = <
            item
              FieldName = 'Construction_Type'
            end>
          Properties.ListSource = dmDoorOrderingFinish.dsCabCon
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object gvDoorOrderingFinishWood: TcxGridDBColumn
          Caption = 'Wood Type'
          DataBinding.FieldName = 'Wood'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsEditList
          Properties.DropDownWidth = 100
          Properties.KeyFieldNames = 'Wood_type'
          Properties.ListColumns = <
            item
              FieldName = 'Wood_type'
            end>
          Properties.ListSource = dmDoorOrderingFinish.dsWoodLookup
          Properties.OnValidate = gvDoorOrderingFinishWoodPropertiesValidate
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object gvDoorOrderingFinishFinish_Type: TcxGridDBColumn
          Caption = 'Finish Type'
          DataBinding.FieldName = 'Finish_Type'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsEditList
          Properties.DropDownWidth = 100
          Properties.KeyFieldNames = 'Finish_Type'
          Properties.ListColumns = <
            item
              FieldName = 'Finish_Type'
            end>
          Properties.ListSource = dmDoorOrderingFinish.dsFinishTypeLookup
          Properties.OnValidate = gvDoorOrderingFinishFinish_TypePropertiesValidate
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object gvDoorOrderingFinishFinish_Color: TcxGridDBColumn
          Caption = 'Finish Color'
          DataBinding.FieldName = 'Finish_Color'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsEditList
          Properties.DropDownWidth = 150
          Properties.KeyFieldNames = 'Finish_Color'
          Properties.ListColumns = <
            item
              FieldName = 'Finish_Color'
            end>
          Properties.ListSource = dmDoorOrderingFinish.dsFinishColorLookup
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object gvDoorOrderingFinishDoorConstruction: TcxGridDBColumn
          Caption = 'Door Construction Type'
          DataBinding.FieldName = 'DoorConstruction'
          PropertiesClassName = 'TcxComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Items.Strings = (
            'Cope '#39'N Stick'
            'Mitered')
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object gvDoorOrderingFinishDrawerType: TcxGridDBColumn
          Caption = 'Drawer Type'
          DataBinding.FieldName = 'DrawerType'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsEditList
          Properties.KeyFieldNames = 'DrawerType'
          Properties.ListColumns = <
            item
              FieldName = 'DrawerType'
            end>
          Properties.ListSource = dmDoorOrderingFinish.dsDrawerTypeLookup
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object gvDoorOrderingFinishDoorReceiving_TotalQty: TcxGridDBColumn
          Caption = 'Doors'
          DataBinding.FieldName = 'Doors_TotalQty'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          OnGetDisplayText = gvDoorOrderingFinishDoorReceiving_TotalQtyGetDisplayText
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object gvDoorOrderingFinishDoorBoring_TotalQty: TcxGridDBColumn
          Caption = 'Drawers'
          DataBinding.FieldName = 'DrawerFaces_TotalQty'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          OnGetDisplayText = gvDoorOrderingFinishDoorBoring_TotalQtyGetDisplayText
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object gvDoorOrderingFinishDoorSanding_TotalQty: TcxGridDBColumn
          Caption = 'PullOuts'
          DataBinding.FieldName = 'PullOuts_TotalQty'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          OnGetDisplayText = gvDoorOrderingFinishDoorSanding_TotalQtyGetDisplayText
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object gvDoorOrderingFinishDDP: TcxGridDBColumn
          Caption = 'DDP Total Qty'
          DataBinding.FieldName = 'DoorDept_TotalQty'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          OnGetDataText = gvDoorOrderingFinishDDPGetDataText
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object gvDoorOrderingFinishDoor_PONum: TcxGridDBColumn
          Caption = 'PO #'
          DataBinding.FieldName = 'Door_PONum'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object gvDoorOrderingFinishDoor_Ordered_Date: TcxGridDBColumn
          Caption = 'Door Ordered Date'
          DataBinding.FieldName = 'Door_Ordered_Date'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ShowTime = False
          Properties.OnValidate = gvDoorOrderingFinishDoor_Ordered_DatePropertiesValidate
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object gvDoorOrderingFinishDoor_Scheduled_Date: TcxGridDBColumn
          Caption = 'Door Expected Date'
          DataBinding.FieldName = 'Door_Scheduled_Date'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ShowTime = False
          Properties.OnValidate = gvDoorOrderingFinishDoor_Scheduled_DatePropertiesValidate
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object gvDoorOrderingFinishLoggedInBy: TcxGridDBColumn
          Caption = 'Logged By'
          DataBinding.FieldName = 'LoggedInBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object gvDoorOrderingFinishLoggedInDate: TcxGridDBColumn
          Caption = 'Logged Date'
          DataBinding.FieldName = 'LoggedInDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object gvDoorOrderingFinishDoor_Vendor: TcxGridDBColumn
          Caption = 'Door Vendor'
          DataBinding.FieldName = 'Door_Vendor'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'NAME'
          Properties.ListColumns = <
            item
              FieldName = 'NAME'
            end>
          Properties.ListSource = dmDoorOrderingFinish.dsVendorLookup
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object gvDoorOrderingFinishRemake_OriginalPO: TcxGridDBColumn
          Caption = 'Original PO #'
          DataBinding.FieldName = 'Remake_OriginalPO'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object gvDoorOrderingFinishRemake_WO: TcxGridDBColumn
          Caption = 'WO #'
          DataBinding.FieldName = 'Remake_WO'
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object gvDoorOrderingFinishDoor_Confirmed_Box: TcxGridDBColumn
          Caption = 'Order Confirmed'
          DataBinding.FieldName = 'Door_Confirmed_Box'
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.NullStyle = nssUnchecked
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object gvDoorOrderingFinishDoor_Received_Box: TcxGridDBColumn
          Caption = 'Order Received'
          DataBinding.FieldName = 'Door_Received_Box'
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.NullStyle = nssUnchecked
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
      end
      object cxGrid1Level1: TcxGridLevel
        GridView = gvDoorOrderingFinish
      end
    end
  end
  object JvCaptionPanel3: TJvCaptionPanel [4]
    Left = 0
    Top = 413
    Width = 1411
    Height = 334
    Align = alClient
    Buttons = []
    Caption = 'Dovetail Drawer Order Information'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    TabOrder = 4
    ExplicitWidth = 658
    ExplicitHeight = 14
    object cxGrid2: TcxGrid
      Left = 1
      Top = 24
      Width = 1395
      Height = 295
      Align = alClient
      TabOrder = 0
      LookAndFeel.ScrollbarMode = sbmClassic
      ExplicitWidth = 642
      ExplicitHeight = 189
      object gvDovetailOrdering: TcxGridDBTableView
        OnKeyDown = gvDovetailOrderingKeyDown
        OnMouseDown = gvDovetailOrderingMouseDown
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
        OnCanFocusRecord = gvDoorOrderingFinishCanFocusRecord
        OnEditing = gvDovetailOrderingEditing
        OnEditKeyDown = gvDoorOrderingFinishEditKeyDown
        DataController.DataSource = dmDoorOrderingFinish.dsDovetailOrdering
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoSortByDisplayText, dcoFocusTopRowAfterSorting]
        DataController.Summary.FooterSummaryItems = <
          item
            Kind = skCount
            Column = gvDovetailOrderingDovetails_Material
          end
          item
            Format = ',0;(,0)'
            Kind = skSum
            Column = gvDovetailOrderingDovetails_TotalQty
          end
          item
            Format = ',0;(,0)'
            Kind = skSum
          end
          item
            Format = ',0;(,0)'
            Kind = skSum
          end>
        Filtering.ColumnFilteredItemsList = True
        NewItemRow.InfoText = 'Click here to add a new door order'
        NewItemRow.Visible = True
        OptionsBehavior.FocusCellOnTab = True
        OptionsBehavior.GoToNextCellOnEnter = True
        OptionsBehavior.IncSearch = True
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Inserting = False
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        OptionsView.Indicator = True
        OnColumnHeaderClick = gvDoorOrderingFinishColumnHeaderClick
        object gvDovetailOrderingDovetails_ID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soAscending
          Width = 50
        end
        object gvDovetailOrderingDovetails_JobID: TcxGridDBColumn
          DataBinding.FieldName = 'JobID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object gvDovetailOrderingDovetails_Style: TcxGridDBColumn
          Caption = 'Drawer Box Style Code'
          DataBinding.FieldName = 'Style'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DropDownAutoSize = True
          Properties.DropDownListStyle = lsEditList
          Properties.KeyFieldNames = 'Style'
          Properties.ListColumns = <
            item
              FieldName = 'Style'
            end>
          Properties.ListSource = dmDoorOrderingFinish.dsDRWStyle
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object gvDovetailOrderingDovetails_Material: TcxGridDBColumn
          Caption = 'Material'
          DataBinding.FieldName = 'Wood'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsEditList
          Properties.DropDownWidth = 100
          Properties.KeyFieldNames = 'Wood_type'
          Properties.ListColumns = <
            item
              FieldName = 'Wood_type'
            end>
          Properties.ListSource = dmDoorOrderingFinish.dsWoodLookup
          Properties.OnValidate = gvDovetailOrderingDovetails_MaterialPropertiesValidate
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object gvDovetailOrderingDovetails_FinishType: TcxGridDBColumn
          Caption = 'Finished'
          DataBinding.FieldName = 'Finish_Type'
          PropertiesClassName = 'TcxComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Items.Strings = (
            'Clear'
            'Unfinished')
          Properties.OnValidate = gvDovetailOrderingDovetails_FinishTypePropertiesValidate
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object gvDovetailOrderingDovetails_Notching: TcxGridDBColumn
          Caption = 'Notching for Drawer Guides'
          DataBinding.FieldName = 'Dovetails_Notching'
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.Alignment = taCenter
          Properties.NullStyle = nssUnchecked
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object gvDovetailOrderingDovetails_TopEdge: TcxGridDBColumn
          Caption = 'Flush Sides'
          DataBinding.FieldName = 'Dovetails_TopEdge'
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.Alignment = taCenter
          Properties.NullStyle = nssUnchecked
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object gvDovetailOrderingDovetails_TotalQty: TcxGridDBColumn
          Caption = 'Dovetail Total Qty'
          DataBinding.FieldName = 'Dovetails_TotalQty'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          OnGetDisplayText = gvDoorOrderingFinishDoorReceiving_TotalQtyGetDisplayText
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object gvDovetailOrderingDovetails_PONum: TcxGridDBColumn
          Caption = 'PO #'
          DataBinding.FieldName = 'Door_PONum'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object gvDovetailOrderingDovetails_OrderedDate: TcxGridDBColumn
          Caption = 'Dovetail Ordered Date'
          DataBinding.FieldName = 'Door_Ordered_Date'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ShowTime = False
          Properties.OnValidate = gvDovetailOrderingDovetails_OrderedDatePropertiesValidate
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object gvDovetailOrderingDovetails_ExpectedDate: TcxGridDBColumn
          Caption = 'Dovetail Expected Date'
          DataBinding.FieldName = 'Door_Scheduled_Date'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ShowTime = False
          Properties.OnValidate = gvDovetailOrderingDovetails_ExpectedDatePropertiesValidate
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object gvDovetailOrderingDovetails_LoggedInBy: TcxGridDBColumn
          DataBinding.FieldName = 'LoggedInBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object gvDovetailOrderingDovetails_LoggedInDate: TcxGridDBColumn
          DataBinding.FieldName = 'LoggedInDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object gvDovetailOrderingDovetails_Vendor: TcxGridDBColumn
          Caption = 'Dovetail Vendor'
          DataBinding.FieldName = 'Door_Vendor'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'NAME'
          Properties.ListColumns = <
            item
              FieldName = 'NAME'
            end>
          Properties.ListSource = dmDoorOrderingFinish.dsVendorLookup
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object gvDovetailOrderingRemake_WO: TcxGridDBColumn
          Caption = 'WO #'
          DataBinding.FieldName = 'Remake_WO'
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object gvDovetailOrderingDoor_Confirmed_Box: TcxGridDBColumn
          Caption = 'Order Confirmed'
          DataBinding.FieldName = 'Door_Confirmed_Box'
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.NullStyle = nssUnchecked
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object gvDovetailOrderingDoor_Received_Box: TcxGridDBColumn
          Caption = 'Order Received'
          DataBinding.FieldName = 'Door_Received_Box'
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.NullStyle = nssUnchecked
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
      end
      object cxGridLevel1: TcxGridLevel
        GridView = gvDovetailOrdering
      end
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 898
    Top = 4
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 930
    Top = 4
  end
  inherited tmrCheckUpdate: TTimer
    Left = 866
    Top = 4
  end
  object ActionList1: TActionList
    Images = dmDoorOrderingFinish.imgList
    OnUpdate = ActionList1Update
    Left = 432
    Top = 16
    object acSave: TAction
      Caption = 'Save'
      Hint = 'Save Changes'
      ImageIndex = 11
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Caption = 'Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 12
      OnExecute = acCancelExecute
    end
    object acRemake: TAction
      Caption = 'Remake'
      Hint = 'Remake'
      ImageIndex = 18
      OnExecute = acRemakeExecute
    end
  end
end

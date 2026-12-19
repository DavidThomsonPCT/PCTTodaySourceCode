inherited frmRemakeDoorOrderingFinish: TfrmRemakeDoorOrderingFinish
  Left = 1923
  Top = 246
  Caption = 'Remake Door Ordering Form'
  ClientHeight = 712
  ClientWidth = 1910
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 693
    Width = 1910
  end
  object ToolBar1: TToolBar [1]
    Left = 0
    Top = 0
    Width = 1910
    Height = 39
    ButtonHeight = 38
    ButtonWidth = 39
    Caption = 'ToolBar1'
    Color = clBackground
    Images = dmDoorOrderingFinish.imgList
    ParentColor = False
    TabOrder = 1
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
      Caption = 'btnPost'
      Enabled = False
      ImageIndex = 11
      OnClick = btnPostClick
    end
    object btnCancel: TToolButton
      Left = 47
      Top = 0
      Caption = 'btnCancel'
      Enabled = False
      ImageIndex = 12
      OnClick = btnCancelClick
    end
    object ToolButton2: TToolButton
      Left = 86
      Top = 0
      Width = 8
      Caption = 'ToolButton2'
      ImageIndex = 1
      Style = tbsSeparator
    end
    object ToolButton3: TToolButton
      Left = 94
      Top = 0
      Caption = 'ToolButton3'
      ImageIndex = 21
      OnClick = ToolButton3Click
    end
    object ToolButton5: TToolButton
      Left = 133
      Top = 0
      Caption = 'ToolButton5'
      ImageIndex = 19
      OnClick = ToolButton5Click
    end
    object ToolButton4: TToolButton
      Left = 172
      Top = 0
      Width = 8
      Caption = 'ToolButton4'
      ImageIndex = 2
      Style = tbsSeparator
    end
    object btnReorders: TToolButton
      Left = 180
      Top = 0
      Caption = 'Reorders'
      ImageIndex = 22
      OnClick = btnReordersClick
    end
    object ToolButton7: TToolButton
      Left = 219
      Top = 0
      Width = 8
      Caption = 'ToolButton7'
      ImageIndex = 23
      Style = tbsSeparator
    end
    object Label1: TLabel
      Left = 227
      Top = 0
      Width = 100
      Height = 38
      Alignment = taRightJustify
      Caption = '  Construction Type  '
      Color = clBtnFace
      ParentColor = False
      Layout = tlCenter
    end
    object edConstructionType: TcxDBTextEdit
      Left = 327
      Top = 8
      DataBinding.DataField = 'Construction_Type'
      DataBinding.DataSource = dmDoorOrderingFinish.dsDoorReordering
      Enabled = False
      TabOrder = 0
      Width = 121
    end
  end
  object JvCaptionPanel2: TJvCaptionPanel [2]
    Left = 0
    Top = 39
    Width = 1910
    Height = 394
    Align = alTop
    Buttons = []
    Caption = 'Remake Door Order Information'
    CaptionColor = clMaroon
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    TabOrder = 2
    object cxGrid1: TcxGrid
      Left = 1
      Top = 23
      Width = 1894
      Height = 356
      Align = alClient
      TabOrder = 0
      LookAndFeel.ScrollbarMode = sbmClassic
      object gvRemakeDoorOrderingFinish: TcxGridDBTableView
        OnKeyDown = gvRemakeDoorOrderingFinishKeyDown
        OnMouseDown = gvRemakeDoorOrderingFinishMouseDown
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
        OnCanFocusRecord = gvRemakeDoorOrderingFinishCanFocusRecord
        OnEditing = gvRemakeDoorOrderingFinishEditing
        OnEditKeyDown = gvRemakeDoorOrderingFinishEditKeyDown
        DataController.DataSource = dmDoorOrderingFinish.dsRemakeDoorOrderingFinish
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoSortByDisplayText, dcoFocusTopRowAfterSorting]
        DataController.Summary.FooterSummaryItems = <
          item
            Kind = skCount
            Column = gvRemakeDoorOrderingFinishWood
          end
          item
            Format = ',0;(,0)'
            Kind = skSum
            Column = gvRemakeDoorOrderingFinishDoorReceiving_TotalQty
          end
          item
            Format = ',0;(,0)'
            Kind = skSum
            Column = gvRemakeDoorOrderingFinishDoorBoring_TotalQty
          end
          item
            Format = ',0;(,0)'
            Kind = skSum
            Column = gvRemakeDoorOrderingFinishDoorSanding_TotalQty
          end>
        Filtering.ColumnFilteredItemsList = True
        NewItemRow.InfoText = 'Click here to add a remake door order'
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
        OnColumnHeaderClick = gvRemakeDoorOrderingFinishColumnHeaderClick
        object gvRemakeDoorOrderingFinishID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soAscending
          VisibleForCustomization = False
          Width = 50
        end
        object gvRemakeDoorOrderingFinishJobID: TcxGridDBColumn
          DataBinding.FieldName = 'JobID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          VisibleForCustomization = False
          Width = 50
        end
        object gvRemakeDoorOrderingFinishStyle: TcxGridDBColumn
          Caption = 'Door Style'
          DataBinding.FieldName = 'Style'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsEditList
          Properties.DropDownRows = 10
          Properties.DropDownSizeable = True
          Properties.DropDownWidth = 145
          Properties.KeyFieldNames = 'PCT_Name'
          Properties.ListColumns = <
            item
              FieldName = 'PCT_Name'
            end>
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dmDoorOrderingFinish.dsDSpecs
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object gvRemakeDoorOrderingFinishDoorConstruction_Type: TcxGridDBColumn
          Caption = 'Cabinet Construction'
          DataBinding.FieldName = 'DoorConstruction_Type'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsEditList
          Properties.DropDownRows = 10
          Properties.DropDownSizeable = True
          Properties.DropDownWidth = 135
          Properties.KeyFieldNames = 'Construction_Type'
          Properties.ListColumns = <
            item
              FieldName = 'Construction_Type'
            end>
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dmDoorOrderingFinish.dsCabCon
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object gvRemakeDoorOrderingFinishWood: TcxGridDBColumn
          Caption = 'Wood Type'
          DataBinding.FieldName = 'Wood'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsEditList
          Properties.DropDownRows = 10
          Properties.DropDownSizeable = True
          Properties.DropDownWidth = 200
          Properties.KeyFieldNames = 'Wood_type'
          Properties.ListColumns = <
            item
              FieldName = 'Wood_type'
            end>
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dmDoorOrderingFinish.dsWoodLookup
          Properties.OnValidate = gvDoorOrderingFinishWoodPropertiesValidate
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object gvRemakeDoorOrderingFinishFinish_Type: TcxGridDBColumn
          Caption = 'Finish Type'
          DataBinding.FieldName = 'Finish_Type'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsEditList
          Properties.DropDownRows = 10
          Properties.DropDownSizeable = True
          Properties.DropDownWidth = 100
          Properties.KeyFieldNames = 'Finish_Type'
          Properties.ListColumns = <
            item
              FieldName = 'Finish_Type'
            end>
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dmDoorOrderingFinish.dsFinishTypeLookup
          Properties.OnValidate = gvDoorOrderingFinishFinish_TypePropertiesValidate
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object gvRemakeDoorOrderingFinishFinish_Color: TcxGridDBColumn
          Caption = 'Finish Color'
          DataBinding.FieldName = 'Finish_Color'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsEditList
          Properties.DropDownRows = 10
          Properties.DropDownSizeable = True
          Properties.DropDownWidth = 180
          Properties.KeyFieldNames = 'Finish_Color'
          Properties.ListColumns = <
            item
              FieldName = 'Finish_Color'
            end>
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dmDoorOrderingFinish.dsFinishColorLookup
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object gvRemakeDoorOrderingFinishDoorConstruction: TcxGridDBColumn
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
        object gvRemakeDoorOrderingFinishDrawerType: TcxGridDBColumn
          Caption = 'Drawer Type'
          DataBinding.FieldName = 'DrawerType'
          PropertiesClassName = 'TcxComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Items.Strings = (
            'Plain'
            'Routed'
            '5 Piece')
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object gvRemakeDoorOrderingFinishDoorReceiving_TotalQty: TcxGridDBColumn
          Caption = 'Doors'
          DataBinding.FieldName = 'Doors_TotalQty'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          OnGetDisplayText = gvRemakeDoorOrderingFinishDoorReceiving_TotalQtyGetDisplayText
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object gvRemakeDoorOrderingFinishDoorBoring_TotalQty: TcxGridDBColumn
          Caption = 'Drawers'
          DataBinding.FieldName = 'DrawerFaces_TotalQty'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          OnGetDisplayText = gvRemakeDoorOrderingFinishDoorBoring_TotalQtyGetDisplayText
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object gvRemakeDoorOrderingFinishDoorSanding_TotalQty: TcxGridDBColumn
          Caption = 'PullOuts'
          DataBinding.FieldName = 'PullOuts_TotalQty'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          OnGetDisplayText = gvRemakeDoorOrderingFinishDoorSanding_TotalQtyGetDisplayText
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object gvRemakeDoorOrderingFinishDDP: TcxGridDBColumn
          Caption = 'DDP Total Qty'
          DataBinding.FieldName = 'DoorDept_TotalQty'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          OnGetDataText = gvRemakeDoorOrderingFinishDDPGetDataText
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object gvRemakeDoorOrderingFinishDoor_PONum: TcxGridDBColumn
          Caption = 'PO #'
          DataBinding.FieldName = 'Door_PONum'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 60
        end
        object gvRemakeDoorOrderingFinishDoor_Ordered_Date: TcxGridDBColumn
          Caption = 'Door Ordered Date'
          DataBinding.FieldName = 'Door_Ordered_Date'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ShowTime = False
          Properties.OnValidate = gvRemakeDoorOrderingFinishDoor_Ordered_DatePropertiesValidate
          HeaderAlignmentHorz = taCenter
          Width = 60
        end
        object gvRemakeDoorOrderingFinishDoor_Scheduled_Date: TcxGridDBColumn
          Caption = 'Door Expected Date'
          DataBinding.FieldName = 'Door_Scheduled_Date'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ShowTime = False
          Properties.OnValidate = gvRemakeDoorOrderingFinishDoor_Scheduled_DatePropertiesValidate
          HeaderAlignmentHorz = taCenter
          Width = 60
        end
        object gvRemakeDoorOrderingFinishDoor_Received_Date: TcxGridDBColumn
          Caption = 'Door Received Date'
          DataBinding.FieldName = 'Door_Received_Date'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ShowTime = False
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object gvRemakeDoorOrderingFinishDoor_Vendor: TcxGridDBColumn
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
        object gvRemakeDoorOrderingFinishRemake: TcxGridDBColumn
          DataBinding.FieldName = 'Remake'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object gvRemakeDoorOrderingFinishRemake_OriginalPO: TcxGridDBColumn
          Caption = 'Original PO#'
          DataBinding.FieldName = 'Remake_OriginalPO'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 60
        end
        object gvRemakeDoorOrderingFinishRemake_Reason: TcxGridDBColumn
          Caption = 'Reason for Remake'
          DataBinding.FieldName = 'Remake_Reason'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsEditList
          Properties.KeyFieldNames = 'Defect_Reason'
          Properties.ListColumns = <
            item
              FieldName = 'Defect_Reason'
            end>
          Properties.ListSource = dmDoorOrderingFinish.dsDefectLookup
          HeaderAlignmentHorz = taCenter
          Width = 140
        end
        object gvRemakeDoorOrderingFinishRemake_Resp_Company: TcxGridDBColumn
          Caption = 'Company Responsible for Defect'
          DataBinding.FieldName = 'Remake_Resp_Company'
          PropertiesClassName = 'TcxComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Items.Strings = (
            'PCT'
            'Vendor')
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object gvRemakeDoorOrderingFinishRemake_Resp_Dept: TcxGridDBColumn
          Caption = 'Defect occured in (process)'
          DataBinding.FieldName = 'Remake_Resp_Dept'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.DropDownListStyle = lsEditList
          Properties.DropDownRows = 10
          Properties.DropDownSizeable = True
          Properties.DropDownWidth = 175
          Properties.KeyFieldNames = 'SubDept'
          Properties.ListColumns = <
            item
              FieldName = 'SubDept'
            end>
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dmDoorOrderingFinish.dsErrorSubDept
          Properties.OnValidate = gvRemakeDoorOrderingFinishRemake_Resp_DeptPropertiesValidate
          HeaderAlignmentHorz = taCenter
          Width = 120
        end
        object gvRemakeDoorOrderingFinishRemake_Identified_During: TcxGridDBColumn
          Caption = 'Defect identified in (process)'
          DataBinding.FieldName = 'Remake_Identified_During'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.DropDownListStyle = lsEditList
          Properties.DropDownRows = 10
          Properties.DropDownSizeable = True
          Properties.DropDownWidth = 300
          Properties.KeyFieldNames = 'ProcessStep'
          Properties.ListColumns = <
            item
              FieldName = 'ProcessStep'
            end>
          Properties.ListSource = dmDoorOrderingFinish.dsErrorStep
          Properties.OnValidate = gvRemakeDoorOrderingFinishRemake_Identified_DuringPropertiesValidate
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object gvRemakeDoorOrderingFinishLoggedInBy: TcxGridDBColumn
          DataBinding.FieldName = 'LoggedInBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object gvRemakeDoorOrderingFinishLoggedInDate: TcxGridDBColumn
          DataBinding.FieldName = 'LoggedInDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object gvRemakeDoorOrderingFinishRemake_CabNum: TcxGridDBColumn
          Caption = 'Cab #'
          DataBinding.FieldName = 'Remake_CabNum'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object gvRemakeDoorOrderingFinishRemake_WO: TcxGridDBColumn
          Caption = 'WO #'
          DataBinding.FieldName = 'Remake_WO'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object gvRemakeDoorOrderingFinishDoor_Confirmed_Box: TcxGridDBColumn
          Caption = 'Order Confirmed'
          DataBinding.FieldName = 'Door_Confirmed_Box'
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.NullStyle = nssUnchecked
          Properties.OnValidate = gvRemakeDoorOrderingFinishDoor_Confirmed_BoxPropertiesValidate
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object gvRemakeDoorOrderingFinishDoor_Received_Box: TcxGridDBColumn
          Caption = 'Order Received'
          DataBinding.FieldName = 'Door_Received_Box'
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.NullStyle = nssUnchecked
          Properties.OnValidate = gvRemakeDoorOrderingFinishDoor_Received_BoxPropertiesValidate
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
      end
      object cxGrid1Level1: TcxGridLevel
        GridView = gvRemakeDoorOrderingFinish
      end
    end
  end
  object JvCaptionPanel3: TJvCaptionPanel [3]
    Left = 0
    Top = 433
    Width = 1910
    Height = 260
    Align = alClient
    Buttons = []
    Caption = 'Dovetail Drawer Order Information'
    CaptionColor = clMaroon
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    TabOrder = 3
    object cxGrid2: TcxGrid
      Left = 1
      Top = 23
      Width = 1894
      Height = 222
      Align = alClient
      TabOrder = 0
      LookAndFeel.ScrollbarMode = sbmClassic
      object gvRemakeDovetailOrdering: TcxGridDBTableView
        OnKeyDown = gvRemakeDovetailOrderingKeyDown
        OnMouseDown = gvRemakeDovetailOrderingMouseDown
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
        OnCanFocusRecord = gvRemakeDovetailOrderingCanFocusRecord
        OnEditing = gvRemakeDovetailOrderingEditing
        OnEditKeyDown = gvRemakeDovetailOrderingEditKeyDown
        DataController.DataSource = dmDoorOrderingFinish.dsDovetailRemake
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoSortByDisplayText, dcoFocusTopRowAfterSorting]
        DataController.Summary.FooterSummaryItems = <
          item
            Kind = skCount
            Column = gvRemakeDovetailOrderingDovetails_Material
          end
          item
            Format = ',0;(,0)'
            Kind = skSum
            Column = gvRemakeDovetailOrderingDovetails_TotalQty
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
        OnColumnHeaderClick = gvRemakeDovetailOrderingColumnHeaderClick
        object gvRemakeDovetailOrderingDovetails_ID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soAscending
          Width = 50
        end
        object gvRemakeDovetailOrderingDovetails_JobID: TcxGridDBColumn
          DataBinding.FieldName = 'JobID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object gvRemakeDovetailOrderingDovetails_Style: TcxGridDBColumn
          Caption = 'Drawer Box Style Code'
          DataBinding.FieldName = 'Style'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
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
        object gvRemakeDovetailOrderingDovetails_Material: TcxGridDBColumn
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
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object gvRemakeDovetailOrderingDovetails_FinishType: TcxGridDBColumn
          Caption = 'Finished'
          DataBinding.FieldName = 'Finish_Type'
          PropertiesClassName = 'TcxComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Items.Strings = (
            'Clear'
            'Unfinished')
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object gvRemakeDovetailOrderingDovetails_Notching: TcxGridDBColumn
          Caption = 'Notching for Drawer Guides'
          DataBinding.FieldName = 'Dovetails_Notching'
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.Alignment = taCenter
          Properties.NullStyle = nssUnchecked
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object gvRemakeDovetailOrderingDovetails_TopEdge: TcxGridDBColumn
          Caption = 'Flush Sides'
          DataBinding.FieldName = 'Dovetails_TopEdge'
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.Alignment = taCenter
          Properties.NullStyle = nssUnchecked
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object gvRemakeDovetailOrderingDovetails_TotalQty: TcxGridDBColumn
          Caption = 'Dovetail Total Qty'
          DataBinding.FieldName = 'Dovetails_TotalQty'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object gvRemakeDovetailOrderingDovetails_PONum: TcxGridDBColumn
          Caption = 'PO #'
          DataBinding.FieldName = 'Door_PONum'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object gvRemakeDovetailOrderingDovetails_OrderedDate: TcxGridDBColumn
          Caption = 'Dovetail Ordered Date'
          DataBinding.FieldName = 'Door_Ordered_Date'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ShowTime = False
          Properties.OnValidate = gvRemakeDovetailOrderingDovetails_OrderedDatePropertiesValidate
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object gvRemakeDovetailOrderingDovetails_ExpectedDate: TcxGridDBColumn
          Caption = 'Dovetail Expected Date'
          DataBinding.FieldName = 'Door_Scheduled_Date'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ShowTime = False
          Properties.OnValidate = gvRemakeDovetailOrderingDovetails_ExpectedDatePropertiesValidate
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object gvRemakeDovetailOrderingDovetails_LoggedInBy: TcxGridDBColumn
          DataBinding.FieldName = 'LoggedInBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object gvRemakeDovetailOrderingDovetails_LoggedInDate: TcxGridDBColumn
          DataBinding.FieldName = 'LoggedInDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object gvRemakeDovetailOrderingDovetails_Vendor: TcxGridDBColumn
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
        object gvRemakeDovetailOrderingRemake_Reason: TcxGridDBColumn
          Caption = 'Reason for Remake'
          DataBinding.FieldName = 'Remake_Reason'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsEditList
          Properties.KeyFieldNames = 'Defect_Reason'
          Properties.ListColumns = <
            item
              FieldName = 'Defect_Reason'
            end>
          Properties.ListSource = dmDoorOrderingFinish.dsDefectLookup
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object gvRemakeDovetailOrderingRemake_OriginalPO: TcxGridDBColumn
          Caption = 'Original PO#'
          DataBinding.FieldName = 'Remake_OriginalPO'
          PropertiesClassName = 'TcxTextEditProperties'
          HeaderAlignmentHorz = taCenter
          Width = 60
        end
        object gvRemakeDovetailOrderingRemake_Resp_Company: TcxGridDBColumn
          Caption = 'Company Responsible for Defect'
          DataBinding.FieldName = 'Remake_Resp_Company'
          PropertiesClassName = 'TcxComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Items.Strings = (
            'PCT'
            'Vendor')
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object gvRemakeDovetailOrderingRemake_Resp_Dept: TcxGridDBColumn
          Caption = 'Defect occured in (process)'
          DataBinding.FieldName = 'Remake_Resp_Dept'
          PropertiesClassName = 'TcxComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DropDownRows = 13
          Properties.Items.Strings = (
            'Vendor'
            'Produce Order'
            'Send Order'
            'Confirm Order'
            'Door Receiving'
            'Door Boring'
            'Custom Modification'
            'Sanding'
            'Towline'
            'Door Glazing'
            'Finish QA'
            'Install Doors'
            'Drill Knobs'
            'Final Inspection')
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object gvRemakeDovetailOrderingRemake_Identified_During: TcxGridDBColumn
          Caption = 'Defect identified in (process)'
          DataBinding.FieldName = 'Remake_Identified_During'
          PropertiesClassName = 'TcxComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DropDownRows = 13
          Properties.Items.Strings = (
            'Vendor'
            'Produce Order'
            'Send Order'
            'Confirm Order'
            'Door Receiving'
            'Door Boring'
            'Custom Modification'
            'Sanding'
            'Towline'
            'Door Glazing'
            'Finish QA'
            'Install Doors'
            'Drill Knobs'
            'Final Inspection')
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object gvRemakeDovetailOrderingRemake_CabNum: TcxGridDBColumn
          Caption = 'Cab #'
          DataBinding.FieldName = 'Remake_CabNum'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object gvRemakeDovetailOrderingRemake_WO: TcxGridDBColumn
          Caption = 'WO #'
          DataBinding.FieldName = 'Remake_WO'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object gvRemakeDovetailOrderingRemake: TcxGridDBColumn
          DataBinding.FieldName = 'Remake'
          Visible = False
        end
        object gvRemakeDovetailOrderingDoor_Confirmed_Box: TcxGridDBColumn
          Caption = 'Order Confirmed'
          DataBinding.FieldName = 'Door_Confirmed_Box'
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.NullStyle = nssUnchecked
          Properties.OnValidate = gvRemakeDovetailOrderingDoor_Confirmed_BoxPropertiesValidate
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object gvRemakeDovetailOrderingDoor_Received_Box: TcxGridDBColumn
          Caption = 'Order Received'
          DataBinding.FieldName = 'Door_Received_Box'
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.NullStyle = nssUnchecked
          Properties.OnValidate = gvRemakeDovetailOrderingDoor_Received_BoxPropertiesValidate
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
      end
      object cxGridLevel1: TcxGridLevel
        GridView = gvRemakeDovetailOrdering
      end
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 474
    Top = 12
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 506
    Top = 10
  end
  inherited tmrCheckUpdate: TTimer
    Left = 538
    Top = 8
  end
end

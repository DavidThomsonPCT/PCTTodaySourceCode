inherited frmDoorOrders: TfrmDoorOrders
  Left = 1996
  Top = 191
  Caption = 'Remake Door Ordering Form'
  ClientHeight = 712
  ClientWidth = 1819
  ExplicitLeft = 1996
  ExplicitTop = 191
  ExplicitWidth = 1829
  ExplicitHeight = 741
  PixelsPerInch = 96
  TextHeight = 13
  inherited JvGradient1: TJvGradient
    Top = 433
    Width = 1819
    Height = 260
    ExplicitTop = 377
    ExplicitWidth = 574
    ExplicitHeight = 0
  end
  inherited pctSecureStatusBar: TStatusBar
    Top = 693
    Width = 1819
    ExplicitTop = 377
    ExplicitWidth = 574
  end
  object ToolBar1: TToolBar [2]
    Left = 0
    Top = 0
    Width = 1819
    Height = 39
    ButtonHeight = 38
    ButtonWidth = 39
    Caption = 'ToolBar1'
    Color = clBackground
    Images = dmShippedReport.imgLstButtonGlyphs
    ParentColor = False
    TabOrder = 1
  end
  object JvCaptionPanel2: TJvCaptionPanel [3]
    Left = 0
    Top = 39
    Width = 1819
    Height = 394
    Align = alTop
    Buttons = []
    Caption = 'Door Order Information'
    CaptionColor = clNavy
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
      Top = 20
      Width = 1811
      Height = 367
      Align = alClient
      TabOrder = 0
      object gvRemakeDoorOrderingFinish: TcxGridDBTableView
        OnKeyDown = gvRemakeDoorOrderingFinishKeyDown
        NavigatorButtons.ConfirmDelete = False
        NavigatorButtons.First.Visible = True
        NavigatorButtons.PriorPage.Visible = True
        NavigatorButtons.Prior.Visible = True
        NavigatorButtons.Next.Visible = True
        NavigatorButtons.NextPage.Visible = True
        NavigatorButtons.Last.Visible = True
        NavigatorButtons.Insert.Visible = True
        NavigatorButtons.Append.Visible = False
        NavigatorButtons.Delete.Visible = True
        NavigatorButtons.Edit.Visible = True
        NavigatorButtons.Post.Visible = True
        NavigatorButtons.Cancel.Visible = True
        NavigatorButtons.Refresh.Visible = True
        NavigatorButtons.SaveBookmark.Visible = True
        NavigatorButtons.GotoBookmark.Visible = True
        NavigatorButtons.Filter.Visible = True
        OnCanFocusRecord = gvRemakeDoorOrderingFinishCanFocusRecord
        OnEditKeyDown = gvRemakeDoorOrderingFinishEditKeyDown
        DataController.DataSource = dmDoorOrderReport.dsRemakeDoorOrderingFinish
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoSortByDisplayText, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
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
        DataController.Summary.SummaryGroups = <>
        Filtering.ColumnFilteredItemsList = True
        NewItemRow.InfoText = 'Click here to add a remake door order'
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
          HeaderAlignmentVert = vaCenter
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
          HeaderAlignmentVert = vaCenter
          VisibleForCustomization = False
          Width = 50
        end
        object gvRemakeDoorOrderingFinishStyle: TcxGridDBColumn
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
          Properties.ListSource = dmDoorOrderReport.dsDSpecs
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 100
        end
        object gvRemakeDoorOrderingFinishDoorConstruction_Type: TcxGridDBColumn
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
          Properties.ListSource = dmDoorOrderReport.dsCabCon
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 100
        end
        object gvRemakeDoorOrderingFinishWood: TcxGridDBColumn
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
          Properties.ListSource = dmDoorOrderReport.dsWoodLookup
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 100
        end
        object gvRemakeDoorOrderingFinishFinish_Type: TcxGridDBColumn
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
          Properties.ListSource = dmDoorOrderReport.dsFinishTypeLookup
          Properties.OnValidate = gvDoorOrderingFinishFinish_TypePropertiesValidate
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 100
        end
        object gvRemakeDoorOrderingFinishFinish_Color: TcxGridDBColumn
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
          Properties.ListSource = dmDoorOrderReport.dsFinishColorLookup
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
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
          HeaderAlignmentVert = vaCenter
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
          HeaderAlignmentVert = vaCenter
          Width = 75
        end
        object gvRemakeDoorOrderingFinishDoorReceiving_TotalQty: TcxGridDBColumn
          Caption = 'Doors'
          DataBinding.FieldName = 'Doors_TotalQty'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          OnGetDisplayText = gvRemakeDoorOrderingFinishDoorReceiving_TotalQtyGetDisplayText
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 55
        end
        object gvRemakeDoorOrderingFinishDoorBoring_TotalQty: TcxGridDBColumn
          Caption = 'Drawers'
          DataBinding.FieldName = 'DrawerFaces_TotalQty'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          OnGetDisplayText = gvRemakeDoorOrderingFinishDoorBoring_TotalQtyGetDisplayText
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 55
        end
        object gvRemakeDoorOrderingFinishDoorSanding_TotalQty: TcxGridDBColumn
          Caption = 'PullOuts'
          DataBinding.FieldName = 'PullOuts_TotalQty'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          OnGetDisplayText = gvRemakeDoorOrderingFinishDoorSanding_TotalQtyGetDisplayText
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 55
        end
        object gvRemakeDoorOrderingFinishDDP: TcxGridDBColumn
          Caption = 'DDP Total Qty'
          DataBinding.FieldName = 'DoorDept_TotalQty'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 65
        end
        object gvRemakeDoorOrderingFinishDoor_PONum: TcxGridDBColumn
          Caption = 'PO #'
          DataBinding.FieldName = 'Door_PONum'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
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
          HeaderAlignmentVert = vaCenter
          Width = 65
        end
        object gvRemakeDoorOrderingFinishDoor_Scheduled_Date: TcxGridDBColumn
          Caption = 'Door Expected Date'
          DataBinding.FieldName = 'Door_Scheduled_Date'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ShowTime = False
          Visible = False
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 65
        end
        object gvRemakeDoorOrderingFinishDoor_Received_Date: TcxGridDBColumn
          Caption = 'Door Received Date'
          DataBinding.FieldName = 'Door_Received_Date'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ShowTime = False
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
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
          Properties.ListSource = dmDoorOrderReport.dsVendorLookup
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 65
        end
        object gvRemakeDoorOrderingFinishRemake: TcxGridDBColumn
          DataBinding.FieldName = 'Remake'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
        end
        object gvRemakeDoorOrderingFinishRemake_OriginalPO: TcxGridDBColumn
          Caption = 'Original PO#'
          DataBinding.FieldName = 'Remake_OriginalPO'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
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
          Properties.ListSource = dmDoorOrderReport.dsDefectLookup
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 150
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
          HeaderAlignmentVert = vaCenter
          Width = 65
        end
        object gvRemakeDoorOrderingFinishRemake_Resp_Dept: TcxGridDBColumn
          Caption = 'Defect occured in (process)'
          DataBinding.FieldName = 'Remake_Resp_Dept'
          PropertiesClassName = 'TcxComboBoxProperties'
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
          HeaderAlignmentVert = vaCenter
          Width = 100
        end
        object gvRemakeDoorOrderingFinishRemake_Identified_During: TcxGridDBColumn
          Caption = 'Defect identified in (process)'
          DataBinding.FieldName = 'Remake_Identified_During'
          PropertiesClassName = 'TcxComboBoxProperties'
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
          HeaderAlignmentVert = vaCenter
          Width = 100
        end
        object gvRemakeDoorOrderingFinishLoggedInBy: TcxGridDBColumn
          DataBinding.FieldName = 'LoggedInBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
        end
        object gvRemakeDoorOrderingFinishLoggedInDate: TcxGridDBColumn
          DataBinding.FieldName = 'LoggedInDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
        end
        object gvRemakeDoorOrderingFinishRemake_CabNum: TcxGridDBColumn
          Caption = 'Cab #'
          DataBinding.FieldName = 'Remake_CabNum'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 65
        end
        object gvRemakeDoorOrderingFinishRemake_WO: TcxGridDBColumn
          Caption = 'WO #'
          DataBinding.FieldName = 'Remake_WO'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 65
        end
        object gvRemakeDoorOrderingFinishDoor_Confirmed_Box: TcxGridDBColumn
          Caption = 'Order Confirmed'
          DataBinding.FieldName = 'Door_Confirmed_Box'
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.NullStyle = nssUnchecked
          Properties.OnValidate = gvRemakeDoorOrderingFinishDoor_Confirmed_BoxPropertiesValidate
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 65
        end
        object gvRemakeDoorOrderingFinishDoor_Received_Box: TcxGridDBColumn
          Caption = 'Order Received'
          DataBinding.FieldName = 'Door_Received_Box'
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.NullStyle = nssUnchecked
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 65
        end
      end
      object cxGrid1Level1: TcxGridLevel
        GridView = gvRemakeDoorOrderingFinish
      end
    end
  end
  object JvCaptionPanel3: TJvCaptionPanel [4]
    Left = 0
    Top = 433
    Width = 1819
    Height = 260
    Align = alClient
    Buttons = []
    Caption = 'Dovetail Drawer Order Information'
    CaptionColor = clNavy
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
      Top = 20
      Width = 1811
      Height = 233
      Align = alClient
      TabOrder = 0
      object gvRemakeDovetailOrdering: TcxGridDBTableView
        OnKeyDown = gvRemakeDovetailOrderingKeyDown
        NavigatorButtons.ConfirmDelete = False
        NavigatorButtons.First.Visible = True
        NavigatorButtons.PriorPage.Visible = True
        NavigatorButtons.Prior.Visible = True
        NavigatorButtons.Next.Visible = True
        NavigatorButtons.NextPage.Visible = True
        NavigatorButtons.Last.Visible = True
        NavigatorButtons.Insert.Visible = True
        NavigatorButtons.Append.Visible = False
        NavigatorButtons.Delete.Visible = True
        NavigatorButtons.Edit.Visible = True
        NavigatorButtons.Post.Visible = True
        NavigatorButtons.Cancel.Visible = True
        NavigatorButtons.Refresh.Visible = True
        NavigatorButtons.SaveBookmark.Visible = True
        NavigatorButtons.GotoBookmark.Visible = True
        NavigatorButtons.Filter.Visible = True
        OnCanFocusRecord = gvRemakeDovetailOrderingCanFocusRecord
        OnEditKeyDown = gvRemakeDovetailOrderingEditKeyDown
        DataController.DataSource = dmDoorOrderReport.dsDovetailRemake
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoSortByDisplayText, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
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
        DataController.Summary.SummaryGroups = <>
        Filtering.ColumnFilteredItemsList = True
        NewItemRow.InfoText = 'Click here to add a new door order'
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
          HeaderAlignmentVert = vaCenter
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
          HeaderAlignmentVert = vaCenter
          Width = 50
        end
        object gvRemakeDovetailOrderingDovetails_Style: TcxGridDBColumn
          Caption = 'Drawer Box Style Code'
          DataBinding.FieldName = 'Style'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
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
          Properties.ListSource = dmDoorOrderReport.dsWoodLookup
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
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
          HeaderAlignmentVert = vaCenter
          Width = 100
        end
        object gvRemakeDovetailOrderingDovetails_Notching: TcxGridDBColumn
          Caption = 'Notching for Drawer Guides'
          DataBinding.FieldName = 'Dovetails_Notching'
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.Alignment = taCenter
          Properties.NullStyle = nssUnchecked
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 65
        end
        object gvRemakeDovetailOrderingDovetails_TopEdge: TcxGridDBColumn
          Caption = 'Flush Sides'
          DataBinding.FieldName = 'Dovetails_TopEdge'
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.Alignment = taCenter
          Properties.NullStyle = nssUnchecked
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 65
        end
        object gvRemakeDovetailOrderingDovetails_TotalQty: TcxGridDBColumn
          Caption = 'Dovetail Total Qty'
          DataBinding.FieldName = 'Dovetails_TotalQty'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 65
        end
        object gvRemakeDovetailOrderingDovetails_PONum: TcxGridDBColumn
          Caption = 'PO #'
          DataBinding.FieldName = 'Door_PONum'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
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
          HeaderAlignmentVert = vaCenter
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
          HeaderAlignmentVert = vaCenter
          Width = 65
        end
        object gvRemakeDovetailOrderingDovetails_LoggedInBy: TcxGridDBColumn
          DataBinding.FieldName = 'LoggedInBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
        end
        object gvRemakeDovetailOrderingDovetails_LoggedInDate: TcxGridDBColumn
          DataBinding.FieldName = 'LoggedInDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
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
          Properties.ListSource = dmDoorOrderReport.dsVendorLookup
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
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
          Properties.ListSource = dmDoorOrderReport.dsDefectLookup
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 150
        end
        object gvRemakeDovetailOrderingRemake_OriginalPO: TcxGridDBColumn
          Caption = 'Original PO#'
          DataBinding.FieldName = 'Remake_OriginalPO'
          PropertiesClassName = 'TcxTextEditProperties'
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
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
          HeaderAlignmentVert = vaCenter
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
          HeaderAlignmentVert = vaCenter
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
          HeaderAlignmentVert = vaCenter
          Width = 100
        end
        object gvRemakeDovetailOrderingRemake_CabNum: TcxGridDBColumn
          Caption = 'Cab #'
          DataBinding.FieldName = 'Remake_CabNum'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 65
        end
        object gvRemakeDovetailOrderingRemake_WO: TcxGridDBColumn
          Caption = 'WO #'
          DataBinding.FieldName = 'Remake_WO'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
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
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 65
        end
        object gvRemakeDovetailOrderingDoor_Received_Box: TcxGridDBColumn
          Caption = 'Order Received'
          DataBinding.FieldName = 'Door_Received_Box'
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.NullStyle = nssUnchecked
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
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

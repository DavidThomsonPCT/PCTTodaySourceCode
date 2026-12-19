object frmDoorOrders: TfrmDoorOrders
  Left = 1984
  Top = 339
  Caption = 'Remake Door Ordering Form'
  ClientHeight = 712
  ClientWidth = 1819
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 15
  object ToolBar1: TToolBar
    Left = 0
    Top = 0
    Width = 1819
    Height = 39
    ButtonHeight = 38
    ButtonWidth = 39
    Caption = 'ToolBar1'
    Color = clBtnFace
    Images = dmShippedReport.imgLstButtonGlyphs
    ParentColor = False
    TabOrder = 0
  end
  object JvCaptionPanel2: TJvCaptionPanel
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
      Top = 24
      Width = 1803
      Height = 355
      Align = alClient
      TabOrder = 0
      LookAndFeel.ScrollbarMode = sbmClassic
      object gvRemakeDoorOrderingFinish: TcxGridDBTableView
        OnKeyDown = gvRemakeDoorOrderingFinishKeyDown
        Navigator.Buttons.CustomButtons = <>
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
        ScrollbarAnnotations.CustomAnnotations = <>
        OnCanFocusRecord = gvRemakeDoorOrderingFinishCanFocusRecord
        OnEditKeyDown = gvRemakeDoorOrderingFinishEditKeyDown
        DataController.DataSource = dsRemakeDoorOrderingFinish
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
        Styles.ContentOdd = dmShippedReport.styOddRow
        OnColumnHeaderClick = gvRemakeDoorOrderingFinishColumnHeaderClick
        object gvRemakeDoorOrderingFinishID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          DataBinding.IsNullValueType = True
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
          DataBinding.IsNullValueType = True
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
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DropDownAutoSize = True
          Properties.DropDownListStyle = lsEditList
          Properties.KeyFieldNames = 'PCT_Name'
          Properties.ListColumns = <
            item
              FieldName = 'PCT_Name'
            end>
          Properties.ListSource = dsDSpecs
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object gvRemakeDoorOrderingFinishDoorConstruction_Type: TcxGridDBColumn
          Caption = 'Cabinet Construction'
          DataBinding.FieldName = 'DoorConstruction_Type'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DropDownAutoSize = True
          Properties.DropDownListStyle = lsEditList
          Properties.KeyFieldNames = 'Construction_Type'
          Properties.ListColumns = <
            item
              FieldName = 'Construction_Type'
            end>
          Properties.ListSource = dsCabCon
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object gvRemakeDoorOrderingFinishWood: TcxGridDBColumn
          Caption = 'Wood Type'
          DataBinding.FieldName = 'Wood'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsEditList
          Properties.DropDownWidth = 100
          Properties.KeyFieldNames = 'Wood_type'
          Properties.ListColumns = <
            item
              FieldName = 'Wood_type'
            end>
          Properties.ListSource = dsWoodLookup
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object gvRemakeDoorOrderingFinishFinish_Type: TcxGridDBColumn
          Caption = 'Finish Type'
          DataBinding.FieldName = 'Finish_Type'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsEditList
          Properties.DropDownWidth = 100
          Properties.KeyFieldNames = 'Finish_Type'
          Properties.ListColumns = <
            item
              FieldName = 'Finish_Type'
            end>
          Properties.ListSource = dsFinishTypeLookup
          Properties.OnValidate = gvDoorOrderingFinishFinish_TypePropertiesValidate
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object gvRemakeDoorOrderingFinishFinish_Color: TcxGridDBColumn
          Caption = 'Finish Color'
          DataBinding.FieldName = 'Finish_Color'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsEditList
          Properties.DropDownWidth = 150
          Properties.KeyFieldNames = 'Finish_Color'
          Properties.ListColumns = <
            item
              FieldName = 'Finish_Color'
            end>
          Properties.ListSource = dsFinishColorLookup
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object gvRemakeDoorOrderingFinishDoorConstruction: TcxGridDBColumn
          Caption = 'Door Construction Type'
          DataBinding.FieldName = 'DoorConstruction'
          DataBinding.IsNullValueType = True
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
          DataBinding.IsNullValueType = True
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
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          OnGetDisplayText = gvRemakeDoorOrderingFinishDoorReceiving_TotalQtyGetDisplayText
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object gvRemakeDoorOrderingFinishDoorBoring_TotalQty: TcxGridDBColumn
          Caption = 'Drawers'
          DataBinding.FieldName = 'DrawerFaces_TotalQty'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          OnGetDisplayText = gvRemakeDoorOrderingFinishDoorBoring_TotalQtyGetDisplayText
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object gvRemakeDoorOrderingFinishDoorSanding_TotalQty: TcxGridDBColumn
          Caption = 'PullOuts'
          DataBinding.FieldName = 'PullOuts_TotalQty'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          OnGetDisplayText = gvRemakeDoorOrderingFinishDoorSanding_TotalQtyGetDisplayText
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object gvRemakeDoorOrderingFinishDDP: TcxGridDBColumn
          Caption = 'DDP Total Qty'
          DataBinding.FieldName = 'DoorDept_TotalQty'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object gvRemakeDoorOrderingFinishDoor_PONum: TcxGridDBColumn
          Caption = 'PO #'
          DataBinding.FieldName = 'Door_PONum'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 60
        end
        object gvRemakeDoorOrderingFinishDoor_Ordered_Date: TcxGridDBColumn
          Caption = 'Door Ordered Date'
          DataBinding.FieldName = 'Door_Ordered_Date'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ShowTime = False
          Properties.OnValidate = gvRemakeDoorOrderingFinishDoor_Ordered_DatePropertiesValidate
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object gvRemakeDoorOrderingFinishDoor_Scheduled_Date: TcxGridDBColumn
          Caption = 'Door Expected Date'
          DataBinding.FieldName = 'Door_Scheduled_Date'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ShowTime = False
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object gvRemakeDoorOrderingFinishDoor_Received_Date: TcxGridDBColumn
          Caption = 'Door Received Date'
          DataBinding.FieldName = 'Door_Received_Date'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ShowTime = False
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object gvRemakeDoorOrderingFinishDoor_Vendor: TcxGridDBColumn
          Caption = 'Door Vendor'
          DataBinding.FieldName = 'Door_Vendor'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'NAME'
          Properties.ListColumns = <
            item
              FieldName = 'NAME'
            end>
          Properties.ListSource = dsVendorLookup
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object gvRemakeDoorOrderingFinishRemake: TcxGridDBColumn
          DataBinding.FieldName = 'Remake'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
        end
        object gvRemakeDoorOrderingFinishRemake_OriginalPO: TcxGridDBColumn
          Caption = 'Original PO#'
          DataBinding.FieldName = 'Remake_OriginalPO'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 60
        end
        object gvRemakeDoorOrderingFinishRemake_Reason: TcxGridDBColumn
          Caption = 'Reason for Remake'
          DataBinding.FieldName = 'Remake_Reason'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsEditList
          Properties.KeyFieldNames = 'Defect_Reason'
          Properties.ListColumns = <
            item
              FieldName = 'Defect_Reason'
            end>
          Properties.ListSource = dsDefectLookup
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object gvRemakeDoorOrderingFinishRemake_Resp_Company: TcxGridDBColumn
          Caption = 'Company Responsible for Defect'
          DataBinding.FieldName = 'Remake_Resp_Company'
          DataBinding.IsNullValueType = True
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
          DataBinding.IsNullValueType = True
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
          Width = 100
        end
        object gvRemakeDoorOrderingFinishRemake_Identified_During: TcxGridDBColumn
          Caption = 'Defect identified in (process)'
          DataBinding.FieldName = 'Remake_Identified_During'
          DataBinding.IsNullValueType = True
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
          Width = 100
        end
        object gvRemakeDoorOrderingFinishLoggedInBy: TcxGridDBColumn
          DataBinding.FieldName = 'LoggedInBy'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object gvRemakeDoorOrderingFinishLoggedInDate: TcxGridDBColumn
          DataBinding.FieldName = 'LoggedInDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object gvRemakeDoorOrderingFinishRemake_CabNum: TcxGridDBColumn
          Caption = 'Cab #'
          DataBinding.FieldName = 'Remake_CabNum'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object gvRemakeDoorOrderingFinishRemake_WO: TcxGridDBColumn
          Caption = 'WO #'
          DataBinding.FieldName = 'Remake_WO'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object gvRemakeDoorOrderingFinishDoor_Confirmed_Box: TcxGridDBColumn
          Caption = 'Order Confirmed'
          DataBinding.FieldName = 'Door_Confirmed_Box'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.NullStyle = nssUnchecked
          Properties.OnValidate = gvRemakeDoorOrderingFinishDoor_Confirmed_BoxPropertiesValidate
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object gvRemakeDoorOrderingFinishDoor_Received_Box: TcxGridDBColumn
          Caption = 'Order Received'
          DataBinding.FieldName = 'Door_Received_Box'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.NullStyle = nssUnchecked
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
      end
      object cxGrid1Level1: TcxGridLevel
        GridView = gvRemakeDoorOrderingFinish
      end
    end
  end
  object JvCaptionPanel3: TJvCaptionPanel
    Left = 0
    Top = 433
    Width = 1819
    Height = 279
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
    TabOrder = 1
    object cxGrid2: TcxGrid
      Left = 1
      Top = 24
      Width = 1803
      Height = 240
      Align = alClient
      TabOrder = 0
      LookAndFeel.ScrollbarMode = sbmClassic
      object gvRemakeDovetailOrdering: TcxGridDBTableView
        OnKeyDown = gvRemakeDovetailOrderingKeyDown
        Navigator.Buttons.CustomButtons = <>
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
        ScrollbarAnnotations.CustomAnnotations = <>
        OnCanFocusRecord = gvRemakeDovetailOrderingCanFocusRecord
        OnEditKeyDown = gvRemakeDovetailOrderingEditKeyDown
        DataController.DataSource = dsDovetailRemake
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
        Styles.ContentOdd = dmShippedReport.styOddRow
        OnColumnHeaderClick = gvRemakeDovetailOrderingColumnHeaderClick
        object gvRemakeDovetailOrderingDovetails_ID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          DataBinding.IsNullValueType = True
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
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object gvRemakeDovetailOrderingDovetails_Style: TcxGridDBColumn
          Caption = 'Drawer Box Style Code'
          DataBinding.FieldName = 'Style'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object gvRemakeDovetailOrderingDovetails_Material: TcxGridDBColumn
          Caption = 'Material'
          DataBinding.FieldName = 'Wood'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsEditList
          Properties.DropDownWidth = 100
          Properties.KeyFieldNames = 'Wood_type'
          Properties.ListColumns = <
            item
              FieldName = 'Wood_type'
            end>
          Properties.ListSource = dsWoodLookup
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object gvRemakeDovetailOrderingDovetails_FinishType: TcxGridDBColumn
          Caption = 'Finished'
          DataBinding.FieldName = 'Finish_Type'
          DataBinding.IsNullValueType = True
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
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.Alignment = taCenter
          Properties.NullStyle = nssUnchecked
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object gvRemakeDovetailOrderingDovetails_TopEdge: TcxGridDBColumn
          Caption = 'Flush Sides'
          DataBinding.FieldName = 'Dovetails_TopEdge'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.Alignment = taCenter
          Properties.NullStyle = nssUnchecked
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object gvRemakeDovetailOrderingDovetails_TotalQty: TcxGridDBColumn
          Caption = 'Dovetail Total Qty'
          DataBinding.FieldName = 'Dovetails_TotalQty'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object gvRemakeDovetailOrderingDovetails_PONum: TcxGridDBColumn
          Caption = 'PO #'
          DataBinding.FieldName = 'Door_PONum'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object gvRemakeDovetailOrderingDovetails_OrderedDate: TcxGridDBColumn
          Caption = 'Dovetail Ordered Date'
          DataBinding.FieldName = 'Door_Ordered_Date'
          DataBinding.IsNullValueType = True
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
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ShowTime = False
          Properties.OnValidate = gvRemakeDovetailOrderingDovetails_ExpectedDatePropertiesValidate
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object gvRemakeDovetailOrderingDovetails_LoggedInBy: TcxGridDBColumn
          DataBinding.FieldName = 'LoggedInBy'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object gvRemakeDovetailOrderingDovetails_LoggedInDate: TcxGridDBColumn
          DataBinding.FieldName = 'LoggedInDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object gvRemakeDovetailOrderingDovetails_Vendor: TcxGridDBColumn
          Caption = 'Dovetail Vendor'
          DataBinding.FieldName = 'Door_Vendor'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'NAME'
          Properties.ListColumns = <
            item
              FieldName = 'NAME'
            end>
          Properties.ListSource = dsVendorLookup
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object gvRemakeDovetailOrderingRemake_Reason: TcxGridDBColumn
          Caption = 'Reason for Remake'
          DataBinding.FieldName = 'Remake_Reason'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsEditList
          Properties.KeyFieldNames = 'Defect_Reason'
          Properties.ListColumns = <
            item
              FieldName = 'Defect_Reason'
            end>
          Properties.ListSource = dsDefectLookup
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object gvRemakeDovetailOrderingRemake_OriginalPO: TcxGridDBColumn
          Caption = 'Original PO#'
          DataBinding.FieldName = 'Remake_OriginalPO'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          HeaderAlignmentHorz = taCenter
          Width = 60
        end
        object gvRemakeDovetailOrderingRemake_Resp_Company: TcxGridDBColumn
          Caption = 'Company Responsible for Defect'
          DataBinding.FieldName = 'Remake_Resp_Company'
          DataBinding.IsNullValueType = True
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
          DataBinding.IsNullValueType = True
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
          DataBinding.IsNullValueType = True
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
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object gvRemakeDovetailOrderingRemake_WO: TcxGridDBColumn
          Caption = 'WO #'
          DataBinding.FieldName = 'Remake_WO'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object gvRemakeDovetailOrderingRemake: TcxGridDBColumn
          DataBinding.FieldName = 'Remake'
          DataBinding.IsNullValueType = True
          Visible = False
        end
        object gvRemakeDovetailOrderingDoor_Confirmed_Box: TcxGridDBColumn
          Caption = 'Order Confirmed'
          DataBinding.FieldName = 'Door_Confirmed_Box'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.NullStyle = nssUnchecked
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object gvRemakeDovetailOrderingDoor_Received_Box: TcxGridDBColumn
          Caption = 'Order Received'
          DataBinding.FieldName = 'Door_Received_Box'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.NullStyle = nssUnchecked
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
      end
      object cxGridLevel1: TcxGridLevel
        GridView = gvRemakeDovetailOrdering
      end
    end
  end
  object dsDSpecs: TDataSource
    DataSet = qryDSpecs
    Left = 265
    Top = 132
  end
  object qryDSpecs: TADOQuery
    Connection = dmShippedReport.dbMPCS
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT DISTINCT PCT_Name '
      'FROM DoorSpecs'
      'WHERE PCT_Name IS NOT NULL'
      'ORDER BY PCT_Name')
    Left = 188
    Top = 132
  end
  object qryCabCon: TADOQuery
    Connection = dmShippedReport.dbMPCS
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT DISTINCT Construction_Type '
      'FROM DoorSpecs'
      'WHERE Construction_Type IS NOT NULL'
      'ORDER BY Construction_Type')
    Left = 186
    Top = 181
  end
  object dsCabCon: TDataSource
    DataSet = qryCabCon
    Left = 261
    Top = 186
  end
  object qryWoodLookup: TADOQuery
    Connection = dmShippedReport.dbMPCS
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT DISTINCT(Wood_type) FROM Manuf_Reference_FinishTypes')
    Left = 184
    Top = 229
  end
  object dsWoodLookup: TDataSource
    DataSet = qryWoodLookup
    Left = 262
    Top = 236
  end
  object qryFinishTypeLookup: TADOQuery
    Connection = dmShippedReport.dbMPCS
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT    *'
      'FROM Manuf_Reference_FinishTypes'
      ''
      '')
    Left = 186
    Top = 283
  end
  object qryFinishColorLookup: TADOQuery
    Connection = dmShippedReport.dbMPCS
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT    *'
      'FROM Manuf_Reference_FinishTypes'
      ''
      ''
      '')
    Left = 180
    Top = 330
  end
  object dsFinishTypeLookup: TDataSource
    DataSet = qryFinishTypeLookup
    Left = 268
    Top = 291
  end
  object dsFinishColorLookup: TDataSource
    DataSet = qryFinishColorLookup
    Left = 278
    Top = 330
  end
  object qryStyleLookup: TADOQuery
    Connection = dmShippedReport.dbMPCS
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT DoorStyle '
      'FROM OptionsPricing '
      'WHERE DoorStyle IS NOT NULL'
      'ORDER BY DoorStyle')
    Left = 486
    Top = 221
  end
  object dsStyleLookup: TDataSource
    DataSet = qryStyleLookup
    Left = 544
    Top = 216
  end
  object dsDefectLookup: TDataSource
    DataSet = qryDefectLookup
    Left = 544
    Top = 282
  end
  object qryDefectLookup: TADOQuery
    Connection = dmShippedReport.dbMPCS
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT Defect_Reason FROM DoorOrders_Defects'
      'ORDER by Defect_Reason')
    Left = 482
    Top = 283
  end
  object qryVendorLookup: TADOQuery
    Connection = dmShippedReport.dbMPCS
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT NAME FROM DoorCompanies WHERE Mfg = '#39'True'#39)
    Left = 488
    Top = 161
  end
  object dsVendorLookup: TDataSource
    DataSet = qryVendorLookup
    Left = 550
    Top = 160
  end
  object qryRemakeDoorOrderingFinish: TADOQuery
    Connection = dmShippedReport.dbMPCS
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT    *'
      'FROM DoorOrders'
      'WHERE Remake = 1')
    Left = 102
    Top = 519
  end
  object qryDovetailRemake: TADOQuery
    Connection = dmShippedReport.dbMPCS
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT    *'
      'FROM DoorOrders'
      'WHERE Remake = 1 and Dovetails_TotalQty is not null'
      ''
      '')
    Left = 280
    Top = 517
  end
  object dsDovetailRemake: TDataSource
    DataSet = qryDovetailRemake
    Left = 275
    Top = 573
  end
  object dsRemakeDoorOrderingFinish: TDataSource
    DataSet = qryRemakeDoorOrderingFinish
    Left = 99
    Top = 567
  end
end

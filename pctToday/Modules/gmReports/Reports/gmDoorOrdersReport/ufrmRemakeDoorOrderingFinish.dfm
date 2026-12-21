inherited frmRemakeDoorOrderingFinish: TfrmRemakeDoorOrderingFinish
  Left = 1923
  Top = 246
  Caption = 'Remake Door Ordering Form'
  ClientHeight = 683
  ClientWidth = 1052
  WindowState = wsMaximized
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 664
    Width = 1052
  end
  object JvCaptionPanel2: TJvCaptionPanel [1]
    Left = 0
    Top = 41
    Width = 1052
    Height = 384
    Align = alTop
    AutoDrag = False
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
    Resizable = False
    TabOrder = 1
    ExplicitWidth = 658
    object grdDoor: TcxGrid
      Left = 1
      Top = 24
      Width = 1044
      Height = 353
      Align = alClient
      TabOrder = 0
      LookAndFeel.ScrollbarMode = sbmClassic
      ExplicitWidth = 650
      object tvRemakeDoor: TcxGridDBTableView
        OnKeyDown = tvRemakeDoorKeyDown
        OnMouseDown = tvRemakeDoorMouseDown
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
        OnCanFocusRecord = tvRemakeDoorCanFocusRecord
        OnEditing = tvRemakeDoorEditing
        OnEditKeyDown = tvRemakeDoorEditKeyDown
        DataController.DataSource = dmDoorOrderReport.dsRemakeDoorOrderingFinish
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoSortByDisplayText, dcoFocusTopRowAfterSorting]
        DataController.Summary.FooterSummaryItems = <
          item
            Kind = skCount
            Column = tvRemakeDoorWood
          end
          item
            Format = ',0;(,0)'
            Kind = skSum
            Column = tvRemakeDoorDoorReceiving_TotalQty
          end
          item
            Format = ',0;(,0)'
            Kind = skSum
            Column = tvRemakeDoorDoorBoring_TotalQty
          end
          item
            Format = ',0;(,0)'
            Kind = skSum
            Column = tvRemakeDoorDoorSanding_TotalQty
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
        OnColumnHeaderClick = tvRemakeDoorColumnHeaderClick
        object tvRemakeDoorID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soAscending
          Width = 50
        end
        object tvRemakeDoorJobID: TcxGridDBColumn
          DataBinding.FieldName = 'JobID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          VisibleForCustomization = False
          Width = 50
        end
        object tvRemakeDoorStyle: TcxGridDBColumn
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
          Properties.ListSource = dmDoorOrderReport.dsDSpecs
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvRemakeDoorDoorConstruction_Type: TcxGridDBColumn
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
          Properties.ListSource = dmDoorOrderReport.dsCabCon
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvRemakeDoorWood: TcxGridDBColumn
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
          Properties.ListSource = dmDoorOrderReport.dsWoodLookup
          Properties.OnValidate = gvDoorOrderingFinishWoodPropertiesValidate
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvRemakeDoorFinish_Type: TcxGridDBColumn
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
          Properties.ListSource = dmDoorOrderReport.dsFinishTypeLookup
          Properties.OnValidate = gvDoorOrderingFinishFinish_TypePropertiesValidate
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvRemakeDoorFinish_Color: TcxGridDBColumn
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
          Properties.ListSource = dmDoorOrderReport.dsFinishColorLookup
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvRemakeDoorDoorConstruction: TcxGridDBColumn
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
        object tvRemakeDoorDrawerType: TcxGridDBColumn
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
        object tvRemakeDoorDoorReceiving_TotalQty: TcxGridDBColumn
          Caption = 'Doors'
          DataBinding.FieldName = 'Doors_TotalQty'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          OnGetDisplayText = tvRemakeDoorDoorReceiving_TotalQtyGetDisplayText
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvRemakeDoorDoorBoring_TotalQty: TcxGridDBColumn
          Caption = 'Drawers'
          DataBinding.FieldName = 'DrawerFaces_TotalQty'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          OnGetDisplayText = tvRemakeDoorDoorBoring_TotalQtyGetDisplayText
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvRemakeDoorDoorSanding_TotalQty: TcxGridDBColumn
          Caption = 'PullOuts'
          DataBinding.FieldName = 'PullOuts_TotalQty'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          OnGetDisplayText = tvRemakeDoorDoorSanding_TotalQtyGetDisplayText
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvRemakeDoorDDP: TcxGridDBColumn
          Caption = 'DDP Total Qty'
          DataBinding.FieldName = 'DoorDept_TotalQty'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          OnGetDataText = tvRemakeDoorDDPGetDataText
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvRemakeDoorDoor_PONum: TcxGridDBColumn
          Caption = 'PO #'
          DataBinding.FieldName = 'Door_PONum'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 60
        end
        object tvRemakeDoorDoor_Ordered_Date: TcxGridDBColumn
          Caption = 'Door Ordered Date'
          DataBinding.FieldName = 'Door_Ordered_Date'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ShowTime = False
          Properties.OnValidate = tvRemakeDoorDoor_Ordered_DatePropertiesValidate
          HeaderAlignmentHorz = taCenter
          Width = 60
        end
        object tvRemakeDoorDoor_Scheduled_Date: TcxGridDBColumn
          Caption = 'Door Expected Date'
          DataBinding.FieldName = 'Door_Scheduled_Date'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ShowTime = False
          Properties.OnValidate = tvRemakeDoorDoor_Scheduled_DatePropertiesValidate
          HeaderAlignmentHorz = taCenter
          Width = 60
        end
        object tvRemakeDoorDoor_Received_Date: TcxGridDBColumn
          Caption = 'Door Received Date'
          DataBinding.FieldName = 'Door_Received_Date'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ShowTime = False
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvRemakeDoorDoor_Vendor: TcxGridDBColumn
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
          Width = 65
        end
        object tvRemakeDoorRemake: TcxGridDBColumn
          DataBinding.FieldName = 'Remake'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvRemakeDoorRemake_OriginalPO: TcxGridDBColumn
          Caption = 'Original PO#'
          DataBinding.FieldName = 'Remake_OriginalPO'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 60
        end
        object tvRemakeDoorRemake_Reason: TcxGridDBColumn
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
          Width = 140
        end
        object tvRemakeDoorRemake_Resp_Company: TcxGridDBColumn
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
        object tvRemakeDoorRemake_Resp_Dept: TcxGridDBColumn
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
          Properties.ListSource = dmDoorOrderReport.dsErrorSubDept
          Properties.OnValidate = tvRemakeDoorRemake_Resp_DeptPropertiesValidate
          HeaderAlignmentHorz = taCenter
          Width = 120
        end
        object tvRemakeDoorRemake_Identified_During: TcxGridDBColumn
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
          Properties.ListSource = dmDoorOrderReport.dsErrorStep
          Properties.OnValidate = tvRemakeDoorRemake_Identified_DuringPropertiesValidate
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvRemakeDoorLoggedInBy: TcxGridDBColumn
          DataBinding.FieldName = 'LoggedInBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvRemakeDoorLoggedInDate: TcxGridDBColumn
          DataBinding.FieldName = 'LoggedInDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvRemakeDoorRemake_CabNum: TcxGridDBColumn
          Caption = 'Cab #'
          DataBinding.FieldName = 'Remake_CabNum'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvRemakeDoorRemake_WO: TcxGridDBColumn
          Caption = 'WO #'
          DataBinding.FieldName = 'Remake_WO'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvRemakeDoorDoor_Confirmed_Box: TcxGridDBColumn
          Caption = 'Order Confirmed'
          DataBinding.FieldName = 'Door_Confirmed_Box'
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.NullStyle = nssUnchecked
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvRemakeDoorDoor_Received_Box: TcxGridDBColumn
          Caption = 'Order Received'
          DataBinding.FieldName = 'Door_Received_Box'
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.NullStyle = nssUnchecked
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
      end
      object lvRemakeDoor: TcxGridLevel
        GridView = tvRemakeDoor
      end
    end
  end
  object JvCaptionPanel3: TJvCaptionPanel [2]
    Left = 0
    Top = 425
    Width = 1052
    Height = 239
    Align = alClient
    AutoDrag = False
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
    Resizable = False
    TabOrder = 2
    ExplicitWidth = 658
    ExplicitHeight = 358
    object grdDovetail: TcxGrid
      Left = 1
      Top = 24
      Width = 1044
      Height = 208
      Align = alClient
      TabOrder = 0
      LookAndFeel.ScrollbarMode = sbmClassic
      ExplicitWidth = 650
      ExplicitHeight = 327
      object tvRemakeDovetail: TcxGridDBTableView
        OnKeyDown = tvRemakeDovetailKeyDown
        OnMouseDown = tvRemakeDovetailMouseDown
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
        OnCanFocusRecord = tvRemakeDovetailCanFocusRecord
        OnEditing = tvRemakeDovetailEditing
        OnEditKeyDown = tvRemakeDovetailEditKeyDown
        DataController.DataSource = dmDoorOrderReport.dsDovetailRemake
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoSortByDisplayText, dcoFocusTopRowAfterSorting]
        DataController.Summary.FooterSummaryItems = <
          item
            Kind = skCount
            Column = tvRemakeDovetailDovetails_Material
          end
          item
            Format = ',0;(,0)'
            Kind = skSum
            Column = tvRemakeDovetailDovetails_TotalQty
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
        OnColumnHeaderClick = tvRemakeDovetailColumnHeaderClick
        object tvRemakeDovetailDovetails_ID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soAscending
          Width = 50
        end
        object tvRemakeDovetailDovetails_JobID: TcxGridDBColumn
          DataBinding.FieldName = 'JobID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvRemakeDovetailDovetails_Style: TcxGridDBColumn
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
          Properties.ListSource = dmDoorOrderReport.dsDRWStyle
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvRemakeDovetailDovetails_Material: TcxGridDBColumn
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
          Width = 100
        end
        object tvRemakeDovetailDovetails_FinishType: TcxGridDBColumn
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
        object tvRemakeDovetailDovetails_Notching: TcxGridDBColumn
          Caption = 'Notching for Drawer Guides'
          DataBinding.FieldName = 'Dovetails_Notching'
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.Alignment = taCenter
          Properties.NullStyle = nssUnchecked
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvRemakeDovetailDovetails_TopEdge: TcxGridDBColumn
          Caption = 'Flush Sides'
          DataBinding.FieldName = 'Dovetails_TopEdge'
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.Alignment = taCenter
          Properties.NullStyle = nssUnchecked
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvRemakeDovetailDovetails_TotalQty: TcxGridDBColumn
          Caption = 'Dovetail Total Qty'
          DataBinding.FieldName = 'Dovetails_TotalQty'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvRemakeDovetailDovetails_PONum: TcxGridDBColumn
          Caption = 'PO #'
          DataBinding.FieldName = 'Door_PONum'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvRemakeDovetailDovetails_OrderedDate: TcxGridDBColumn
          Caption = 'Dovetail Ordered Date'
          DataBinding.FieldName = 'Door_Ordered_Date'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ShowTime = False
          Properties.OnValidate = tvRemakeDovetailDovetails_OrderedDatePropertiesValidate
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvRemakeDovetailDovetails_ExpectedDate: TcxGridDBColumn
          Caption = 'Dovetail Expected Date'
          DataBinding.FieldName = 'Door_Scheduled_Date'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ShowTime = False
          Properties.OnValidate = tvRemakeDovetailDovetails_ExpectedDatePropertiesValidate
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvRemakeDovetailDovetails_LoggedInBy: TcxGridDBColumn
          DataBinding.FieldName = 'LoggedInBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvRemakeDovetailDovetails_LoggedInDate: TcxGridDBColumn
          DataBinding.FieldName = 'LoggedInDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvRemakeDovetailDovetails_Vendor: TcxGridDBColumn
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
          Width = 65
        end
        object tvRemakeDovetailRemake_Reason: TcxGridDBColumn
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
          Width = 150
        end
        object tvRemakeDovetailRemake_OriginalPO: TcxGridDBColumn
          Caption = 'Original PO#'
          DataBinding.FieldName = 'Remake_OriginalPO'
          PropertiesClassName = 'TcxTextEditProperties'
          HeaderAlignmentHorz = taCenter
          Width = 60
        end
        object tvRemakeDovetailRemake_Resp_Company: TcxGridDBColumn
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
        object tvRemakeDovetailRemake_Resp_Dept: TcxGridDBColumn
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
        object tvRemakeDovetailRemake_Identified_During: TcxGridDBColumn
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
        object tvRemakeDovetailRemake_CabNum: TcxGridDBColumn
          Caption = 'Cab #'
          DataBinding.FieldName = 'Remake_CabNum'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvRemakeDovetailRemake_WO: TcxGridDBColumn
          Caption = 'WO #'
          DataBinding.FieldName = 'Remake_WO'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvRemakeDovetailRemake: TcxGridDBColumn
          DataBinding.FieldName = 'Remake'
          Visible = False
        end
        object tvRemakeDovetailDoor_Confirmed_Box: TcxGridDBColumn
          Caption = 'Order Confirmed'
          DataBinding.FieldName = 'Door_Confirmed_Box'
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.NullStyle = nssUnchecked
          Properties.OnValidate = tvRemakeDovetailDoor_Confirmed_BoxPropertiesValidate
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvRemakeDovetailDoor_Received_Box: TcxGridDBColumn
          Caption = 'Order Received'
          DataBinding.FieldName = 'Door_Received_Box'
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.NullStyle = nssUnchecked
          Properties.OnValidate = tvRemakeDovetailDoor_Received_BoxPropertiesValidate
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
      end
      object lvRemakeDovetail: TcxGridLevel
        GridView = tvRemakeDovetail
      end
    end
  end
  object pnlToolBar: TPanel [3]
    Left = 0
    Top = 0
    Width = 1052
    Height = 41
    Align = alTop
    TabOrder = 3
    ExplicitWidth = 658
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 227
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Color = clBackground
      Images = dmDoorOrderReport.imgList
      ParentColor = False
      TabOrder = 0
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
    end
    object edConstructionType: TcxDBTextEdit
      Left = 365
      Top = 13
      DataBinding.DataField = 'Construction_Type'
      DataBinding.DataSource = dmDoorOrderReport.dsDoorReordering
      Enabled = False
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 236
    end
    object cxLabel1: TcxLabel
      Left = 267
      Top = 14
      Caption = 'Construction Type'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 2
      AnchorX = 359
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 610
    Top = 12
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 640
    Top = 12
  end
  inherited tmrCheckUpdate: TTimer
    Left = 670
    Top = 12
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 700
    Top = 12
  end
end

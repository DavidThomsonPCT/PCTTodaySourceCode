object frmMaintRequestHistory: TfrmMaintRequestHistory
  Left = 2114
  Top = 66
  Caption = 'Request History '
  ClientHeight = 811
  ClientWidth = 1777
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnShow = FormShow
  TextHeight = 15
  object pnlEquipment: TJvCaptionPanel
    Left = 0
    Top = 39
    Width = 1777
    Height = 240
    Align = alTop
    Buttons = []
    Caption = 'Equipment Information'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    ExplicitWidth = 1773
    object Label3: TLabel
      Left = 555
      Top = 28
      Width = 46
      Height = 15
      Caption = 'Location'
    end
    object Label4: TLabel
      Left = 236
      Top = 28
      Width = 93
      Height = 15
      Caption = 'Equipment Name'
    end
    object lblVendor: TLabel
      Left = 852
      Top = 28
      Width = 37
      Height = 15
      Caption = 'Vendor'
    end
    object Label2: TLabel
      Left = 295
      Top = 55
      Width = 34
      Height = 15
      Caption = 'Model'
    end
    object Label5: TLabel
      Left = 301
      Top = 86
      Width = 28
      Height = 15
      Caption = 'Serial'
    end
    object Label6: TLabel
      Left = 552
      Top = 57
      Width = 49
      Height = 15
      Caption = 'Asset Tag'
    end
    object Label7: TLabel
      Left = 569
      Top = 86
      Width = 32
      Height = 15
      Caption = 'Status'
    end
    object lblAddress: TLabel
      Left = 847
      Top = 57
      Width = 42
      Height = 15
      Caption = 'Address'
    end
    object lblPhone: TLabel
      Left = 855
      Top = 86
      Width = 34
      Height = 15
      Caption = 'Phone'
    end
    object lblEMail: TLabel
      Left = 860
      Top = 115
      Width = 29
      Height = 15
      Caption = 'Email'
    end
    object lblWebsite: TLabel
      Left = 847
      Top = 144
      Width = 42
      Height = 15
      Caption = 'Website'
      Color = clBtnFace
      ParentColor = False
    end
    object imgProduct: TcxImage
      Left = 8
      Top = 25
      TabOrder = 11
      Height = 200
      Width = 200
    end
    object ebtModel: TcxDBTextEdit
      Left = 335
      Top = 54
      DataBinding.DataField = 'ModelNum'
      DataBinding.DataSource = dsMaintenance
      Properties.Alignment.Horz = taCenter
      TabOrder = 1
      Width = 200
    end
    object ebtSerial: TcxDBTextEdit
      Left = 335
      Top = 83
      DataBinding.DataField = 'SerialNum'
      DataBinding.DataSource = dsMaintenance
      Properties.Alignment.Horz = taCenter
      TabOrder = 2
      Width = 200
    end
    object edtAssetTag: TcxDBTextEdit
      Left = 607
      Top = 54
      DataBinding.DataField = 'AssetTag'
      DataBinding.DataSource = dsMaintenance
      Properties.Alignment.Horz = taCenter
      TabOrder = 4
      Width = 200
    end
    object cbStatus: TcxDBComboBox
      Left = 607
      Top = 83
      DataBinding.DataField = 'Status'
      DataBinding.DataSource = dsMaintenance
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.Items.Strings = (
        'In Production'
        'Needs Service'
        'Out of Service'
        'Terminated')
      Style.Color = clWindow
      TabOrder = 5
      Width = 200
    end
    object edtVendor: TcxDBTextEdit
      Left = 895
      Top = 25
      DataBinding.DataField = 'Vendor'
      DataBinding.DataSource = dsMaintenance
      Properties.Alignment.Horz = taCenter
      TabOrder = 6
      Width = 200
    end
    object edtVendorAddress: TcxDBTextEdit
      Left = 895
      Top = 54
      DataBinding.DataField = 'Vendor_Address'
      DataBinding.DataSource = dsMaintenance
      Properties.Alignment.Horz = taCenter
      TabOrder = 7
      Width = 200
    end
    object edtVendorPhone: TcxDBTextEdit
      Left = 895
      Top = 83
      DataBinding.DataField = 'Vendor_Phone'
      DataBinding.DataSource = dsMaintenance
      Properties.Alignment.Horz = taCenter
      TabOrder = 8
      Width = 200
    end
    object edtVendorEmail: TcxDBHyperLinkEdit
      Left = 895
      Top = 112
      DataBinding.DataField = 'Vendor_Email'
      DataBinding.DataSource = dsMaintenance
      Properties.Alignment.Horz = taCenter
      Properties.SingleClick = True
      Properties.Prefix = 'Mailto:'
      TabOrder = 9
      Width = 200
    end
    object edtVendorWebsite: TcxDBHyperLinkEdit
      Left = 895
      Top = 141
      DataBinding.DataField = 'Vendor_Website'
      DataBinding.DataSource = dsMaintenance
      Properties.Alignment.Horz = taCenter
      Properties.SingleClick = True
      Properties.Prefix = 'https://'
      TabOrder = 10
      Width = 200
    end
    object cbDept: TcxDBLookupComboBox
      Left = 607
      Top = 25
      DataBinding.DataField = 'Dept'
      DataBinding.DataSource = dsMaintenance
      Properties.Alignment.Horz = taCenter
      Properties.KeyFieldNames = 'Dept'
      Properties.ListColumns = <
        item
          FieldName = 'Dept'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsDept
      TabOrder = 3
      Width = 200
    end
    object edtName: TcxDBTextEdit
      Left = 335
      Top = 25
      DataBinding.DataField = 'Name'
      DataBinding.DataSource = dsMaintenance
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 200
    end
  end
  object pnlHistory: TJvCaptionPanel
    Left = 0
    Top = 279
    Width = 545
    Height = 532
    Align = alLeft
    Buttons = []
    Caption = 'Request History'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    ExplicitHeight = 531
    object grdHistory: TcxGrid
      Left = 1
      Top = 63
      Width = 537
      Height = 462
      Align = alClient
      TabOrder = 0
      LookAndFeel.ScrollbarMode = sbmClassic
      ExplicitHeight = 461
      object tvHistory: TcxGridDBTableView
        OnDblClick = tvHistoryDblClick
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = dsHistory
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoSortByDisplayText, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Format = '0.00 Hrs'
            Kind = skSum
            Position = spFooter
            Column = tvHistoryTotalTime
          end
          item
            Format = ',0'
            Kind = skCount
            Position = spFooter
            Column = tvHistoryRequestedDate
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = '0.00 Hrs'
            Kind = skSum
            Column = tvHistoryTotalTime
          end
          item
            Format = ',0'
            Kind = skCount
            Column = tvHistoryRequestedDate
          end>
        DataController.Summary.SummaryGroups = <>
        NewItemRow.InfoText = 'Click here to add new Comments'
        OptionsBehavior.FocusCellOnTab = True
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Deleting = False
        OptionsData.Editing = False
        OptionsData.Inserting = False
        OptionsView.CellEndEllipsis = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.HeaderAutoHeight = True
        OptionsView.Indicator = True
        Styles.ContentOdd = dmMaintenance.styOddRow
        object tvHistoryID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvHistoryEquipID: TcxGridDBColumn
          Caption = 'Equip ID'
          DataBinding.FieldName = 'EquipID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvHistoryRequestID: TcxGridDBColumn
          Caption = 'Request ID'
          DataBinding.FieldName = 'RequestID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvHistoryDept: TcxGridDBColumn
          Caption = 'Department'
          DataBinding.FieldName = 'Dept'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 120
        end
        object tvHistoryEquipment: TcxGridDBColumn
          DataBinding.FieldName = 'Equipment'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 300
        end
        object tvHistoryStage: TcxGridDBColumn
          DataBinding.FieldName = 'Stage'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          GroupIndex = 0
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvHistoryRequestedBy: TcxGridDBColumn
          Caption = 'Requested By'
          DataBinding.FieldName = 'RequestedBy'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvHistoryRequestedDate: TcxGridDBColumn
          Caption = 'Requested Date'
          DataBinding.FieldName = 'RequestedDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvHistoryComments: TcxGridDBColumn
          DataBinding.FieldName = 'Comments'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxBlobEditProperties'
          Properties.BlobEditKind = bekMemo
          Properties.BlobPaintStyle = bpsText
          HeaderAlignmentHorz = taCenter
          Width = 265
        end
        object tvHistoryStageDate: TcxGridDBColumn
          Caption = 'Stage Date'
          DataBinding.FieldName = 'StageDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvHistoryTotalTime: TcxGridDBColumn
          Caption = 'Total Time (hrs)'
          DataBinding.FieldName = 'TotalTime'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = '0.00;(0.00)'
          OnGetDisplayText = tvHistoryTotalTimeGetDisplayText
          HeaderAlignmentHorz = taCenter
          Width = 60
        end
      end
      object lvHostory: TcxGridLevel
        GridView = tvHistory
      end
    end
    object tbHistory: TToolBar
      Left = 1
      Top = 24
      Width = 537
      Height = 39
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'tbHistory'
      Images = dmMaintenance.imgList
      TabOrder = 1
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        Style = tbsSeparator
      end
      object btnNewRequest: TToolButton
        Left = 8
        Top = 0
        Hint = 'Add New Request..'
        Caption = 'New Request'
        ImageIndex = 15
        ParentShowHint = False
        ShowHint = True
        OnClick = btnNewRequestClick
      end
      object ToolButton3: TToolButton
        Left = 47
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object PCTCollapseAll1: TPCTCollapseAll
        Left = 55
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'PCTCollapseAll1'
        ImageIndex = 7
        ParentShowHint = False
        ShowHint = True
        GridLink = grdHistory
      end
      object PCTExpandAll1: TPCTExpandAll
        Left = 94
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'PCTExpandAll1'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        GridLink = grdHistory
      end
      object ToolButton2: TToolButton
        Left = 133
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 0
        Style = tbsSeparator
      end
    end
  end
  object ToolBar2: TToolBar
    Left = 0
    Top = 0
    Width = 1777
    Height = 39
    ButtonHeight = 38
    ButtonWidth = 39
    Caption = 'ToolBar1'
    Color = clBtnFace
    Images = dmMaintenance.imgList
    ParentColor = False
    TabOrder = 3
    ExplicitWidth = 1773
    object ToolButton4: TToolButton
      Left = 0
      Top = 0
      Width = 8
      Caption = 'ToolButton1'
      Style = tbsSeparator
    end
    object btnMainPost: TToolButton
      Left = 8
      Top = 0
      Action = acMainSave
    end
    object btnMainCancel: TToolButton
      Left = 47
      Top = 0
      Action = acMainCancel
    end
    object ToolButton7: TToolButton
      Left = 86
      Top = 0
      Width = 8
      Caption = 'ToolButton7'
      ImageIndex = 1
      Style = tbsSeparator
    end
  end
  object pnlParts: TJvCaptionPanel
    Left = 1090
    Top = 279
    Width = 687
    Height = 532
    Align = alClient
    Buttons = []
    Caption = 'Parts Index'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    ExplicitWidth = 683
    ExplicitHeight = 531
    object grdParts: TcxGrid
      Left = 1
      Top = 62
      Width = 679
      Height = 463
      Align = alClient
      TabOrder = 0
      LookAndFeel.ScrollbarMode = sbmClassic
      ExplicitWidth = 675
      ExplicitHeight = 462
      object tvParts: TcxGridDBTableView
        OnKeyDown = tvPartsKeyDown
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
        OnCanFocusRecord = tvPartsCanFocusRecord
        OnEditing = tvPartsEditing
        OnEditKeyDown = tvPartsEditKeyDown
        DataController.DataSource = dsParts
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoSortByDisplayText, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        Filtering.ColumnFilteredItemsList = True
        NewItemRow.InfoText = 'Click here to add a new part'
        NewItemRow.Visible = True
        OptionsBehavior.FocusCellOnTab = True
        OptionsBehavior.GoToNextCellOnEnter = True
        OptionsBehavior.ExpandMasterRowOnDblClick = False
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Deleting = False
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.HeaderAutoHeight = True
        OptionsView.Indicator = True
        Styles.ContentOdd = dmMaintenance.styOddRow
        OnColumnHeaderClick = tvPartsColumnHeaderClick
        OnCustomDrawColumnHeader = tvPartsCustomDrawColumnHeader
        object tvPartsID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvPartsEquipment_ID: TcxGridDBColumn
          Caption = 'Equipment ID'
          DataBinding.FieldName = 'Equipment_ID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvPartsPart_Name: TcxGridDBColumn
          Caption = 'Part Name'
          DataBinding.FieldName = 'Part_Name'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvPartsPart_Number: TcxGridDBColumn
          Caption = 'Part Number'
          DataBinding.FieldName = 'Part_Number'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvPartsPart_Price: TcxGridDBColumn
          Caption = 'Price'
          DataBinding.FieldName = 'Part_Price'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 60
        end
        object tvPartsStock: TcxGridDBColumn
          DataBinding.FieldName = 'Stock'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 60
        end
        object tvPartsVendor_Name: TcxGridDBColumn
          Caption = 'Vendor'
          DataBinding.FieldName = 'Vendor_Name'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvPartsVendor_Number: TcxGridDBColumn
          Caption = 'Vendor Phone'
          DataBinding.FieldName = 'Vendor_Phone'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvPartsVendor_Address: TcxGridDBColumn
          Caption = 'Vendor Address'
          DataBinding.FieldName = 'Vendor_Address'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 85
        end
        object tvPartsManufacturer: TcxGridDBColumn
          DataBinding.FieldName = 'Manufacturer'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 85
        end
        object tvPartsNotes: TcxGridDBColumn
          DataBinding.FieldName = 'Notes'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxMemoProperties'
          HeaderAlignmentHorz = taCenter
          Width = 204
        end
        object tvPartsLoggedInBy: TcxGridDBColumn
          Caption = 'Logged In By'
          DataBinding.FieldName = 'LoggedInBy'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 60
        end
        object tvPartsLoggedInDate: TcxGridDBColumn
          Caption = 'Logged In Date'
          DataBinding.FieldName = 'LoggedInDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 60
        end
      end
      object lvParts: TcxGridLevel
        GridView = tvParts
      end
    end
    object tbParts: TToolBar
      Left = 1
      Top = 24
      Width = 679
      Height = 38
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmMaintenance.imgList
      TabOrder = 1
      ExplicitWidth = 675
      object ToolButton6: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'ToolButton6'
        Style = tbsSeparator
      end
      object btnPartsPost: TToolButton
        Left = 8
        Top = 0
        Action = acPartsSave
      end
      object btnPartsCancel: TToolButton
        Left = 47
        Top = 0
        Action = acPartsCancel
      end
      object ToolButton8: TToolButton
        Left = 86
        Top = 0
        Width = 8
        Caption = 'ToolButton8'
        ImageIndex = 13
        Style = tbsSeparator
      end
    end
  end
  object pnlSchedule: TJvCaptionPanel
    Left = 545
    Top = 279
    Width = 545
    Height = 532
    Align = alLeft
    Buttons = []
    Caption = 'Preventative Maintenance'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 4
    ExplicitHeight = 531
    object tbSchedule: TToolBar
      Left = 1
      Top = 24
      Width = 537
      Height = 38
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmMaintenance.imgList
      TabOrder = 0
      object ToolButton5: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'ToolButton6'
        Style = tbsSeparator
      end
      object btnNewSchedule: TToolButton
        Left = 8
        Top = 0
        Caption = 'New Preventative Maintenance'
        ImageIndex = 15
        OnClick = btnNewScheduleClick
      end
      object ToolButton13: TToolButton
        Left = 47
        Top = 0
        Width = 8
        Caption = 'ToolButton13'
        ImageIndex = 14
        Style = tbsSeparator
      end
      object btnCollapseAll: TPCTCollapseAll
        Left = 55
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'Collapse All'
        ImageIndex = 7
        ParentShowHint = False
        ShowHint = True
        GridLink = grdMaintenanceItems
      end
      object btnExpandAll: TPCTExpandAll
        Left = 94
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'Expand All'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        GridLink = grdMaintenanceItems
      end
      object ToolButton9: TToolButton
        Left = 133
        Top = 0
        Width = 8
        Caption = 'ToolButton9'
        ImageIndex = 9
        Style = tbsSeparator
      end
    end
    object grdMaintenanceItems: TcxGrid
      Left = 1
      Top = 62
      Width = 537
      Height = 463
      Align = alClient
      TabOrder = 1
      ExplicitHeight = 462
      object tvMaintenanceItems: TcxGridDBTableView
        OnDblClick = tvMaintenanceItemsDblClick
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = dsMaintenanceItems
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        NewItemRow.InfoText = 'Click here to add new Comments'
        OptionsBehavior.FocusCellOnTab = True
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Deleting = False
        OptionsData.Editing = False
        OptionsData.Inserting = False
        OptionsView.CellEndEllipsis = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.HeaderAutoHeight = True
        OptionsView.Indicator = True
        Styles.ContentOdd = dmMaintenance.styOddRow
        object tvMaintenanceItemsID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvMaintenanceItemsEquipmentID: TcxGridDBColumn
          Caption = 'Equip. ID'
          DataBinding.FieldName = 'EquipmentID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvMaintenanceItemsTask: TcxGridDBColumn
          Caption = 'Maintenance Item'
          DataBinding.FieldName = 'MaintenanceItem'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvMaintenanceItemsFrequency: TcxGridDBColumn
          DataBinding.FieldName = 'Frequency'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvMaintenanceItemsScheduledDate: TcxGridDBColumn
          Caption = 'Scheduled Date'
          DataBinding.FieldName = 'ScheduledDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 68
        end
        object tvMaintenanceItemsStartDate: TcxGridDBColumn
          Caption = 'Start Date'
          DataBinding.FieldName = 'StartDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 68
        end
        object tvMaintenanceItemsNextScheduledDate: TcxGridDBColumn
          Caption = 'Next Start Date'
          DataBinding.FieldName = 'NextScheduledDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 68
        end
        object tvMaintenanceItemsCompleteDate: TcxGridDBColumn
          Caption = 'Complete Date'
          DataBinding.FieldName = 'CompleteDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 68
        end
        object tvMaintenanceItemsCompleteBy: TcxGridDBColumn
          DataBinding.FieldName = 'CompleteBy'
          DataBinding.IsNullValueType = True
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvMaintenanceItemsTimeTaken: TcxGridDBColumn
          DataBinding.FieldName = 'TimeTaken'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0 Hrs'
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvMaintenanceItemsNotes: TcxGridDBColumn
          DataBinding.FieldName = 'Notes'
          PropertiesClassName = 'TcxTextEditProperties'
          HeaderAlignmentHorz = taCenter
          Width = 210
        end
        object tvMaintenanceItemsComments: TcxGridDBColumn
          DataBinding.FieldName = 'Comments'
          DataBinding.IsNullValueType = True
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
      end
      object lvMaintenanceItems: TcxGridLevel
        GridView = tvMaintenanceItems
      end
    end
  end
  object datMaintenance: TADODataSet
    Connection = dmMaintenance.conMPCS
    CursorType = ctStatic
    CommandText = 'SELECT * '#13#10'FROM Maintenance'#13#10'WHERE ID = :ID'
    Parameters = <
      item
        Name = 'ID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 18
        Size = 19
        Value = Null
      end>
    Left = 544
    Top = 167
  end
  object dsMaintenance: TDataSource
    DataSet = datMaintenance
    Left = 544
    Top = 223
  end
  object alEquipment: TActionList
    Images = dmMaintenance.imgList
    OnUpdate = alEquipmentUpdate
    Left = 200
    Top = 455
    object acMainSave: TAction
      Caption = 'Save'
      Hint = 'Save Changes'
      ImageIndex = 11
      OnExecute = acMainSaveExecute
    end
    object acMainCancel: TAction
      Caption = 'Cancel Changes'
      Hint = 'Cancel Changes'
      ImageIndex = 12
      OnExecute = acMainCancelExecute
    end
  end
  object qryHistory: TADODataSet
    Connection = dmMaintenance.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT * '#13#10'FROM Maintenance_Requests '#13#10'WHERE EquipID = :EquipID'
    Parameters = <
      item
        Name = 'EquipID'
        Attributes = [paNullable]
        DataType = ftInteger
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = 193
      end>
    Left = 1296
    Top = 95
  end
  object datParts: TADODataSet
    Connection = dmMaintenance.conMPCS
    OnNewRecord = datPartsNewRecord
    CommandText = 'SELECT * '#13#10'FROM Maintenance_PartsList '#13#10'WHERE Equipment_ID = :ID'
    Parameters = <
      item
        Name = 'ID'
        Attributes = [paSigned, paNullable]
        DataType = ftBCD
        Precision = 18
        Size = 19
        Value = Null
      end>
    Left = 1226
    Top = 95
  end
  object dsHistory: TDataSource
    DataSet = qryHistory
    Left = 1296
    Top = 151
  end
  object dsParts: TDataSource
    DataSet = datParts
    Left = 1226
    Top = 151
  end
  object alParts: TActionList
    Images = dmMaintenance.imgList
    OnUpdate = alPartsUpdate
    Left = 328
    Top = 175
    object acPartsSave: TAction
      Caption = 'Save'
      Hint = 'Save Changes'
      ImageIndex = 11
      OnExecute = acPartsSaveExecute
    end
    object acPartsCancel: TAction
      Caption = 'Cancel Changes'
      Hint = 'Cancel Changes'
      ImageIndex = 12
      OnExecute = acPartsCancelExecute
    end
  end
  object qryDept: TADODataSet
    Connection = dmMaintenance.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT Dept '#13#10'FROM Maintenance_Dept '#13#10'ORDER BY Dept'
    Parameters = <>
    Left = 1154
    Top = 95
  end
  object dsDept: TDataSource
    DataSet = qryDept
    Left = 1154
    Top = 151
  end
  object qryMaintenanceItems: TADODataSet
    Connection = dmMaintenance.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT MI.*'#13#10#9',(SELECT MAX(ScheduledDate) AS NextScheduledDate F' +
      'ROM Maintenance_Tasks WHERE MaintenanceItemID = MI.ID AND Comple' +
      'teDate IS NULL) AS NextScheduledDate'#13#10'FROM Maintenance_Items MI'#13 +
      #10'WHERE EquipmentID = :EquipmentID'
    Parameters = <
      item
        Name = 'EquipmentID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 44
      end>
    Left = 817
    Top = 447
  end
  object dsMaintenanceItems: TDataSource
    DataSet = qryMaintenanceItems
    Left = 817
    Top = 503
  end
end

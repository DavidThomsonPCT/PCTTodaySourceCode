object frmChangelogOpenClosed: TfrmChangelogOpenClosed
  Left = 2019
  Top = 263
  Caption = 'Contractor Open / Closed Change Log'
  ClientHeight = 754
  ClientWidth = 1081
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = True
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Splitter1: TSplitter
    Left = 0
    Top = 433
    Width = 1081
    Height = 3
    Cursor = crVSplit
    Align = alTop
    ExplicitWidth = 321
  end
  object ToolBar1: TToolBar
    Left = 0
    Top = 0
    Width = 1081
    Height = 41
    ButtonHeight = 41
    ButtonWidth = 41
    Caption = 'ToolBar1'
    Color = clBtnFace
    Images = dmLeads.imgLstNavButtons
    ParentColor = False
    ParentShowHint = False
    ShowHint = True
    TabOrder = 0
    object ToolButton1: TToolButton
      Left = 0
      Top = 0
      Width = 9
      Caption = 'ToolButton1'
      Style = tbsSeparator
    end
    object btnPost: TToolButton
      Left = 9
      Top = 0
      Action = acSave
      ParentShowHint = False
      ShowHint = True
    end
    object btnCancel: TToolButton
      Left = 50
      Top = 0
      Action = acCancel
      ParentShowHint = False
      ShowHint = True
    end
    object ToolButton3: TToolButton
      Left = 91
      Top = 0
      Width = 7
      Caption = 'ToolButton3'
      ImageIndex = 2
      Style = tbsSeparator
    end
  end
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 1081
    Height = 56
    Align = alTop
    Buttons = []
    Caption = 'Change Contractor Open / Closed Status'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object Label1: TLabel
      Left = 19
      Top = 27
      Width = 52
      Height = 13
      Alignment = taRightJustify
      Caption = 'Contractor'
    end
    object Label2: TLabel
      Left = 317
      Top = 27
      Width = 50
      Height = 13
      Alignment = taRightJustify
      Caption = 'Logged By'
    end
    object Label3: TLabel
      Left = 482
      Top = 27
      Width = 61
      Height = 13
      Alignment = taRightJustify
      Caption = 'Logged Date'
    end
    object edtContractor: TcxDBTextEdit
      Left = 77
      Top = 24
      DataBinding.DataField = 'Name'
      DataBinding.DataSource = dsContractor
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 212
    end
    object edtLoggedInBy: TcxDBTextEdit
      Left = 373
      Top = 24
      DataBinding.DataField = 'LoggedInBy'
      DataBinding.DataSource = dsContractor
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 100
    end
    object edtLogInDate: TcxDBDateEdit
      Left = 549
      Top = 24
      DataBinding.DataField = 'LogInDate'
      DataBinding.DataSource = dsContractor
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 100
    end
  end
  object pnlHistory: TJvCaptionPanel
    Left = 0
    Top = 97
    Width = 1081
    Height = 336
    Align = alTop
    Buttons = []
    Caption = 'Open / Closed History'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    object grdChangelog: TcxGrid
      Left = 1
      Top = 24
      Width = 1073
      Height = 305
      Align = alClient
      TabOrder = 0
      LookAndFeel.ScrollbarMode = sbmClassic
      object tvChangelog: TcxGridDBTableView
        OnKeyDown = tvChangelogKeyDown
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnCanFocusRecord = tvChangelogCanFocusRecord
        OnEditing = tvChangelogEditing
        OnEditKeyDown = tvChangelogEditKeyDown
        DataController.DataSource = dsChangelog
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoSortByDisplayText, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvChangelogLoggedBy
          end>
        DataController.Summary.SummaryGroups = <>
        Filtering.ColumnFilteredItemsList = True
        NewItemRow.InfoText = 'Click here to Change Open / Closed Status'
        NewItemRow.Visible = True
        OptionsBehavior.IncSearch = True
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsCustomize.ColumnsQuickCustomizationReordering = qcrEnabled
        OptionsData.Appending = True
        OptionsData.Deleting = False
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentEven = styOddRow
        OnColumnHeaderClick = tvChangelogColumnHeaderClick
        OnCustomDrawColumnHeader = tvChangelogCustomDrawColumnHeader
        object tvChangelogID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvChangelogContractorID: TcxGridDBColumn
          Caption = 'Contractor'
          DataBinding.FieldName = 'ContractorID'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'Name'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsContractor
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 228
        end
        object tvChangelogLoggedBy: TcxGridDBColumn
          Caption = 'Logged By'
          DataBinding.FieldName = 'LoggedBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvChangelogLoggedDate: TcxGridDBColumn
          Caption = 'Logged Date'
          DataBinding.FieldName = 'LoggedDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soDescending
          Width = 95
        end
        object tvChangelogOpenClosedID: TcxGridDBColumn
          Caption = 'Open/Closed Description'
          DataBinding.FieldName = 'OpenClosedID'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'Reason'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsOpenClosedDescription
          HeaderAlignmentHorz = taCenter
          Width = 216
        end
        object tvChangelogComments: TcxGridDBColumn
          DataBinding.FieldName = 'Comments'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 625
        end
      end
      object lvChangelog: TcxGridLevel
        GridView = tvChangelog
      end
    end
  end
  object pnlOldHistory: TJvCaptionPanel
    Left = 0
    Top = 436
    Width = 1081
    Height = 318
    Align = alClient
    Buttons = []
    Caption = 'Old Status / Stage History'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 3
    object grdHistory: TcxGrid
      Left = 1
      Top = 24
      Width = 1073
      Height = 287
      Align = alClient
      TabOrder = 0
      LookAndFeel.ScrollbarMode = sbmClassic
      object tvHistory: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnEditing = tvHistoryEditing
        DataController.DataSource = dsHistory
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoSortByDisplayText, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvHistoryLast_Edit_User
          end>
        DataController.Summary.SummaryGroups = <>
        Filtering.ColumnFilteredItemsList = True
        OptionsBehavior.IncSearch = True
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsCustomize.ColumnsQuickCustomizationReordering = qcrEnabled
        OptionsData.Appending = True
        OptionsData.Deleting = False
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.HeaderAutoHeight = True
        Styles.ContentEven = styOddRow
        object tvHistoryID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvHistoryLast_Edit_User: TcxGridDBColumn
          Caption = 'Logged In By'
          DataBinding.FieldName = 'Last_Edit_User'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = False
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvHistoryLast_Edit_Date: TcxGridDBColumn
          Caption = 'Logged In Date'
          DataBinding.FieldName = 'Last_Edit_Date'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = False
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soDescending
          Width = 95
        end
        object tvHistoryExternalID: TcxGridDBColumn
          DataBinding.FieldName = 'ExternalID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvHistoryStatusID: TcxGridDBColumn
          DataBinding.FieldName = 'StatusID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvHistoryStageID: TcxGridDBColumn
          Caption = 'StageID'
          DataBinding.FieldName = 'StatusDetailID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvHistoryOld_Status: TcxGridDBColumn
          Caption = 'Old Status'
          DataBinding.FieldName = 'Old_Status'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 120
        end
        object tvHistoryOld_Stage: TcxGridDBColumn
          Caption = 'Old Stage'
          DataBinding.FieldName = 'Old_Stage'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 80
        end
        object tvHistoryOld_Rep: TcxGridDBColumn
          Caption = 'PCT Old Sales Rep'
          DataBinding.FieldName = 'Old_Rep'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          VisibleForCustomization = False
          Width = 80
        end
        object tvHistoryNew_Status: TcxGridDBColumn
          Caption = 'New Status'
          DataBinding.FieldName = 'New_Status'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 145
        end
        object tvHistoryNew_Stage: TcxGridDBColumn
          Caption = 'New Stage'
          DataBinding.FieldName = 'New_Stage'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 145
        end
        object tvHistoryNew_Rep: TcxGridDBColumn
          Caption = 'PCT New Sales Rep'
          DataBinding.FieldName = 'New_Rep'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.KeyFieldNames = 'SalesRep'
          Properties.ListColumns = <
            item
              FieldName = 'SalesRep'
            end>
          Properties.ListSource = dmLeads.dsSalesReps
          Visible = False
          HeaderAlignmentHorz = taCenter
          VisibleForCustomization = False
          Width = 80
        end
        object tvHistoryPDS_Old_Rep: TcxGridDBColumn
          Caption = 'PDS Old Sales Rep'
          DataBinding.FieldName = 'PDS_Old_Rep'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          VisibleForCustomization = False
          Width = 80
        end
        object tvHistoryPDS_New_Rep: TcxGridDBColumn
          Caption = 'PDS New Sales Rep'
          DataBinding.FieldName = 'PDS_New_Rep'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'SalesRep'
          Properties.ListColumns = <
            item
              FieldName = 'SalesRep'
            end>
          Properties.ListSource = dmLeads.dsSalesReps
          Visible = False
          HeaderAlignmentHorz = taCenter
          VisibleForCustomization = False
          Width = 80
        end
        object tvHistoryComments: TcxGridDBColumn
          DataBinding.FieldName = 'Comments'
          PropertiesClassName = 'TcxTextEditProperties'
          HeaderAlignmentHorz = taCenter
          Width = 556
        end
      end
      object lvHistory: TcxGridLevel
        GridView = tvHistory
      end
    end
  end
  object cxStyleRepository1: TcxStyleRepository
    Left = 292
    Top = 205
    PixelsPerInch = 96
    object styOddRow: TcxStyle
      AssignedValues = [svColor]
      Color = clInfoBk
    end
  end
  object datChangelog: TADODataSet
    Connection = dmLeads.ConnMPCS
    CursorType = ctStatic
    BeforePost = datChangelogBeforePost
    AfterPost = datChangelogAfterPost
    OnNewRecord = datChangelogNewRecord
    CommandText = 
      'SELECT *'#13#10'FROM Changelog_OpenClosedReason'#13#10'WHERE ContractorID = ' +
      ':ContractorID'
    Parameters = <
      item
        Name = 'ContractorID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 9500
      end>
    Left = 32
    Top = 224
  end
  object dsChangelog: TDataSource
    DataSet = datChangelog
    Left = 32
    Top = 272
  end
  object qryContractor: TADODataSet
    Connection = dmLeads.ConnMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT ID, Name, LoggedInBy, LogInDate'#13#10'FROM Contractor'#13#10'WHERE I' +
      'D = :ContractorID'
    Parameters = <
      item
        Name = 'ContractorID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 18
        Size = 19
        Value = 95000000c
      end>
    Left = 424
    Top = 80
  end
  object dsContractor: TDataSource
    DataSet = qryContractor
    Left = 488
    Top = 80
  end
  object ActionList1: TActionList
    Images = dmLeads.imgLstNavButtons
    OnUpdate = ActionList1Update
    Left = 192
    Top = 240
    object acSave: TAction
      Caption = 'Save'
      Hint = 'Save Changes'
      ImageIndex = 19
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Caption = 'Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 18
      OnExecute = acCancelExecute
    end
  end
  object updContractorOpenClosed: TADOCommand
    CommandText = 
      'UPDATE Contractor SET OpenClosedID = :OpenClosedID'#13#10'WHERE ID = :' +
      'ContractorID'
    Connection = dmLeads.ConnMPCS
    Parameters = <
      item
        Name = 'OpenClosedID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end
      item
        Name = 'ContractorID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 18
        Size = 19
        Value = Null
      end>
    Left = 168
    Top = 304
  end
  object qryOpenClosedDescription: TADODataSet
    Connection = dmLeads.ConnMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT ID, Status, Description, Status+'#39' -  '#39'+Description AS Rea' +
      'son'#13#10'FROM ContractorOpenClosedReason'#13#10#13#10
    Parameters = <>
    Left = 392
    Top = 208
  end
  object dsOpenClosedDescription: TDataSource
    DataSet = qryOpenClosedDescription
    Left = 392
    Top = 264
  end
  object qryHistory: TADODataSet
    Connection = dmLeads.ConnMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT * '#13#10'FROM ContractorStatusStageHistory'#13#10'WHERE ExternalID =' +
      ' :ContractorID'
    Parameters = <
      item
        Name = 'ContractorID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 468
      end>
    Left = 208
    Top = 644
  end
  object dsHistory: TDataSource
    DataSet = qryHistory
    Left = 272
    Top = 644
  end
end

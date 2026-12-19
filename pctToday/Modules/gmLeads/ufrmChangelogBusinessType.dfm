object frmChangelogBusinessType: TfrmChangelogBusinessType
  Left = 2019
  Top = 263
  Caption = 'Business Type'
  ClientHeight = 485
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
    Caption = 'Business Type Changelog'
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
    Height = 388
    Align = alClient
    Buttons = []
    Caption = 'Business Type Changelog'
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
      Height = 357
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
        object tvChangelogBusinessTypeID: TcxGridDBColumn
          Caption = 'Description'
          DataBinding.FieldName = 'BusinessTypeID'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'Description'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsBusinessType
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
      'SELECT *'#13#10'FROM Changelog_BusinessType'#13#10'WHERE ContractorID = :Con' +
      'tractorID'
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
  object updContractorBusinessType: TADOCommand
    CommandText = 
      'UPDATE Contractor SET BusinesstypeID = :BusinessTypeID'#13#10'WHERE ID' +
      ' = :ContractorID'
    Connection = dmLeads.ConnMPCS
    Parameters = <
      item
        Name = 'BusinessTypeID'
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
  object qryBusinessType: TADODataSet
    Connection = dmLeads.ConnMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT *'#13#10'FROM BusinessType'#13#10#13#10
    Parameters = <>
    Left = 440
    Top = 200
  end
  object dsBusinessType: TDataSource
    DataSet = qryBusinessType
    Left = 440
    Top = 248
  end
end

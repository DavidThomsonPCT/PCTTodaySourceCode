object frmChangeLogLotPCO: TfrmChangeLogLotPCO
  Left = 0
  Top = 0
  Caption = 'Lot PCO Changelog'
  ClientHeight = 441
  ClientWidth = 657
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
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 657
    Height = 41
    Align = alTop
    TabOrder = 0
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 94
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmProdSchedule.imgList
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      object Separator1: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'Separator1'
        Style = tbsSeparator
      end
      object btnSave: TToolButton
        Left = 8
        Top = 0
        Action = acSave
      end
      object btnCancel: TToolButton
        Left = 47
        Top = 0
        Action = acCancel
      end
      object ToolButton1: TToolButton
        Left = 86
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 2
        Style = tbsSeparator
      end
    end
  end
  object grdChangeLog: TcxGrid
    Left = 0
    Top = 41
    Width = 657
    Height = 400
    Align = alClient
    TabOrder = 1
    object tvChangeLog: TcxGridDBTableView
      OnKeyDown = tvChangeLogKeyDown
      OnCanFocusRecord = tvChangeLogCanFocusRecord
      OnEditing = tvChangeLogEditing
      OnEditKeyDown = tvChangeLogEditKeyDown
      DataController.DataSource = dsChangeLog
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvChangeLogLoggedInDate
        end>
      NewItemRow.InfoText = 'Click here to change Lot PCO'
      NewItemRow.Visible = True
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupByBox = False
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmProjectPlansAmendments.styOddRow
      OnColumnHeaderClick = tvChangeLogColumnHeaderClick
      OnCustomDrawColumnHeader = tvChangeLogCustomDrawColumnHeader
      object tvChangeLogID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soDescending
        Width = 55
      end
      object tvChangeLogJobID: TcxGridDBColumn
        DataBinding.FieldName = 'JobID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvChangeLogLoggedInDate: TcxGridDBColumn
        Caption = 'Logged Date'
        DataBinding.FieldName = 'LoggedInDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvChangeLogLoggedInBy: TcxGridDBColumn
        Caption = 'Logged By'
        DataBinding.FieldName = 'LoggedInBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvChangeLogOldPCONumber: TcxGridDBColumn
        Caption = 'Old PCO'
        DataBinding.FieldName = 'OldPCONumber'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
      end
      object tvChangeLogPCOID: TcxGridDBColumn
        Caption = 'New PCO'
        DataBinding.FieldName = 'PCOID'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DropDownListStyle = lsFixedList
        Properties.KeyFieldNames = 'ID'
        Properties.ListColumns = <
          item
            FieldName = 'PCONumber'
          end>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsPCOs
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvChangeLogComments: TcxGridDBColumn
        DataBinding.FieldName = 'Comments'
        PropertiesClassName = 'TcxTextEditProperties'
        HeaderAlignmentHorz = taCenter
        Width = 350
      end
    end
    object lvChangeLog: TcxGridLevel
      GridView = tvChangeLog
    end
  end
  object alDB: TActionList
    Images = dmProdSchedule.imgList
    OnUpdate = alDBUpdate
    Left = 208
    object acSave: TAction
      Category = 'DBAction'
      Caption = '&Save'
      Hint = 'Save all changes made'
      ImageIndex = 11
      ShortCut = 16467
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Category = 'DBAction'
      Caption = '&Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 12
      ShortCut = 16474
      OnExecute = acCancelExecute
    end
  end
  object qryPCOs: TFDQuery
    Connection = dmPCOs.conMPCS
    SQL.Strings = (
      'SELECT ID, PCONumber, ProjectID '
      'FROM PCOs '
      'WHERE ProjectID = :ProjectID')
    Left = 344
    Top = 176
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsPCOs: TDataSource
    DataSet = qryPCOs
    Left = 376
    Top = 176
  end
  object datChangeLog: TFDQuery
    AfterPost = datChangeLogAfterPost
    OnNewRecord = datChangeLogNewRecord
    Connection = dmPCOs.conMPCS
    SQL.Strings = (
      'SELECT ID'
      #9',JobID'
      ' '#9',LAG(PCOID,1) OVER (ORDER BY ID) AS OldPCOID'
      #9',PCOID'
      #9',LoggedInDate'
      #9',LoggedInBy'
      #9',Comments'
      'FROM ChangeLog_LotPCO'
      'WHERE JobID = :JobID')
    Left = 120
    Top = 168
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object datChangeLogID: TFDAutoIncField
      FieldName = 'ID'
      Origin = 'ID'
      ProviderFlags = [pfInWhere, pfInKey]
    end
    object datChangeLogJobID: TIntegerField
      FieldName = 'JobID'
      Origin = 'JobID'
    end
    object datChangeLogOldPCOID: TIntegerField
      FieldName = 'OldPCOID'
      Origin = 'OldPCOID'
      ReadOnly = True
    end
    object datChangeLogPCOID: TIntegerField
      FieldName = 'PCOID'
      Origin = 'PCOID'
    end
    object datChangeLogLoggedInDate: TSQLTimeStampField
      FieldName = 'LoggedInDate'
      Origin = 'LoggedInDate'
    end
    object datChangeLogLoggedInBy: TWideStringField
      FieldName = 'LoggedInBy'
      Origin = 'LoggedInBy'
      Size = 50
    end
    object datChangeLogComments: TWideStringField
      FieldName = 'Comments'
      Origin = 'Comments'
      Size = 300
    end
    object datChangeLogOldPCONumber: TIntegerField
      FieldKind = fkLookup
      FieldName = 'OldPCONumber'
      LookupDataSet = qryPCOs
      LookupKeyFields = 'ID'
      LookupResultField = 'PCONumber'
      KeyFields = 'OldPCOID'
      Lookup = True
    end
  end
  object dsChangeLog: TDataSource
    DataSet = datChangeLog
    Left = 208
    Top = 176
  end
  object updPCProductionData: TFDCommand
    Connection = dmPCOs.conMPCS
    CommandText.Strings = (
      'UPDATE PCProductionData'#9
      #9'SET PCOID = :PCOID'
      #9#9',PCOLoggedDate = :PCOLoggedDate'
      #9#9',PCOLoggedBy = :PCOLoggedBy'
      'WHERE JobID = :JobID')
    ParamData = <
      item
        Name = 'PCOID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PCOLOGGEDDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PCOLOGGEDBY'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    Left = 104
    Top = 240
  end
end

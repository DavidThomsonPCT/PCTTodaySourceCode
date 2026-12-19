object frmMfgStartChangelog: TfrmMfgStartChangelog
  Left = 0
  Top = 0
  Caption = 'Mfg Start Changelog'
  ClientHeight = 410
  ClientWidth = 704
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 15
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 0
    Width = 704
    Height = 57
    Align = alTop
    AutoDrag = False
    Buttons = []
    Caption = 'Changelog Info'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    ExplicitWidth = 646
    object cxLabel1: TcxLabel
      Left = 24
      Top = 24
      Caption = 'Job #'
      TabOrder = 0
    end
    object edtJobNum: TcxDBTextEdit
      Left = 62
      Top = 23
      DataBinding.DataField = 'JobNum'
      DataBinding.DataSource = dsChangelog
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clDefault
      TabOrder = 1
      Width = 91
    end
  end
  object grdChangelog: TcxGrid
    Left = 0
    Top = 57
    Width = 704
    Height = 353
    Align = alClient
    TabOrder = 1
    ExplicitWidth = 646
    ExplicitHeight = 472
    object tvChangelog: TcxGridDBTableView
      DataController.DataSource = dsChangelog
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvChangelogLoggedDate
        end>
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupByBox = False
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmBalanceLoadJobs.styOddRow
      object tvChangelogID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvChangelogJobID: TcxGridDBColumn
        DataBinding.FieldName = 'JobID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvChangelogLoggedDate: TcxGridDBColumn
        Caption = 'Logged Date'
        DataBinding.FieldName = 'LoggedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soDescending
        Width = 91
      end
      object tvChangelogLoggedBy: TcxGridDBColumn
        Caption = 'Logged By'
        DataBinding.FieldName = 'LoggedBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvChangelogMfgStartDate: TcxGridDBColumn
        Caption = 'Mfg Start'
        DataBinding.FieldName = 'MfgStartDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ShowTime = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvChangelogNewMfgStartDate: TcxGridDBColumn
        Caption = 'New Mfg Start'
        DataBinding.FieldName = 'NewMfgStartDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ShowTime = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvChangelogNotes: TcxGridDBColumn
        DataBinding.FieldName = 'Notes'
        PropertiesClassName = 'TcxMemoProperties'
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Width = 281
      end
      object tvChangelogApproved: TcxGridDBColumn
        DataBinding.FieldName = 'Approved'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        HeaderAlignmentHorz = taCenter
        Width = 77
      end
    end
    object lvChangelog: TcxGridLevel
      GridView = tvChangelog
    end
  end
  object qryChangelog: TFDQuery
    Active = True
    Connection = dmBalanceLoadJobs.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9'CL.*'
      #9',JD.JobNum'
      'FROM Changelog_NewMfgStartDate CL'
      #9'INNER JOIN PCJobData JD ON JD.ID = CL.JobID'
      'WHERE CL.JobID = :JobID')
    Left = 88
    Top = 136
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 420773
      end>
  end
  object dsChangelog: TDataSource
    DataSet = qryChangelog
    Left = 120
    Top = 136
  end
end

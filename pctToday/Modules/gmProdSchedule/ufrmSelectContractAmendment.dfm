object frmSelectContractAmendment: TfrmSelectContractAmendment
  Left = 0
  Top = 0
  Caption = 'Select Contract Amendment'
  ClientHeight = 367
  ClientWidth = 532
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
  object pnlSelection: TJvCaptionPanel
    Left = 0
    Top = 0
    Width = 532
    Height = 65
    Align = alTop
    Buttons = []
    Caption = 'Amendment Selection'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    ExplicitWidth = 528
    object cxLabel1: TcxLabel
      Left = 16
      Top = 27
      Caption = 'Selected Amendment'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 134
    end
    object edtCode: TcxDBTextEdit
      Left = 140
      Top = 26
      DataBinding.DataField = 'Code'
      DataBinding.DataSource = dsChangeLog
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 93
    end
    object cxLabel2: TcxLabel
      Left = 390
      Top = 27
      Caption = 'Date'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 418
    end
    object cxLabel3: TcxLabel
      Left = 269
      Top = 27
      Caption = 'By'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 286
    end
    object edtLoggedBy: TcxDBTextEdit
      Left = 292
      Top = 26
      DataBinding.DataField = 'LoggedBy'
      DataBinding.DataSource = dsChangeLog
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      Width = 80
    end
    object edtLoggedDate: TcxDBDateEdit
      Left = 424
      Top = 26
      DataBinding.DataField = 'LoggedDate'
      DataBinding.DataSource = dsChangeLog
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 75
    end
  end
  object JvCaptionPanel2: TJvCaptionPanel
    Left = 0
    Top = 65
    Width = 532
    Height = 302
    Align = alClient
    Buttons = []
    Caption = 'Contract Amendments'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    ExplicitWidth = 528
    ExplicitHeight = 301
    object grdAmendments: TcxGrid
      Left = 1
      Top = 24
      Width = 524
      Height = 271
      Align = alClient
      TabOrder = 0
      ExplicitWidth = 520
      ExplicitHeight = 270
      object tvAmendments: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnCellClick = tvAmendmentsCellClick
        OnEditing = tvAmendmentsEditing
        DataController.DataSource = dsAmendments
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvAmendmentsCode
          end>
        DataController.Summary.SummaryGroups = <>
        Filtering.ColumnFilteredItemsList = True
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentEven = dmProdSchedule.styOddRow
        object tvAmendmentsID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvAmendmentsProjectID: TcxGridDBColumn
          DataBinding.FieldName = 'ProjectID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvAmendmentsCode: TcxGridDBColumn
          DataBinding.FieldName = 'Code'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 79
        end
        object tvAmendmentsComments: TcxGridDBColumn
          DataBinding.FieldName = 'Comments'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 250
        end
        object tvAmendmentsLoggedBy: TcxGridDBColumn
          Caption = 'Logged By'
          DataBinding.FieldName = 'LoggedBy'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvAmendmentsLoggedDate: TcxGridDBColumn
          Caption = 'Logged Date'
          DataBinding.FieldName = 'LoggedDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
      end
      object lvAmendments: TcxGridLevel
        GridView = tvAmendments
      end
    end
  end
  object datChangeLog: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    OnNewRecord = datChangeLogNewRecord
    CommandText = 
      'SELECT '#13#10#9'CL.ID'#13#10#9',CL.ContractAmendmentID'#13#10#9',CL.JobID'#13#10#9',CL.Proj' +
      'ectID'#13#10#9',CL.LoggedBy'#13#10#9',CL.LoggedDate'#13#10'FROM ChangeLog_ContractAm' +
      'endments CL'#13#10'WHERE CL.ID = 0'#13#10
    Parameters = <>
    Left = 320
    Top = 40
    object datChangeLogID: TAutoIncField
      FieldName = 'ID'
      ReadOnly = True
    end
    object datChangeLogContractAmendmentID: TIntegerField
      FieldName = 'ContractAmendmentID'
    end
    object datChangeLogJobID: TIntegerField
      FieldName = 'JobID'
    end
    object datChangeLogProjectID: TIntegerField
      FieldName = 'ProjectID'
    end
    object datChangeLogLoggedBy: TStringField
      FieldName = 'LoggedBy'
      Size = 50
    end
    object datChangeLogLoggedDate: TDateTimeField
      FieldName = 'LoggedDate'
    end
    object datChangeLogCode: TStringField
      FieldKind = fkLookup
      FieldName = 'Code'
      LookupDataSet = qryAmendments
      LookupKeyFields = 'ID'
      LookupResultField = 'Code'
      KeyFields = 'ContractAmendmentID'
      Lookup = True
    end
  end
  object qryAmendments: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT ID'#13#10#9',ProjectID'#13#10#9',Code'#13#10#9',Comments'#13#10#9',LoggedBy'#13#10#9',Logged' +
      'Date'#13#10'FROM ProjectContractAmendments'#13#10'WHERE ProjectID = :Project' +
      'ID'
    Parameters = <
      item
        Name = 'ProjectID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 6
      end>
    Left = 160
    Top = 169
  end
  object dsChangeLog: TDataSource
    DataSet = datChangeLog
    Left = 344
    Top = 40
  end
  object dsAmendments: TDataSource
    DataSet = qryAmendments
    Left = 192
    Top = 169
  end
end

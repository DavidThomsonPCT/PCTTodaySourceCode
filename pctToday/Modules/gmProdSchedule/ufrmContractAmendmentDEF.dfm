object frmContractAmendmentDEF: TfrmContractAmendmentDEF
  Left = 0
  Top = 0
  Caption = 'Contract Amendment DEF'
  ClientHeight = 441
  ClientWidth = 670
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
    Width = 670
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
      Images = dmProjectTimeline.ButtonImageList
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
  object pnlProject: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 670
    Height = 87
    Align = alTop
    Buttons = []
    Caption = 'Project'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object Label1: TLabel
      Left = 46
      Top = 28
      Width = 37
      Height = 15
      Alignment = taRightJustify
      Caption = 'Builder'
    end
    object Label2: TLabel
      Left = 11
      Top = 55
      Width = 72
      Height = 15
      Alignment = taRightJustify
      Caption = 'Project Name'
    end
    object Label3: TLabel
      Left = 348
      Top = 28
      Width = 64
      Height = 15
      Alignment = taRightJustify
      Caption = 'Project Type'
    end
    object Label4: TLabel
      Left = 523
      Top = 28
      Width = 32
      Height = 15
      Alignment = taRightJustify
      Caption = 'Status'
    end
    object Label5: TLabel
      Left = 386
      Top = 57
      Width = 24
      Height = 15
      Alignment = taRightJustify
      Caption = 'Date'
    end
    object Label6: TLabel
      Left = 542
      Top = 58
      Width = 13
      Height = 15
      Alignment = taRightJustify
      Caption = 'By'
    end
    object edtStatusLoggedDate: TcxDBDateEdit
      Left = 416
      Top = 54
      DataBinding.DataField = 'StatusLoggedDate'
      DataBinding.DataSource = dsProjectInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 92
    end
    object edtStatusLoggedBy: TcxDBTextEdit
      Left = 561
      Top = 55
      DataBinding.DataField = 'StatusLoggedBy'
      DataBinding.DataSource = dsProjectInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 90
    end
    object edtProjectType: TcxDBTextEdit
      Left = 418
      Top = 25
      DataBinding.DataField = 'ProjectType'
      DataBinding.DataSource = dsProjectInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 90
    end
    object edtStatus: TcxDBTextEdit
      Left = 561
      Top = 25
      DataBinding.DataField = 'Status'
      DataBinding.DataSource = dsProjectInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 90
    end
    object edtProjectName: TcxDBTextEdit
      Left = 89
      Top = 54
      DataBinding.DataField = 'ProjectName'
      DataBinding.DataSource = dsProjectInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      Width = 249
    end
    object edtBuilderName: TcxDBTextEdit
      Left = 89
      Top = 25
      DataBinding.DataField = 'BuilderName'
      DataBinding.DataSource = dsProjectInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 249
    end
  end
  object pnlContract: TJvCaptionPanel
    Left = 0
    Top = 128
    Width = 670
    Height = 313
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
    TabOrder = 2
    object grdContracts: TcxGrid
      Left = 1
      Top = 24
      Width = 662
      Height = 282
      Align = alClient
      TabOrder = 0
      object tvContracts: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnCanFocusRecord = tvContractsCanFocusRecord
        OnEditing = tvContractsEditing
        OnEditKeyDown = tvContractsEditKeyDown
        DataController.DataSource = dsContracts
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvContractsCode
          end>
        DataController.Summary.SummaryGroups = <>
        Filtering.ColumnFilteredItemsListShowFilteredItemsOnly = False
        NewItemRow.InfoText = 'Click here to add a new Contract Amendment'
        NewItemRow.Visible = True
        OptionsBehavior.CellHints = True
        OptionsBehavior.FocusCellOnTab = True
        OptionsBehavior.FocusFirstCellOnNewRecord = True
        OptionsBehavior.GoToNextCellOnEnter = True
        OptionsBehavior.FocusCellOnCycle = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmProjectTimeline.styOddRow
        OnColumnHeaderClick = tvContractsColumnHeaderClick
        OnCustomDrawColumnHeader = tvContractsCustomDrawColumnHeader
        object tvContractsID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Options.Focusing = False
          SortIndex = 0
          SortOrder = soDescending
          Width = 55
        end
        object tvContractsProjectID: TcxGridDBColumn
          Caption = 'Project ID'
          DataBinding.FieldName = 'ProjectID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Options.Focusing = False
          Width = 55
        end
        object tvContractsCode: TcxGridDBColumn
          Caption = 'Contract Amendment'
          DataBinding.FieldName = 'Code'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 106
        end
        object tvContractsComments: TcxGridDBColumn
          DataBinding.FieldName = 'Comments'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 361
        end
        object tvContractsLoggedBy: TcxGridDBColumn
          Caption = 'Logged By'
          DataBinding.FieldName = 'LoggedBy'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Options.Focusing = False
          Width = 89
        end
        object tvContractsLoggedDate: TcxGridDBColumn
          Caption = 'Logged Date'
          DataBinding.FieldName = 'LoggedDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Options.Focusing = False
          Width = 75
        end
      end
      object lvContracts: TcxGridLevel
        GridView = tvContracts
      end
    end
  end
  object alDB: TActionList
    Images = dmProjectTimeline.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 264
    Top = 48
    object acSave: TAction
      Category = 'DBAction'
      Caption = '&Save'
      Hint = 'Save all changes made'
      ImageIndex = 0
      ShortCut = 16467
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Category = 'DBAction'
      Caption = '&Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 1
      ShortCut = 16474
      OnExecute = acCancelExecute
    end
  end
  object dsContracts: TDataSource
    DataSet = datContracts
    Left = 424
    Top = 262
  end
  object dsProjectInfo: TDataSource
    DataSet = qryProjectInfo
    Left = 176
    Top = 200
  end
  object qryProjectInfo: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9'PP.*'#13#10#9',C.Name AS BuilderName'#13#10'FROM ProductProjects PP' +
      #13#10#9'LEFT OUTER JOIN  Contractor C ON C.ID = PP.BuilderID'#13#10'WHERE P' +
      'P.ID = :ProjectID'
    Parameters = <
      item
        Name = 'ProjectID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 18
      end>
    Left = 144
    Top = 200
  end
  object datContracts: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    OnNewRecord = datContractsNewRecord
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
        Value = Null
      end>
    Left = 344
    Top = 264
  end
end

inherited frmOptionChoices: TfrmOptionChoices
  Left = 2104
  Top = 53
  Caption = 'Option Choices'
  ClientHeight = 607
  ClientWidth = 900
  Position = poOwnerFormCenter
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 918
  ExplicitHeight = 648
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 588
    Width = 900
    ExplicitTop = 588
    ExplicitWidth = 900
  end
  object pnlToolBar: TPanel [1]
    Left = 0
    Top = 0
    Width = 900
    Height = 41
    Align = alTop
    TabOrder = 1
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 440
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmOptionChoices.ButtonImageList
      TabOrder = 0
      object ToolButton4: TToolButton
        Left = 0
        Top = 0
        Action = acSave
      end
      object ToolButton5: TToolButton
        Left = 39
        Top = 0
        Action = acCancel
      end
      object ToolButton6: TToolButton
        Left = 78
        Top = 0
        Width = 8
        Caption = 'ToolButton6'
        ImageIndex = 12
        Style = tbsSeparator
      end
      object btnRefreshGrid: TPCTRefreshButton
        Left = 86
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refresh Grid'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        GridLink = grdOptionsChoices
      end
      object btnResetGrid: TPCTResetGrid
        Left = 125
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'Reset Grid'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        GridLink = grdOptionsChoices
      end
      object ToolButton1: TToolButton
        Left = 164
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 5
        Style = tbsSeparator
      end
      object btnPrint: TPCTPrint
        Left = 172
        Top = 0
        Hint = 'Print'
        Caption = 'Print'
        ImageIndex = 7
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object btnPreview: TPCTPrintPreview
        Left = 211
        Top = 0
        Hint = 'Print Preview'
        Caption = 'Print Preview'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object btnPageSetup: TPCTPageSetup
        Left = 250
        Top = 0
        Hint = 'Page Setup'
        Caption = 'Page Setup'
        ImageIndex = 9
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object ToolButton3: TToolButton
        Left = 289
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 10
        Style = tbsSeparator
      end
      object btnCollapseAll: TPCTCollapseAll
        Left = 297
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'Collapse All'
        ImageIndex = 6
        ParentShowHint = False
        ShowHint = True
        GridLink = grdOptionsChoices
      end
      object btnExpandAll: TPCTExpandAll
        Left = 336
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'Expand All'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
        GridLink = grdOptionsChoices
      end
      object ToolButton2: TToolButton
        Left = 375
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 6
        Style = tbsSeparator
      end
      object btnExcel: TToolButton
        Left = 383
        Top = 0
        Caption = 'Export to Excel'
        ImageIndex = 11
        OnClick = btnExcelClick
      end
    end
    object btnWoodTypes: TButton
      Left = 440
      Top = 10
      Width = 80
      Height = 25
      Action = acWoodTypes
      TabOrder = 1
    end
    object btnFinishes: TButton
      Left = 536
      Top = 10
      Width = 80
      Height = 25
      Action = acFinishes
      TabOrder = 2
    end
    object btnDoorStyles: TButton
      Left = 632
      Top = 10
      Width = 80
      Height = 25
      Action = acDoorStyles
      TabOrder = 3
    end
    object Button1: TButton
      Left = 728
      Top = 10
      Width = 121
      Height = 25
      Action = acDoorStyles
      Caption = 'Wood Type / Finishes'
      TabOrder = 4
    end
  end
  object pnlOption: TJvCaptionPanel [2]
    Left = 0
    Top = 41
    Width = 900
    Height = 81
    Align = alTop
    AutoDrag = False
    Buttons = []
    Caption = 'Option'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    object Label1: TLabel
      Left = 33
      Top = 53
      Width = 60
      Height = 13
      Caption = 'Option Code'
      FocusControl = edtOptionCode
    end
    object Label2: TLabel
      Left = 248
      Top = 53
      Width = 88
      Height = 13
      Caption = 'Option Description'
      FocusControl = edtDescription
    end
    object Label3: TLabel
      Left = 13
      Top = 26
      Width = 80
      Height = 13
      Caption = 'Option Category'
      FocusControl = edtOptionCategory
    end
    object edtOptionCode: TcxDBTextEdit
      Left = 99
      Top = 50
      DataBinding.DataField = 'OptionCode'
      DataBinding.DataSource = dsOption
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 110
    end
    object edtDescription: TcxDBTextEdit
      Left = 342
      Top = 50
      DataBinding.DataField = 'Description'
      DataBinding.DataSource = dsOption
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 419
    end
    object edtOptionCategory: TcxDBTextEdit
      Left = 99
      Top = 23
      DataBinding.DataField = 'OptionCategory'
      DataBinding.DataSource = dsOption
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 200
    end
  end
  object pnlChoices: TJvCaptionPanel [3]
    Left = 0
    Top = 122
    Width = 900
    Height = 466
    Align = alClient
    AutoDrag = False
    Buttons = []
    Caption = 'Choices'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 3
    object grdOptionsChoices: TcxGrid
      Left = 1
      Top = 24
      Width = 892
      Height = 435
      Align = alClient
      TabOrder = 0
      object tvOptionsChoices: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = dsOptionsChoices
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
          end
          item
            Format = ',0'
            Kind = skSum
          end>
        DataController.Summary.SummaryGroups = <>
        Filtering.ColumnFilteredItemsList = True
        NewItemRow.InfoText = 'Click here to add a new Option Choices'
        NewItemRow.Visible = True
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmOptionChoices.styOddRow
        OnCustomDrawColumnHeader = tvOptionsChoicesCustomDrawColumnHeader
        object tvOptionsChoicesOptionsID: TcxGridDBColumn
          Caption = 'Option ID'
          DataBinding.FieldName = 'OptionID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvOptionsChoicesChoiceWoodTypeID: TcxGridDBColumn
          Caption = 'Wood Type'
          DataBinding.FieldName = 'ChoiceWoodTypeID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsFixedList
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'Description'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsWoodTypes
          HeaderAlignmentHorz = taCenter
          Width = 250
        end
        object tvOptionsChoicesChoiceFinishID: TcxGridDBColumn
          Caption = 'Finish'
          DataBinding.FieldName = 'ChoiceFinishID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsFixedList
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'Description'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsFinishes
          HeaderAlignmentHorz = taCenter
          Width = 250
        end
        object tvOptionsChoicesChoiceDoorStyleID: TcxGridDBColumn
          Caption = 'Door Style'
          DataBinding.FieldName = 'ChoiceDoorStyleID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsFixedList
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'Description'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsDoorStyles
          HeaderAlignmentHorz = taCenter
          Width = 250
        end
      end
      object lvOptionsChoices: TcxGridLevel
        GridView = tvOptionsChoices
      end
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 258
    Top = 460
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 295
    Top = 460
  end
  inherited tmrCheckUpdate: TTimer
    Left = 222
    Top = 460
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 331
    Top = 460
  end
  object dsOptionsChoices: TDataSource
    DataSet = datOptionsChoices
    Left = 120
    Top = 296
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 248
    Top = 368
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 368
    Top = 460
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.GrayShading = True
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 500
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageFooter.CenterTitle.Strings = (
        '[Date & Time Printed]')
      PrinterPage.PageHeader.CenterTitle.Strings = (
        'Perint P F Ls')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 45642.508164930560000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object SaveDialog1: TSaveDialog
    Filter = 'Excel File|*.xls|All Files|*.*'
    Left = 248
    Top = 208
  end
  object datOptionsChoices: TFDQuery
    OnNewRecord = datOptionsChoicesNewRecord
    Connection = dmOptionChoices.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    SQL.Strings = (
      'SELECT * '
      'FROM OptionChoices '
      'WHERE OptionID = :OptionID')
    Left = 120
    Top = 240
    ParamData = <
      item
        Name = 'OPTIONID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    PopupMenus = <>
    Left = 640
    Top = 145
  end
  object qryWoodTypes: TFDQuery
    Connection = dmOptionChoices.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *  '
      'FROM ChoiceWoodTypes')
    Left = 520
    Top = 289
  end
  object dsWoodTypes: TDataSource
    DataSet = qryWoodTypes
    Left = 520
    Top = 345
  end
  object qryFinishes: TFDQuery
    Connection = dmOptionChoices.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *  '
      'FROM ChoiceFinishes')
    Left = 552
    Top = 289
  end
  object dsFinishes: TDataSource
    DataSet = qryFinishes
    Left = 552
    Top = 345
  end
  object qryDoorStyles: TFDQuery
    Connection = dmOptionChoices.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *  '
      'FROM ChoiceDoorStyles'
      '')
    Left = 584
    Top = 289
  end
  object dsDoorStyles: TDataSource
    DataSet = qryDoorStyles
    Left = 584
    Top = 345
  end
  object ActionList1: TActionList
    Images = dmOptionChoices.ButtonImageList
    OnUpdate = ActionList1Update
    Left = 344
    Top = 209
    object acSave: TAction
      Caption = 'acSave'
      ImageIndex = 0
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Caption = 'acCancel'
      ImageIndex = 1
      OnExecute = acCancelExecute
    end
    object acWoodTypes: TAction
      Caption = 'Wood Types'
      OnExecute = acWoodTypesExecute
    end
    object acFinishes: TAction
      Caption = 'Finishes'
      OnExecute = acFinishesExecute
    end
    object acDoorStyles: TAction
      Caption = 'Door Styles'
      OnExecute = acDoorStylesExecute
    end
  end
  object qryOption: TFDQuery
    Connection = dmOptionChoices.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT OC.[ID]'
      #9',OC.[ProjectID]'
      #9',OC.[OptionsCategoryID]'
      #9',OC.[OptionCode]'
      #9',OC.[Description]'
      #9',CAT.Description AS OptionCategory'
      'FROM OptionsCabinets OC'
      
        #9'INNER JOIN OptionsCategories CAT ON CAT.ID = OC.OptionsCategory' +
        'ID'
      'WHERE OC.ID = :OptionID')
    Left = 488
    Top = 49
    ParamData = <
      item
        Name = 'OPTIONID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 16
      end>
    object qryOptionID: TFDAutoIncField
      FieldName = 'ID'
      Origin = 'ID'
      ProviderFlags = [pfInWhere, pfInKey]
    end
    object qryOptionProjectID: TIntegerField
      FieldName = 'ProjectID'
      Origin = 'ProjectID'
    end
    object qryOptionOptionsCategoryID: TIntegerField
      FieldName = 'OptionsCategoryID'
      Origin = 'OptionsCategoryID'
    end
    object qryOptionOptionCode: TStringField
      FieldName = 'OptionCode'
      Origin = 'OptionCode'
      Size = 50
    end
    object qryOptionDescription: TStringField
      FieldName = 'Description'
      Origin = 'Description'
      Size = 500
    end
    object qryOptionOptionCategory: TStringField
      FieldName = 'OptionCategory'
      Origin = 'OptionCategory'
      Size = 250
    end
  end
  object dsOption: TDataSource
    DataSet = qryOption
    Left = 552
    Top = 49
  end
end

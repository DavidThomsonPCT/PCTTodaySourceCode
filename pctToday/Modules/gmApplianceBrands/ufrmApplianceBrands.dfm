inherited frmApplianceBrands: TfrmApplianceBrands
  Left = 2104
  Top = 53
  BorderStyle = bsSingle
  Caption = 'Appliance Brands'
  Position = poOwnerFormCenter
  TextHeight = 13
  object pnlToolBar: TPanel [1]
    Left = 0
    Top = 0
    Width = 658
    Height = 41
    Align = alTop
    TabOrder = 1
    ExplicitWidth = 622
    object btnAppliances: TButton
      Left = 159
      Top = 10
      Width = 75
      Height = 25
      Caption = 'Appliances'
      TabOrder = 0
      OnClick = btnAppliancesClick
    end
    object btnBrands: TButton
      Left = 407
      Top = 10
      Width = 75
      Height = 25
      Caption = 'Brands'
      TabOrder = 1
      OnClick = btnBrandsClick
    end
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 96
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmApplianceBrands.imgList
      ParentShowHint = False
      ShowHint = True
      TabOrder = 2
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
    end
  end
  object JvCaptionPanel1: TJvCaptionPanel [2]
    Left = 0
    Top = 41
    Width = 658
    Height = 298
    Align = alClient
    Buttons = []
    Caption = 'Appliances and Brands'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    ExplicitWidth = 622
    ExplicitHeight = 382
    object GroupBox1: TGroupBox
      Left = 89
      Top = 22
      Width = 192
      Height = 321
      Caption = 'Appliances'
      TabOrder = 0
      object grdAppliances: TcxGrid
        Left = 2
        Top = 15
        Width = 188
        Height = 304
        Align = alClient
        TabOrder = 0
        object tvAppliances: TcxGridDBTableView
          OnEditing = tvAppliancesEditing
          DataController.DataSource = dsAppliances
          DataController.KeyFieldNames = 'ID'
          DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
          OptionsBehavior.CellHints = True
          OptionsCustomize.ColumnHidingOnGrouping = False
          OptionsCustomize.ColumnsQuickCustomization = True
          OptionsData.Deleting = False
          OptionsData.Editing = False
          OptionsData.Inserting = False
          OptionsView.CellAutoHeight = True
          OptionsView.GroupByBox = False
          OptionsView.HeaderAutoHeight = True
          Styles.ContentOdd = dmApplianceBrands.styOddRow
          OnCustomDrawColumnHeader = tvAppliancesCustomDrawColumnHeader
          object tvAppliancesID: TcxGridDBColumn
            DataBinding.FieldName = 'ID'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 45
          end
          object tvAppliancesAppliances: TcxGridDBColumn
            Caption = 'Brands Purchase Product'
            DataBinding.FieldName = 'Appliances'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 150
          end
          object tvAppliancesSortSequence: TcxGridDBColumn
            Caption = 'Sort Order'
            DataBinding.FieldName = 'SortSequence'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '0'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 89
          end
        end
        object lvAppliances: TcxGridLevel
          GridView = tvAppliances
        end
      end
    end
    object GroupBox2: TGroupBox
      Left = 304
      Top = 24
      Width = 265
      Height = 321
      Caption = 'Brands'
      TabOrder = 1
      object grdBrands: TcxGrid
        Left = 2
        Top = 15
        Width = 261
        Height = 304
        Align = alClient
        TabOrder = 0
        object tvBrands: TcxGridDBTableView
          DataController.DataSource = dsmBrands
          DataController.KeyFieldNames = 'RecId'
          DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
          OptionsCustomize.ColumnHidingOnGrouping = False
          OptionsCustomize.ColumnsQuickCustomization = True
          OptionsView.CellAutoHeight = True
          OptionsView.GroupByBox = False
          OptionsView.HeaderAutoHeight = True
          Styles.ContentOdd = dmApplianceBrands.styOddRow
          object tvBrandsRecId: TcxGridDBColumn
            DataBinding.FieldName = 'RecId'
            Visible = False
          end
          object tvBrandsYes: TcxGridDBColumn
            Caption = 'Include'
            DataBinding.FieldName = 'Yes'
            PropertiesClassName = 'TcxCheckBoxProperties'
            Properties.Alignment = taCenter
            Properties.NullStyle = nssUnchecked
            HeaderAlignmentHorz = taCenter
            Width = 71
          end
          object tvBrandsBrandID: TcxGridDBColumn
            Caption = 'Brand ID'
            DataBinding.FieldName = 'BrandID'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.ReadOnly = True
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 45
          end
          object tvBrandsBrandName: TcxGridDBColumn
            Caption = 'Brand Name'
            DataBinding.FieldName = 'BrandName'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.ReadOnly = True
            HeaderAlignmentHorz = taCenter
            SortIndex = 0
            SortOrder = soAscending
            Width = 150
          end
        end
        object lvBrands: TcxGridLevel
          GridView = tvBrands
        end
      end
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 142
    Top = 128
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 134
    Top = 222
  end
  inherited tmrCheckUpdate: TTimer
    Left = 246
    Top = 84
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 240
    Top = 208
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
      PrinterPage.PageHeader.CenterTitle.Strings = (
        'No Bid Reasons')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 44238.476115266200000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 136
    Top = 176
  end
  object datApplianceBrands: TADODataSet
    Connection = dmApplianceBrands.conMPCS
    CursorType = ctStatic
    CommandText = 'SELECT *'#13#10'FROM ApplianceBrands'#13#10'WHERE ApplianceID = :ApplianceID'
    Parameters = <
      item
        Name = 'ApplianceID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 344
    Top = 120
  end
  object dsApplianceBrands: TDataSource
    DataSet = datApplianceBrands
    Left = 344
    Top = 168
  end
  object qryAppliances: TADODataSet
    Connection = dmApplianceBrands.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    AfterScroll = qryAppliancesAfterScroll
    CommandText = 'SELECT *'#13#10'FROM Appliances'#13#10
    Parameters = <>
    Left = 40
    Top = 128
  end
  object dsAppliances: TDataSource
    DataSet = qryAppliances
    Left = 32
    Top = 176
  end
  object qryBrands: TADODataSet
    Connection = dmApplianceBrands.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT *'#13#10'FROM ApplianceBrand'
    Parameters = <>
    Left = 496
    Top = 136
  end
  object dsBrands: TDataSource
    DataSet = qryBrands
    Left = 496
    Top = 184
  end
  object mBrands: TdxMemData
    Indexes = <>
    SortOptions = []
    Left = 344
    Top = 240
    object mBrandsYes: TBooleanField
      FieldName = 'Yes'
    end
    object mBrandsBrandID: TIntegerField
      FieldName = 'BrandID'
    end
    object mBrandsBrandName: TStringField
      FieldName = 'BrandName'
      Size = 150
    end
  end
  object dsmBrands: TDataSource
    DataSet = mBrands
    Left = 344
    Top = 288
  end
  object alDB: TActionList
    Images = dmApplianceBrands.imgList
    OnUpdate = alDBUpdate
    Left = 240
    Top = 152
    object acSave: TAction
      Category = 'DBAction'
      Caption = '&Save'
      Hint = 'Save all changes made'
      ImageIndex = 12
      ShortCut = 16467
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Category = 'DBAction'
      Caption = '&Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 13
      ShortCut = 16474
      OnExecute = acCancelExecute
    end
  end
end

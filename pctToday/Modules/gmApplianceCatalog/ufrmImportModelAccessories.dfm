object frmImportModelAccessories: TfrmImportModelAccessories
  Left = 0
  Top = 0
  Caption = 'Import Model Accessories'
  ClientHeight = 748
  ClientWidth = 346
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 13
  object pnlCutPaste: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 346
    Height = 707
    Align = alClient
    Buttons = []
    Caption = 'Copy & Paste to Import'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    ExplicitTop = 169
    ExplicitWidth = 1160
    ExplicitHeight = 578
    object Splitter1: TSplitter
      Left = 1
      Top = 361
      Width = 338
      Height = 3
      Cursor = crVSplit
      Align = alTop
      ExplicitTop = 313
      ExplicitWidth = 396
    end
    object grdImport: TcxGrid
      Left = 1
      Top = 364
      Width = 338
      Height = 336
      Align = alClient
      TabOrder = 0
      ExplicitTop = 305
      ExplicitWidth = 1152
      ExplicitHeight = 266
      object tvImport: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = dsImport
        DataController.KeyFieldNames = 'RecId'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvImportModel
          end>
        DataController.Summary.SummaryGroups = <>
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsSelection.HideSelection = True
        OptionsSelection.InvertSelect = False
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = styOdd
        Styles.Header = styHeader
        object tvImportRecId: TcxGridDBColumn
          DataBinding.FieldName = 'RecId'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvImportModel: TcxGridDBColumn
          DataBinding.FieldName = 'Model'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvImportModelStylesGetContentStyle
          Width = 150
        end
        object tvImportAccessory: TcxGridDBColumn
          Caption = 'Accessory Model#'
          DataBinding.FieldName = 'Accessory'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvImportAccessoryStylesGetContentStyle
          Width = 150
        end
        object tvImportModelFound: TcxGridDBColumn
          Caption = 'Model Found'
          DataBinding.FieldName = 'ModelFound'
          Visible = False
          Width = 85
        end
        object tvImportAccessoryFound: TcxGridDBColumn
          Caption = 'Accessory Found'
          DataBinding.FieldName = 'AccessoryFound'
          Visible = False
          Width = 85
        end
      end
      object lvImport: TcxGridLevel
        GridView = tvImport
      end
    end
    object pnlMemo: TPanel
      Left = 1
      Top = 24
      Width = 338
      Height = 337
      Align = alTop
      TabOrder = 1
      ExplicitWidth = 1156
      DesignSize = (
        338
        337)
      object Memo1: TMemo
        Left = 5
        Top = 5
        Width = 329
        Height = 276
        Anchors = [akLeft, akTop, akRight, akBottom]
        Lines.Strings = (
          'Model'#9'Accessory'
          'CL4850UFDID/S/T'#9'Acc1'
          'CL4850UFDID/S/T'#9'Acc2'
          'CL4850UFDID/S/P'#9'Acc3'
          'CL4850UFDID/S/P'#9'Acc4')
        ScrollBars = ssBoth
        TabOrder = 0
        WordWrap = False
        OnChange = Memo1Change
        ExplicitWidth = 780
      end
      object btnImport: TButton
        Left = 7
        Top = 296
        Width = 105
        Height = 25
        Caption = 'Import >>>'
        Enabled = False
        TabOrder = 1
        OnClick = btnImportClick
      end
    end
  end
  object pnlToolbar: TPanel
    Left = 0
    Top = 0
    Width = 346
    Height = 41
    Align = alTop
    TabOrder = 1
    ExplicitWidth = 1160
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 152
      Height = 39
      Align = alLeft
      ButtonHeight = 41
      ButtonWidth = 41
      Caption = 'ToolBar1'
      Images = dmApplianceCatalog.ButtonImageList
      TabOrder = 0
      object btnSave: TToolButton
        Left = 0
        Top = 0
        Action = acSave
      end
      object ToolButton2: TToolButton
        Left = 41
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 1
        Style = tbsSeparator
      end
      object btnCancel: TToolButton
        Left = 49
        Top = 0
        Action = acCancel
      end
      object ToolButton1: TToolButton
        Left = 90
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 14
        Style = tbsSeparator
      end
    end
  end
  object mImport: TdxMemData
    Indexes = <>
    SortOptions = []
    OnCalcFields = mImportCalcFields
    Left = 152
    Top = 96
    object mImportModel: TStringField
      FieldName = 'Model'
      Size = 150
    end
    object mImportAccessory: TStringField
      FieldName = 'Accessory'
    end
    object mImportModelFound: TBooleanField
      FieldKind = fkCalculated
      FieldName = 'ModelFound'
      Calculated = True
    end
    object mImportAccessoryFound: TBooleanField
      FieldKind = fkCalculated
      FieldName = 'AccessoryFound'
      Calculated = True
    end
  end
  object dsImport: TDataSource
    DataSet = mImport
    Left = 152
    Top = 128
  end
  object cxStyleRepository1: TcxStyleRepository
    Left = 152
    Top = 186
    PixelsPerInch = 96
    object styOdd: TcxStyle
      AssignedValues = [svColor]
      Color = clInfoBk
    end
    object styHeader: TcxStyle
      AssignedValues = [svFont]
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
    end
    object styFound: TcxStyle
      AssignedValues = [svColor]
      Color = clLime
    end
    object styNotFound: TcxStyle
      AssignedValues = [svColor]
      Color = clRed
    end
  end
  object alDB: TActionList
    Images = dmApplianceCatalog.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 184
    Top = 8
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
  object updAccessory: TFDCommand
    Connection = dmApplianceCatalog.conMPCS
    CommandText.Strings = (
      'DECLARE @MODEL VARCHAR(150) = :Model'
      'DECLARE @ACCESSORY VARCHAR(150) = :Accessory'
      ''
      'DECLARE @MODELFOUND INT'
      'DECLARE @ACCESSORYFOUND INT'
      ''
      
        'SET @MODELFOUND = (SELECT COUNT(*) FROM ApplianceCatalog WHERE M' +
        'odel = @MODEL AND TypeID <> 1)'
      
        'SET @ACCESSORYFOUND = (SELECT COUNT(*) FROM ApplianceCatalog WHE' +
        'RE Model = @ACCESSORY AND TypeID = 1)'
      ''
      'IF (@MODELFOUND > 0) AND (@ACCESSORYFOUND > 0) '
      'BEGIN'
      #9'BEGIN TRY'
      
        #9#9'INSERT INTO ApplianceModelAccessory VALUES (@MODEL, @ACCESSORY' +
        ')'
      #9'END TRY'
      #9'BEGIN CATCH'
      #9#9'--'
      #9'END CATCH'
      'END')
    ParamData = <
      item
        Name = 'MODEL'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ACCESSORY'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
    Left = 49
    Top = 233
  end
  object qryModelFound: TFDQuery
    Connection = dmApplianceCatalog.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @MODEL VARCHAR(150) = :Model'
      'DECLARE @MORA CHAR(1) = :MorA'
      'DECLARE @MODELFOUND INT'
      ''
      'IF @MORA = '#39'M'#39
      'BEGIN'
      
        #9'SET @MODELFOUND = (SELECT COUNT(*) FROM ApplianceCatalog WHERE ' +
        'Model = @MODEL AND TypeID <> 1)'
      'END'
      ''
      'IF @MORA = '#39'A'#39
      'BEGIN'
      
        #9'SET @MODELFOUND = (SELECT COUNT(*) FROM ApplianceCatalog WHERE ' +
        'Model = @MODEL AND TypeID = 1)'
      'END'
      ''
      'SELECT @MODELFOUND AS ModelFound')
    Left = 273
    Top = 249
    ParamData = <
      item
        Name = 'MODEL'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'MORA'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
  end
end

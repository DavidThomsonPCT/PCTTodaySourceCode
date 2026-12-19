object frmProjectValuePackagesDEF: TfrmProjectValuePackagesDEF
  Left = 2104
  Top = 53
  Caption = 'Assign Project Options to Value Package'
  ClientHeight = 582
  ClientWidth = 906
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnShow = FormShow
  TextHeight = 13
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 906
    Height = 41
    Align = alTop
    TabOrder = 0
    ExplicitWidth = 922
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 133
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmProjectValuePackages.ButtonImageList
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
      object btnNew: TToolButton
        Left = 94
        Top = 0
        Action = acNew
      end
    end
  end
  object pnlProjectValuePackages: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 906
    Height = 88
    Align = alTop
    AutoDrag = False
    Buttons = []
    Caption = 'Value Package Info'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    ExplicitWidth = 922
    object Label1: TLabel
      Left = 46
      Top = 26
      Width = 32
      Height = 13
      Caption = 'Builder'
      FocusControl = edtBuilder
    end
    object Label2: TLabel
      Left = 425
      Top = 26
      Width = 64
      Height = 13
      Caption = 'Project Name'
      FocusControl = edtProjectName
    end
    object Label3: TLabel
      Left = 21
      Top = 53
      Width = 60
      Height = 13
      Caption = 'Option Code'
      FocusControl = edtOptionCode
    end
    object Label4: TLabel
      Left = 224
      Top = 53
      Width = 53
      Height = 13
      Caption = 'Description'
      FocusControl = edtDescription
    end
    object edtBuilder: TcxDBTextEdit
      Left = 84
      Top = 23
      DataBinding.DataField = 'Builder'
      DataBinding.DataSource = dsPackgeInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Style.TextColor = clWindowText
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 250
    end
    object edtProjectName: TcxDBTextEdit
      Left = 495
      Top = 23
      DataBinding.DataField = 'ProjectName'
      DataBinding.DataSource = dsPackgeInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Style.TextColor = clWindowText
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 250
    end
    object edtOptionCode: TcxDBTextEdit
      Left = 84
      Top = 50
      DataBinding.DataField = 'OptionCode'
      DataBinding.DataSource = dsPackgeInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Style.TextColor = clWindowText
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 121
    end
    object edtDescription: TcxDBTextEdit
      Left = 283
      Top = 50
      DataBinding.DataField = 'Description'
      DataBinding.DataSource = dsPackgeInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Style.TextColor = clWindowText
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 462
    end
  end
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 129
    Width = 906
    Height = 453
    Align = alClient
    AutoDrag = False
    Buttons = []
    Caption = 'Project Options'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    ExplicitWidth = 922
    object grdProjectOptions: TcxGrid
      Left = 1
      Top = 24
      Width = 898
      Height = 422
      Align = alClient
      TabOrder = 0
      ExplicitWidth = 914
      object tvProjectOptions: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = dsProjectValuePackages
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'ProjectID;ValuePackageOptionsID;ProjectOptionsID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Position = spFooter
            Column = tvProjectOptionsOptionCode
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvProjectOptionsOptionCode
          end>
        DataController.Summary.SummaryGroups = <>
        NewItemRow.Visible = True
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupFooters = gfAlwaysVisible
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmProjectValuePackages.styOddRow
        Styles.Header = dmProjectValuePackages.styBold
        object tvProjectOptionsProjectID: TcxGridDBColumn
          DataBinding.FieldName = 'ProjectID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvProjectOptionsValuePackageOptionsID: TcxGridDBColumn
          DataBinding.FieldName = 'ValuePackageOptionsID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvProjectOptionsProjectOptionsID: TcxGridDBColumn
          DataBinding.FieldName = 'ProjectOptionsID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvProjectOptionsOptionCode: TcxGridDBColumn
          Caption = 'Option Code'
          DataBinding.FieldName = 'OptionCode'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 163
        end
        object tvProjectOptionsDescription: TcxGridDBColumn
          DataBinding.FieldName = 'Description'
          HeaderAlignmentHorz = taCenter
          Width = 431
        end
        object tvProjectOptionsMainCategory: TcxGridDBColumn
          Caption = 'Main Category'
          DataBinding.FieldName = 'MainCategory'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 266
        end
      end
      object lvProjectOptions: TcxGridLevel
        GridView = tvProjectOptions
      end
    end
  end
  object alDB: TActionList
    Images = dmProjectValuePackages.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 208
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
    object acNew: TAction
      Category = 'DBAction'
      Caption = 'New'
      ImageIndex = 2
      OnExecute = acNewExecute
    end
  end
  object dsProjectValuePackages: TDataSource
    DataSet = datProjectValuePackages
    Left = 232
    Top = 280
  end
  object datProjectValuePackages: TFDQuery
    OnNewRecord = datProjectValuePackagesNewRecord
    Connection = dmProjectValuePackages.conMPCS
    SQL.Strings = (
      'SELECT '
      #9'PVP.ProjectID'
      #9',PVP.ValuePackageOptionsID'
      #9',PVP.ProjectOptionsID'
      'FROM CompanyOptions.dbo.ProjectValuePackages PVP'
      'WHERE PVP.ProjectID = :ProjectID')
    Left = 136
    Top = 249
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object datProjectValuePackagesProjectID: TIntegerField
      FieldName = 'ProjectID'
      Origin = 'ProjectID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object datProjectValuePackagesValuePackageOptionsID: TIntegerField
      FieldName = 'ValuePackageOptionsID'
      Origin = 'ValuePackageOptionsID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object datProjectValuePackagesProjectOptionsID: TIntegerField
      FieldName = 'ProjectOptionsID'
      Origin = 'ProjectOptionsID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object datProjectValuePackagesOptionCode: TStringField
      FieldKind = fkLookup
      FieldName = 'OptionCode'
      LookupDataSet = qryProjectOptions
      LookupKeyFields = 'ID'
      LookupResultField = 'OptionCode'
      KeyFields = 'ProjectOptionsID'
      Size = 50
      Lookup = True
    end
    object datProjectValuePackagesDescription: TStringField
      FieldKind = fkLookup
      FieldName = 'Description'
      LookupDataSet = qryProjectOptions
      LookupKeyFields = 'ID'
      LookupResultField = 'Description'
      KeyFields = 'ProjectOptionsID'
      Size = 500
      Lookup = True
    end
    object datProjectValuePackagesMainCategory: TStringField
      FieldKind = fkLookup
      FieldName = 'MainCategory'
      LookupDataSet = qryProjectOptions
      LookupKeyFields = 'ID'
      LookupResultField = 'MainCategory'
      KeyFields = 'ProjectOptionsID'
      Size = 150
      Lookup = True
    end
  end
  object qryPackageInfo: TFDQuery
    AfterOpen = qryPackageInfoAfterOpen
    Connection = dmProjectValuePackages.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9'PO.ProjectID'
      ' '#9',PO.ID'
      #9',C.Name AS Builder'
      #9',PP.ProjectName'
      #9',PO.OptionCode'
      #9',PO.Description'
      
        #9',(SELECT COUNT(*) FROM CompanyOptions.dbo.ProjectValuePackages ' +
        'WHERE ProjectID = PO.ProjectID) AS AssignedOptions'
      'FROM CompanyOptions.dbo.ProjectOptions PO'
      #9'INNER JOIN mpcs.dbo.ProductProjects PP ON PP.ID = PO.ProjectID'
      #9'INNER JOIN mpcs.dbo.Contractor C ON C.ID = PP.BuilderID'
      'WHERE PO.ID = :ProjectOptionsID')
    Left = 360
    Top = 65
    ParamData = <
      item
        Name = 'PROJECTOPTIONSID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryProjectOptions: TFDQuery
    Connection = dmProjectValuePackages.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT PO.*, MC.Description AS MainCategory'
      'FROM CompanyOptions.dbo.ProjectOptions PO'
      
        #9'INNER JOIN CompanyOptions.dbo.OptionMainCategories MC ON MC.ID ' +
        '= PO.MainCategoryID'
      'WHERE PO.MainCategoryID <> 2 AND PO.ProjectID = :ProjectID')
    Left = 424
    Top = 321
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 339
      end>
  end
  object dsPackgeInfo: TDataSource
    DataSet = qryPackageInfo
    Left = 392
    Top = 65
  end
  object dsProjectOptions: TDataSource
    DataSet = qryProjectOptions
    Left = 424
    Top = 377
  end
end

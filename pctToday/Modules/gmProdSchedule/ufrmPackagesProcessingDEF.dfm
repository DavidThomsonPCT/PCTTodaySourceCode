object frmPackagesProcessingDEF: TfrmPackagesProcessingDEF
  Left = 0
  Top = 0
  Caption = 'Packages'
  ClientHeight = 880
  ClientWidth = 854
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poMainFormCenter
  OnShow = FormShow
  TextHeight = 15
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 854
    Height = 60
    Align = alTop
    AutoDrag = False
    Buttons = []
    Caption = 'Package'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    object cxLabel3: TcxLabel
      Left = 26
      Top = 25
      Caption = 'Package'
      TabOrder = 0
    end
    object cxLabel1: TcxLabel
      Left = 442
      Top = 25
      Caption = 'Adjustment'
      TabOrder = 1
    end
    object edtAdjustment: TcxDBCurrencyEdit
      Left = 514
      Top = 24
      DataBinding.DataField = 'Adjustment'
      DataBinding.DataSource = dsSelections
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = ',0.00 %;-,0.00 %'
      TabOrder = 2
      Width = 121
    end
    object cbPackageID: TcxDBLookupComboBox
      Left = 80
      Top = 24
      DataBinding.DataField = 'PackageID'
      DataBinding.DataSource = dsSelections
      Properties.Alignment.Horz = taCenter
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'Description'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsPackages
      Properties.OnChange = cbPackageIDPropertiesChange
      Properties.OnNewLookupDisplayText = cbPackageIDPropertiesNewLookupDisplayText
      TabOrder = 3
      Width = 249
    end
  end
  object JvCaptionPanel2: TJvCaptionPanel
    Left = 0
    Top = 101
    Width = 854
    Height = 779
    Align = alClient
    AutoDrag = False
    Buttons = []
    Caption = 'Options'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object grdOptions: TcxGrid
      Left = 1
      Top = 24
      Width = 846
      Height = 748
      Align = alClient
      TabOrder = 0
      object tvOptions: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnEditing = tvOptionsEditing
        DataController.DataSource = dsSelections
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'RecId'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Position = spFooter
            Column = tvOptionsOptionCode
          end
          item
            Format = ',0'
            Kind = skSum
            Position = spFooter
            FieldName = 'CountSelected'
            Column = tvOptionsSelected
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvOptionsOptionCode
          end
          item
            Format = ',0'
            Kind = skSum
            FieldName = 'CountSelected'
            Column = tvOptionsSelected
          end>
        DataController.Summary.SummaryGroups = <>
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupFooters = gfAlwaysVisible
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmOptions.styOddRow
        OnCustomDrawColumnHeader = tvOptionsCustomDrawColumnHeader
        object tvOptionsRecId: TcxGridDBColumn
          Caption = 'Rec ID'
          DataBinding.FieldName = 'RecId'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvOptionsSelected: TcxGridDBColumn
          DataBinding.FieldName = 'Selected'
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.Alignment = taCenter
          Properties.NullStyle = nssUnchecked
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 90
        end
        object tvOptionsOptionID: TcxGridDBColumn
          Caption = 'Option ID'
          DataBinding.FieldName = 'OptionID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvOptionsOptionsCategoryID: TcxGridDBColumn
          Caption = 'Option Category ID'
          DataBinding.FieldName = 'OptionsCategoryID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvOptionsOptionCategory: TcxGridDBColumn
          Caption = 'Option Category'
          DataBinding.FieldName = 'OptionCategory'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          FooterAlignmentHorz = taCenter
          GroupIndex = 0
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvOptionsOptionsSubCategoryID: TcxGridDBColumn
          Caption = 'Option Sub Category ID'
          DataBinding.FieldName = 'OptionsSubCategoryID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvOptionsOptionSubCategory: TcxGridDBColumn
          Caption = 'Sub Category'
          DataBinding.FieldName = 'OptionSubCategory'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvOptionsOptionCode: TcxGridDBColumn
          Caption = 'Option Code'
          DataBinding.FieldName = 'OptionCode'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 170
        end
        object tvOptionsOptionDescription: TcxGridDBColumn
          Caption = 'Option Description'
          DataBinding.FieldName = 'OptionDescription'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 380
        end
        object tvOptionsSortOrder: TcxGridDBColumn
          Caption = 'Sort Order'
          DataBinding.FieldName = 'SortOrder'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 90
        end
        object tvOptionsCountSelected: TcxGridDBColumn
          Caption = 'Count Selected'
          DataBinding.FieldName = 'CountSelected'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          VisibleForCustomization = False
          Width = 55
        end
      end
      object lvOptions: TcxGridLevel
        GridView = tvOptions
      end
    end
  end
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 854
    Height = 41
    Align = alTop
    TabOrder = 2
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 219
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmOptions.imgList
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      object ToolButton5: TToolButton
        Left = 0
        Top = 0
        Action = acSave
      end
      object ToolButton6: TToolButton
        Left = 39
        Top = 0
        Action = acCancel
      end
      object Separator1: TToolButton
        Left = 78
        Top = 0
        Width = 8
        Caption = 'Separator1'
        Style = tbsSeparator
      end
      object PCTPrint1: TPCTPrint
        Left = 86
        Top = 0
        Hint = 'Print'
        Caption = 'PCTPrint1'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
      end
      object ToolButton4: TToolButton
        Left = 125
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
        ImageIndex = 12
        Style = tbsSeparator
      end
      object PCTCollapseAll1: TPCTCollapseAll
        Left = 133
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'PCTCollapseAll1'
        ImageIndex = 7
        ParentShowHint = False
        ShowHint = True
        GridLink = grdOptions
      end
      object PCTExpandAll1: TPCTExpandAll
        Left = 172
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'PCTExpandAll1'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        GridLink = grdOptions
      end
      object ToolButton2: TToolButton
        Left = 211
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 6
        Style = tbsSeparator
      end
    end
    object btnAdd: TButton
      Left = 368
      Top = 8
      Width = 161
      Height = 25
      Action = acNew
      Caption = 'New Value Package'
      TabOrder = 1
    end
  end
  object ActionList1: TActionList
    Images = dmOptions.imgList
    OnUpdate = ActionList1Update
    Left = 712
    Top = 56
    object acSave: TAction
      Caption = 'Save'
      ImageIndex = 10
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Caption = 'Cancel'
      ImageIndex = 11
      OnExecute = acCancelExecute
    end
    object acNew: TAction
      Caption = 'New Designer Package'
      Hint = 'New Designer Package'
      OnExecute = acNewExecute
    end
  end
  object qryLoadOptions: TFDQuery
    Connection = dmOptions.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @PROJECTID INT = :ProjectID'
      'DECLARE @PACKAGEID INT = :PackageID'
      ''
      'DECLARE @TABLE TABLE '
      #9'(PackageID INT,'
      #9' OptionID INT,'
      #9' OptionsCategoryID INT,'
      #9' OptionCategory VARCHAR(250),'
      #9' OptionsSubCategoryID INT,'
      #9' OptionSubCategory VARCHAR(250),'
      #9' OptionDescription VARCHAR(500),'
      #9' OptionCode VARCHAR(50),'
      #9' SortOrder INT,'
      #9' Adjustment DECIMAL(7,2),'
      #9' Selected BIT)'
      ''
      
        'INSERT INTO @TABLE (PackageID, OptionID, OptionsCategoryID, Opti' +
        'onCategory, OptionsSubCategoryID, OptionSubCategory, OptionDescr' +
        'iption, OptionCode, SortOrder, Adjustment, Selected)'
      'SELECT '
      #9'@PACKAGEID '
      #9',C.ID AS OptionID'
      #9',C.OptionsCategoryID'
      #9',OC.Description AS OptionCategory'
      #9',C.OptionsSubCategoryID AS OptionsSubCategoryID'
      #9',SC.Description AS OptionSubCategory'
      #9',C.Description AS OptionDescription'
      #9',C.OptionCode'
      #9',C.SortOrder'
      #9',PP.Adjustment'
      #9',CASE WHEN PPO.OptionID IS NULL THEN 0 ELSE 1 END AS Selected'
      'FROM OptionsCabinets C '
      #9'INNER JOIN OptionsCategories OC ON OC.ID = C.OptionsCategoryID '
      
        #9'LEFT OUTER JOIN OptionsSubCategories SC ON SC.ID = C.OptionsSub' +
        'CategoryID'
      
        #9'LEFT OUTER JOIN ProjectPackageOptions PPO ON PPO.PackageID = @P' +
        'ACKAGEID AND PPO.OptionID = C.ID'
      #9'LEFT OUTER JOIN ProjectPackages PP ON PP.ID = @PACKAGEID'
      'WHERE C.ProjectID = @PROJECTID'
      ''
      'SELECT *, CAST(Selected AS INT) AS CountSelected FROM @TABLE'
      ''
      ''
      '')
    Left = 80
    Top = 224
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PACKAGEID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object mSelections: TdxMemData
    Indexes = <>
    SortOptions = []
    Left = 184
    Top = 306
    object mSelectionsPackageID: TIntegerField
      FieldName = 'PackageID'
    end
    object mSelectionsOptionID: TIntegerField
      FieldName = 'OptionID'
    end
    object mSelectionsOptionsCategoryID: TIntegerField
      FieldName = 'OptionsCategoryID'
    end
    object mSelectionsOptionCategory: TStringField
      FieldName = 'OptionCategory'
      Size = 250
    end
    object mSelectionsOptionsSubCategoryID: TIntegerField
      FieldName = 'OptionsSubCategoryID'
    end
    object mSelectionsOptionSubCategory: TStringField
      FieldName = 'OptionSubCategory'
      Size = 250
    end
    object mSelectionsOptionDescription: TStringField
      FieldName = 'OptionDescription'
      Size = 500
    end
    object mSelectionsOptionCode: TStringField
      FieldName = 'OptionCode'
      Size = 50
    end
    object mSelectionsSortOrder: TIntegerField
      FieldName = 'SortOrder'
    end
    object mSelectionsSelected: TBooleanField
      FieldName = 'Selected'
    end
    object mSelectionsCountSelected: TIntegerField
      FieldName = 'CountSelected'
    end
    object mSelectionsAdjustment: TFloatField
      FieldName = 'Adjustment'
    end
  end
  object dsSelections: TDataSource
    DataSet = mSelections
    OnUpdateData = dsSelectionsUpdateData
    Left = 216
    Top = 306
  end
  object cmdSavePackages: TFDCommand
    Connection = dmOptions.conMPCS
    CommandText.Strings = (
      'DECLARE @PACKAGEID INT = :PackageID'
      'DECLARE @SELECTED BIT = :Selected'
      'DECLARE @OPTIONID INT = :OptionID'
      'DECLARE @OptionsCategoryID INT = :OptionsCategoryID'
      'DECLARE @OptionsSubCategoryID INT = :OptionsSubCategoryID'
      ''
      'IF @SELECTED = 0'
      'BEGIN'
      #9'DELETE FROM ProjectPackageOptions '
      #9'WHERE PackageID = @PACKAGEID '
      #9#9'AND OptionID = @OPTIONID'
      'END'
      'ELSE'
      'BEGIN TRY'
      
        #9'INSERT INTO ProjectPackageOptions VALUES (@PACKAGEID, @OPTIONID' +
        ') '
      'END TRY'
      'BEGIN CATCH'
      #9'PRINT '#39'NA'#39
      'END CATCH')
    ParamData = <
      item
        Name = 'PACKAGEID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'SELECTED'
        DataType = ftBoolean
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'OPTIONID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'OptionsCategoryID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'OptionsSubCategoryID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    Left = 192
    Top = 424
  end
  object cmdNewPackage: TFDCommand
    Connection = dmOptions.conMPCS
    CommandText.Strings = (
      'DECLARE @PROJECTID INT = :ProjectID'
      'DECLARE @DESCRIPTION VARCHAR(250) = :PackageName'
      'DECLARE @ADJUSTMENT DECIMAL(7,2) = :Adjustment'
      ''
      
        'INSERT INTO ProjectPackages (ProjectID, Description, OptionsCate' +
        'goryID, Adjustment)'
      'VALUES (@PROJECTID, @DESCRIPTION, 9, @ADJUSTMENT)')
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PACKAGENAME'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ADJUSTMENT'
        DataType = ftFloat
        ParamType = ptInput
        Value = Null
      end>
    Left = 192
    Top = 373
  end
  object qryPackages: TFDQuery
    Connection = dmOptions.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    SQL.Strings = (
      'SELECT ID'
      #9',ProjectID'
      #9',Description'
      'FROM ProjectPackages'
      'WHERE ProjectID = :ProjectID')
    Left = 368
    Top = 296
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsPackages: TDataSource
    DataSet = qryPackages
    Left = 400
    Top = 296
  end
  object updAdjustment: TFDCommand
    Connection = dmOptions.conMPCS
    CommandText.Strings = (
      
        'UPDATE ProjectPackages SET Adjustment = :Adjustment WHERE ID = :' +
        'PackageID')
    ParamData = <
      item
        Name = 'ADJUSTMENT'
        ParamType = ptInput
      end
      item
        Name = 'PACKAGEID'
        ParamType = ptInput
      end>
    Left = 192
    Top = 477
  end
end

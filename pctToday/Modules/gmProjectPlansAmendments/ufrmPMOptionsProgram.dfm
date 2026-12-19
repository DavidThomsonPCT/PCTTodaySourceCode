object frmPMOptionsProgram: TfrmPMOptionsProgram
  Left = 0
  Top = 0
  Caption = 'PM Options Program'
  ClientHeight = 812
  ClientWidth = 1836
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  WindowState = wsMaximized
  OnClose = FormClose
  OnCreate = FormCreate
  OnShow = FormShow
  TextHeight = 15
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 1836
    Height = 41
    Align = alTop
    TabOrder = 0
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 320
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmProjectPlansAmendments.ButtonImageList
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      object btnRefreshGrid: TPCTRefreshButton
        Left = 0
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'btnRefreshGrid'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        GridLink = grdOptions
      end
      object PCTResetGrid1: TPCTResetGrid
        Left = 39
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'PCTResetGrid1'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        GridLink = grdOptions
      end
      object ToolButton1: TToolButton
        Left = 78
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 2
        Style = tbsSeparator
      end
      object PCTCollapseAll1: TPCTCollapseAll
        Left = 86
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'PCTCollapseAll1'
        ImageIndex = 6
        ParentShowHint = False
        ShowHint = True
        GridLink = grdOptions
      end
      object PCTExpandAll1: TPCTExpandAll
        Left = 125
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'PCTExpandAll1'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
        GridLink = grdOptions
      end
      object ToolButton4: TToolButton
        Left = 164
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
        ImageIndex = 12
        Style = tbsSeparator
      end
      object ToolButton3: TToolButton
        Left = 172
        Top = 0
        Caption = 'ToolButton3'
        ImageIndex = 11
        OnClick = ToolButton3Click
      end
      object ToolButton2: TToolButton
        Left = 211
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 12
        Style = tbsSeparator
      end
      object ToolButton5: TToolButton
        Left = 219
        Top = 0
        Action = acSave
      end
      object ToolButton6: TToolButton
        Left = 258
        Top = 0
        Action = acCancel
      end
    end
  end
  object pnlProjectInfo: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 1836
    Height = 88
    Align = alTop
    AutoDrag = False
    Buttons = []
    Caption = 'Project Info'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object cxLabel1: TcxLabel
      Left = 65
      Top = 27
      Caption = 'Builder'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 0
      AnchorX = 106
    end
    object cxLabel2: TcxLabel
      Left = 30
      Top = 53
      Caption = 'Project Name'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 1
      AnchorX = 106
    end
    object edtBuilderName: TcxDBTextEdit
      Left = 112
      Top = 23
      DataBinding.DataField = 'BuilderName'
      DataBinding.DataSource = dsProjectInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 250
    end
    object edtProjectName: TcxDBTextEdit
      Left = 112
      Top = 52
      DataBinding.DataField = 'ProjectName'
      DataBinding.DataSource = dsProjectInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 250
    end
    object cxLabel3: TcxLabel
      Left = 381
      Top = 53
      Caption = 'Program Name'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 4
      AnchorX = 466
    end
    object edtProgramName: TcxDBTextEdit
      Left = 472
      Top = 52
      DataBinding.DataField = 'ProgramName'
      DataBinding.DataSource = dsProjectInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 250
    end
  end
  object pnlOptins: TJvCaptionPanel
    Left = 0
    Top = 129
    Width = 1836
    Height = 683
    Align = alClient
    AutoDrag = False
    Buttons = []
    Caption = 'Options Program'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    object grdOptions: TcxGrid
      Left = 1
      Top = 24
      Width = 1828
      Height = 652
      Align = alClient
      TabOrder = 0
      object tvOptions: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnEditing = tvOptionsEditing
        DataController.DataSource = dsProjectOptions
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Position = spFooter
            Column = tvOptionsOptionCode
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvOptionsOptionCode
          end>
        DataController.Summary.SummaryGroups = <>
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupFooters = gfAlwaysVisible
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmProjectPlansAmendments.styOddRow
        OnCustomDrawColumnHeader = tvOptionsCustomDrawColumnHeader
        object tvOptionsID: TcxGridDBColumn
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
        object tvOptionsGeneralSort: TcxGridDBColumn
          Caption = 'General Cate. Sort Order'
          DataBinding.FieldName = 'GeneralSort'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soAscending
          Width = 65
        end
        object tvOptionsMainSort: TcxGridDBColumn
          Caption = 'Main Cate. Sort Order'
          DataBinding.FieldName = 'MainSort'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          SortIndex = 1
          SortOrder = soAscending
          Width = 65
        end
        object tvOptionsGeneralCategory: TcxGridDBColumn
          Caption = 'General Category'
          DataBinding.FieldName = 'GeneralCategory'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          OnGetDisplayText = tvOptionsGeneralCategoryGetDisplayText
          GroupIndex = 0
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvOptionsMainCategory: TcxGridDBColumn
          Caption = 'Main Category'
          DataBinding.FieldName = 'MainCategory'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          OnGetDisplayText = tvOptionsMainCategoryGetDisplayText
          GroupIndex = 1
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvOptionsSortOrder: TcxGridDBColumn
          Caption = 'Options Sort Order'
          DataBinding.FieldName = 'SortOrder'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 1
          Properties.DisplayFormat = '0.0'
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvOptionsLocation: TcxGridDBColumn
          DataBinding.FieldName = 'Location'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 96
        end
        object tvOptionsOptionCode: TcxGridDBColumn
          Caption = 'Option Code'
          DataBinding.FieldName = 'OptionCode'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 110
        end
        object tvOptionsProjectRoomID: TcxGridDBColumn
          Caption = 'Project Room ID'
          DataBinding.FieldName = 'ProjectRoomID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          VisibleForCustomization = False
          Width = 55
        end
        object tvOptionsDescription: TcxGridDBColumn
          DataBinding.FieldName = 'Description'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taLeftJustify
          Width = 344
        end
        object tvOptionsProcessingNotes: TcxGridDBColumn
          Caption = 'Processing Notes'
          DataBinding.FieldName = 'ProcessingNotes'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          HeaderAlignmentHorz = taCenter
          Width = 424
        end
        object tvOptionsSpecSheet: TcxGridDBColumn
          Caption = 'Spec Sheet'
          DataBinding.FieldName = 'SpecSheet'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxHyperLinkEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.UsePrefix = upNever
          HeaderAlignmentHorz = taCenter
          Width = 278
        end
      end
      object lvOptions: TcxGridLevel
        GridView = tvOptions
      end
    end
  end
  object dsProjectInfo: TDataSource
    DataSet = qryProjectInfo
    Left = 888
    Top = 65
  end
  object qryProjectInfo: TFDQuery
    Connection = dmProjectPlansAmendments.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9'P.ID'
      #9',P.BuilderID'
      #9',C.Name As BuilderName'
      #9',P.ProjectName'
      #9',BP.Description AS ProgramName'
      'FROM mpcs.dbo.ProductProjects P'
      #9'LEFT OUTER JOIN mpcs.dbo.Contractor C ON C.ID = P.BuilderID'
      
        #9'LEFT OUTER JOIN CompanyOptions.dbo.BuilderProgram BP ON BP.ID =' +
        ' P.OptionsProgramID'
      'WHERE P.ID = :ProjectID')
    Left = 840
    Top = 64
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 432
    Top = 16
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Component = grdOptions
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 500
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageFooter.CenterTitle.Strings = (
        '[Date & Time Printed]')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object SaveDialog1: TSaveDialog
    Left = 368
    Top = 169
  end
  object ActionList1: TActionList
    Images = dmProjectPlansAmendments.ButtonImageList
    OnUpdate = ActionList1Update
    Left = 480
    Top = 16
    object acSave: TAction
      Caption = 'Save'
      Hint = 'Save Changes'
      ImageIndex = 0
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Caption = 'Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 1
      OnExecute = acCancelExecute
    end
  end
  object datProjectOptions: TFDQuery
    CachedUpdates = True
    Connection = dmProjectPlansAmendments.conMPCS
    UpdateOptions.UpdateTableName = 'CompanyOptions.dbo.ProjectOptions'
    SQL.Strings = (
      'DECLARE @PROJECTID INT  = :ProjectID'
      'SELECT '
      #9'PO.ID'
      #9',PO.SortOrder'
      #9',PO.OptionCode'
      #9',PO.ProjectRoomID'
      #9',PO.Description'
      #9',PO.ProcessingNotes'
      #9',PO.SpecSheet'
      #9',GC.GeneralSort'
      
        #9',FORMAT(GC.GeneralSort,'#39'0'#39')+'#39' - '#39'+GC.Description AS GeneralCate' +
        'gory'
      #9',MC.MainSort'
      #9',FORMAT(MC.MainSort, '#39'00'#39')+'#39' - '#39'+MC.Description AS MainCategory'
      '--'#9',MC.Description AS MainCategory'
      #9',PR.Description AS Location'
      'FROM CompanyOptions.dbo.ProjectOptions PO'
      
        #9'INNER JOIN CompanyOptions.dbo.BuilderOptions BO ON BO.ID = PO.B' +
        'uilderOptionsID'
      #9'INNER JOIN CompanyOptions.dbo.Options O ON O.ID = BO.OptionID'
      
        #9'INNER JOIN CompanyOptions.dbo.OptionsAllCategories AC ON AC.ID ' +
        '= O.CategoriesID'
      
        #9'INNER JOIN CompanyOptions.dbo.OptionGeneralCategories GC ON GC.' +
        'ID = AC.GeneralCategoryID'
      
        #9'INNER JOIN CompanyOptions.dbo.OptionMainCategories MC ON MC.ID ' +
        '= AC.MainCategoryID'
      
        #9'LEFt OUTER JOIN CompanyOptions.dbo.ProjectRooms PR ON PR.ID = P' +
        'O.ProjectRoomID AND PR.ProjectID = Po.ProjectID'
      'WHERE PO.ProjectID = @PROJECTID '
      #9'AND PO.Disabled IS NULL'
      'ORDER BY GC.GeneralSort')
    Left = 472
    Top = 169
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 339
      end>
  end
  object dsProjectOptions: TDataSource
    DataSet = datProjectOptions
    Left = 504
    Top = 169
  end
end

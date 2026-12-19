object frmCabinetOptionsProgramDEF: TfrmCabinetOptionsProgramDEF
  Left = 0
  Top = 0
  Caption = 'Cabinet Options Program'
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
      Width = 211
      Height = 39
      Align = alLeft
      AutoSize = True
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
    end
    object btnOptionsProgramRules: TcxButton
      Left = 1600
      Top = 10
      Width = 145
      Height = 25
      Caption = 'Options Program Rules'
      TabOrder = 1
      OnClick = btnOptionsProgramRulesClick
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
    Caption = 'Cabinet Options Program'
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
        OnDblClick = tvOptionsDblClick
        OnEditing = tvOptionsEditing
        DataController.DataSource = dsOptions
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Position = spFooter
          end
          item
            Format = ',0'
            Kind = skSum
            Position = spFooter
            Column = tvOptionsChoice1Count
          end
          item
            Format = ',0'
            Kind = skSum
            Position = spFooter
            Column = tvOptionsChoice2Count
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
          end
          item
            Format = ',0'
            Kind = skSum
            Column = tvOptionsChoice1Count
          end
          item
            Format = ',0'
            Kind = skSum
            Column = tvOptionsChoice2Count
          end>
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
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvOptionsProjectID: TcxGridDBColumn
          Caption = 'Project ID'
          DataBinding.FieldName = 'ProjectID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvOptionsProjectOptionsID: TcxGridDBColumn
          Caption = 'Project Options ID'
          DataBinding.FieldName = 'ProjectOptionsID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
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
        object tvOptionsSortOrder: TcxGridDBColumn
          Caption = 'Main Cate. Sort Order'
          DataBinding.FieldName = 'SortOrder'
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
        object tvOptionsChoiceType: TcxGridDBColumn
          Caption = 'Choice Type'
          DataBinding.FieldName = 'ChoiceType'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          VisibleForCustomization = False
          Width = 75
        end
        object tvOptionsGeneralCategory: TcxGridDBColumn
          Caption = 'General Category'
          DataBinding.FieldName = 'GeneralCategory'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          OnGetDisplayText = tvOptionsGeneralCategoryGetDisplayText
          GroupIndex = 0
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvOptionsMainCategory: TcxGridDBColumn
          DataBinding.FieldName = 'MainCategory'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          VisibleForCustomization = False
          Width = 150
        end
        object tvOptionsBuilderSubCategory: TcxGridDBColumn
          Caption = 'Builder Sub Category'
          DataBinding.FieldName = 'BuilderSubCategory'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvOptionsOptionsMainCategory: TcxGridDBColumn
          Caption = 'Main Category'
          DataBinding.FieldName = 'MainCategory'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          OnGetDisplayText = tvOptionsOptionsMainCategoryGetDisplayText
          GroupIndex = 1
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvOptionsOptionCode: TcxGridDBColumn
          Caption = 'Option Code'
          DataBinding.FieldName = 'OptionCode'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 95
        end
        object tvOptionsOptionsSubCategory: TcxGridDBColumn
          Caption = 'Sub Category'
          DataBinding.FieldName = 'OptionsSubCategory'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 200
        end
        object tvOptionsDescription: TcxGridDBColumn
          DataBinding.FieldName = 'Description'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taLeftJustify
          Width = 300
        end
        object tvOptionsChoice1: TcxGridDBColumn
          Caption = 'Choice #1'
          DataBinding.FieldName = 'Choice1'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 300
        end
        object tvOptionsChoice1Count: TcxGridDBColumn
          Caption = '# of Choice1'
          DataBinding.FieldName = 'Choice1Count'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvOptionsChoice2: TcxGridDBColumn
          Caption = 'Choice #2'
          DataBinding.FieldName = 'Choice2'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 300
        end
        object tvOptionsChoice2Count: TcxGridDBColumn
          Caption = '# of Choice2'
          DataBinding.FieldName = 'Choice2Count'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvOptionsProjectRoom: TcxGridDBColumn
          Caption = 'Location'
          DataBinding.FieldName = 'ProjectRoom'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 110
        end
        object tvOptionsPrice: TcxGridDBColumn
          DataBinding.FieldName = 'Price'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = '$,0;($,0)'
          HeaderAlignmentHorz = taCenter
          Width = 72
        end
        object tvOptionsUOM: TcxGridDBColumn
          Caption = 'Price UOM'
          DataBinding.FieldName = 'UOM'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 60
        end
        object tvOptionsPricingDescription: TcxGridDBColumn
          Caption = 'Pricing Desc.'
          DataBinding.FieldName = 'PricingDescription'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 250
        end
        object tvOptionsOptionsSortOrder: TcxGridDBColumn
          Caption = 'Options Sort Order'
          DataBinding.FieldName = 'OptionsSortOrder'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          SortIndex = 1
          SortOrder = soAscending
          Width = 65
        end
        object tvOptionsHasQty: TcxGridDBColumn
          Caption = 'Has Qty'
          DataBinding.FieldName = 'HasQty'
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.Alignment = taCenter
          Properties.NullStyle = nssUnchecked
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvOptionsHasLocation: TcxGridDBColumn
          Caption = 'Has Location'
          DataBinding.FieldName = 'HasLocation'
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.Alignment = taCenter
          Properties.NullStyle = nssUnchecked
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvOptionsInActiveDate: TcxGridDBColumn
          Caption = 'InActive Date'
          DataBinding.FieldName = 'InActiveDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvOptionsPRocessingNotes: TcxGridDBColumn
          Caption = 'Processing Notes'
          DataBinding.FieldName = 'ProcessingNotes'
          PropertiesClassName = 'TcxMemoProperties'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 350
        end
        object tvOptionsOptionFeatures: TcxGridDBColumn
          Caption = 'Option Features'
          DataBinding.FieldName = 'OptionFeatures'
          PropertiesClassName = 'TcxMemoProperties'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 300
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
  object dsOptions: TDataSource
    DataSet = qryOptions
    Left = 464
    Top = 336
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
      PrinterPage.GrayShading = True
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
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = grdOptions
    PopupMenus = <>
    Left = 176
    Top = 449
  end
  object qryOptions: TFDQuery
    Connection = dmProjectPlansAmendments.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @PROJECTID INT = :ProjectID'
      'SELECT PO.ID'
      #9',PO.ProjectID'
      #9',PO.ID AS ProjectOptionsID'
      #9',O.ID AS OptionID'
      
        '  '#9',FORMAT(GC.GeneralSort,'#39'0'#39')+'#39' - '#39'+GC.Description AS GeneralCa' +
        'tegory'
      
        #9',FORMAT(MC.MainSort, '#39'00'#39')+'#39' - '#39'+MC.Description AS MainCategory' +
        #9
      '        ,MC.ChoiceType'
      '-- '#9',GC.Description AS GeneralCategory'
      #9',MC.MainSort'
      '--'#9',MC.Description AS MainCategory'
      #9',OSC.Description AS OptionsSubCategory'
      #9',BSC.Description AS BuilderSubCategory'
      #9',PO.OptionCode'
      #9',PO.Description'
      #9',PO.HasQty'
      #9',PO.HasLocation'
      #9',PO.InActiveDate'
      #9',PO.Price'
      #9',UOM.Description AS UOM'
      #9',PO.PricingDescription'
      #9',PO.SortOrder AS OptionsSortOrder'
      #9',REPLACE(CASE '
      #9#9'WHEN MC.ChoiceType = '#39'Wood / Finish'#39' THEN'
      
        #9#9#9'(SELECT ISNULL(WT.Description,'#39#39')+'#39'-'#39'+ISNULL(F.Description,'#39#39 +
        ') +'#39';'#39' '
      #9#9#9' FROM CompanyOptions.dbo.ProjectFinishChoices1 FC1 '
      
        #9#9#9#9'LEFT OUTER JOIN mpcs.dbo.ChoiceWoodTypes WT ON WT.ID = FC1.W' +
        'oodTypeID'
      
        #9#9#9#9'LEFT OUTER JOIN mpcs.dbo.ChoiceFinishes F ON F.ID = FC1.Fini' +
        'shID'
      
        #9#9#9' WHERE FC1.ProjectID = PO.ProjectID AND FC1.ProjectOptionsID ' +
        '= PO.ID'
      
        #9#9#9' GROUP BY ISNULL(WT.Description,'#39#39')+'#39'-'#39'+ISNULL(F.Description,' +
        #39#39') FOR XML PATH('#39#39'))'
      #9#9'WHEN MC.ChoiceType = '#39'Hardware'#39' THEN '
      
        #9#9#9'(SELECT ISNULL(HST.Description,'#39#39')+'#39' '#39'+ISNULL(HA.Description,' +
        #39#39')+'#39'-'#39'+ISNULL(HSS.Description,'#39#39')+'#39'-'#39'+ISNULL(HSC.Description,'#39#39 +
        ') +'#39';'#39' '
      #9#9#9' FROM CompanyOptions.dbo.ProjectHardwareChoices1 HC1 '
      
        #9#9#9#9'LEFT OUTER JOIN mpcs.dbo.ChoiceHardwareStyles HST ON HST.ID ' +
        '= HC1.StyleID'
      
        #9#9#9#9'LEFT OUTER JOIN mpcs.dbo.ChoiceHardwareSizes HSS ON HSS.ID =' +
        ' HC1.SizeID'
      
        #9#9#9#9'LEFT OUTER JOIN mpcs.dbo.ChoiceHardwareCenters HSC ON HSC.ID' +
        ' = HC1.CenterID'
      
        #9#9#9#9'LEFT OUTER JOIN mpcs.dbo.ChoiceHardwareApplications HA ON HA' +
        '.ID = HST.HardwareApplicationID'
      
        #9#9#9' WHERE HC1.ProjectID = PO.ProjectID AND HC1.ProjectOptionsID ' +
        '= PO.ID'
      
        #9#9#9' GROUP BY ISNULL(HST.Description,'#39#39')+'#39' '#39'+ISNULL(HA.Descriptio' +
        'n,'#39#39')+'#39'-'#39'+ISNULL(HSS.Description,'#39#39')+'#39'-'#39'+ISNULL(HSC.Description,' +
        #39#39') FOR XML PATH('#39#39'))'
      #9#9'ELSE NULL END, '#39';'#39',CHAR(10)) AS Choice1'
      ''
      #9',REPLACE(CASE '
      #9#9'WHEN MC.ChoiceType = '#39'Wood / Finish'#39' THEN'
      #9#9#9'(SELECT ISNULL(DS.Description,'#39#39') +'#39';'#39' '
      #9#9#9' FROM CompanyOptions.dbo.ProjectFinishChoices2 FC2 '
      
        #9#9#9#9'LEFT OUTER JOIN mpcs.dbo.ChoiceDoorStyles DS ON DS.ID = FC2.' +
        'DoorStyleID'
      
        #9#9#9'WHERE FC2.ProjectID = PO.ProjectID AND FC2.ProjectOptionsID =' +
        ' PO.ID'
      #9#9#9'GROUP BY ISNULL(DS.Description,'#39#39') FOR XML PATH('#39#39'))'
      ''
      #9#9'WHEN MC.ChoiceType = '#39'Hardware'#39' THEN '
      #9#9#9'(SELECT ISNULL(HSF.Description,'#39#39') +'#39';'#39'  '
      #9#9#9' FROM CompanyOptions.dbo.ProjectHardwareChoices2 HC2'
      
        #9#9#9#9'LEFT OUTER JOIN mpcs.dbo.ChoiceHardwareFinishes HSF ON HSF.I' +
        'D = HC2.FinishID'
      
        #9#9#9' WHERE HC2.ProjectID = PO.ProjectID AND HC2.ProjectOptionsID ' +
        '= PO.ID'
      #9#9#9' GROUP BY ISNULL(HSF.Description,'#39#39') FOR XML PATH('#39#39')) '
      #9#9'ELSE NULL END,'#39';'#39',CHAR(10)) AS Choice2'
      ''
      #9',AC.SubCategoryID AS OptionsSubCategoryID'
      #9',PO.BuilderSubCategoryID'
      #9',PR.Description AS ProjectRoom'
      ''
      #9',CASE '
      #9#9'WHEN MC.ChoiceType = '#39'Wood / Finish'#39' THEN'
      #9#9#9'(SELECT COUNT(*)'
      #9#9#9' FROM CompanyOptions.dbo.ProjectFinishChoices1 FC1 '
      
        #9#9#9#9'LEFT OUTER JOIN mpcs.dbo.ChoiceWoodTypes WT ON WT.ID = FC1.W' +
        'oodTypeID'
      
        #9#9#9#9'LEFT OUTER JOIN mpcs.dbo.ChoiceFinishes F ON F.ID = FC1.Fini' +
        'shID'
      #9#9#9' WHERE FC1.ProjectOptionsID = PO.ID)'
      ''
      #9#9'WHEN MC.ChoiceType = '#39'Hardware'#39' THEN '
      #9#9#9'(SELECT COUNT(*) '
      #9#9#9' FROM CompanyOptions.dbo.ProjectHardwareChoices1 HC1 '
      
        #9#9#9#9'LEFT OUTER JOIN mpcs.dbo.ChoiceHardwareStyles HST ON HST.ID ' +
        '= HC1.StyleID'
      
        #9#9#9#9'LEFT OUTER JOIN mpcs.dbo.ChoiceHardwareSizes HSS ON HSS.ID =' +
        ' HC1.SizeID'
      
        #9#9#9#9'LEFT OUTER JOIN mpcs.dbo.ChoiceHardwareCenters HSC ON HSC.ID' +
        ' = HC1.CenterID'
      
        #9#9#9#9'LEFT OUTER JOIN mpcs.dbo.ChoiceHardwareApplications HA ON HA' +
        '.ID = HST.HardwareApplicationID'
      
        #9#9#9' WHERE HC1.ProjectID = PO.ProjectID AND HC1.ProjectOptionsID ' +
        '= PO.ID)'
      #9#9'ELSE NULL END AS Choice1Count'
      ''
      #9',CASE '
      #9#9'WHEN MC.ChoiceType = '#39'Wood / Finish'#39' THEN'
      #9#9#9'(SELECT COUNT(*) '
      #9#9#9' FROM CompanyOptions.dbo.ProjectFinishChoices2 FC2 '
      
        #9#9#9#9'INNER JOIN mpcs.dbo.ChoiceDoorStyles DS ON DS.ID = FC2.DoorS' +
        'tyleID'
      
        #9#9#9'WHERE FC2.ProjectID = PO.ProjectID AND FC2.ProjectOptionsID =' +
        ' PO.ID)'
      ''
      #9#9'WHEN MC.ChoiceType = '#39'Hardware'#39' THEN '
      #9#9#9'(SELECT COUNT(*)  '
      #9#9#9' FROM CompanyOptions.dbo.ProjectHardwareChoices2 HC2'
      
        #9#9#9#9'INNER JOIN mpcs.dbo.ChoiceHardwareFinishes HSF ON HSF.ID = H' +
        'C2.FinishID'
      
        #9#9#9' WHERE HC2.ProjectID = PO.ProjectID AND HC2.ProjectOptionsID ' +
        '= PO.ID) '
      #9#9'ELSE NULL END AS Choice2Count'
      #9',PO.ProcessingNotes'
      ' '#9',PO.OptionFeatures'
      'FROM CompanyOptions.dbo.ProjectOptions PO'
      
        #9'INNER JOIN CompanyOptions.dbo.BuilderOptions BO ON BO.ID = PO.B' +
        'uilderOptionsID'
      #9'INNER JOIN CompanyOptions.dbo.Options O ON O.ID = BO.OptionID'
      
        #9'INNER JOIN CompanyOptions.dbo.OptionsAllCategories AC ON AC.ID ' +
        '= O.CategoriesID'
      
        #9'LEFT OUTER JOIN CompanyOptions.dbo.OptionGeneralCategories GC O' +
        'N GC.ID = AC.GeneralCategoryID'
      
        #9'LEFT OUTER JOIN CompanyOptions.dbo.OptionMainCategories MC ON M' +
        'C.ID = AC.MainCategoryID'
      
        #9'LEFT OUTER JOIN CompanyOptions.dbo.OptionSubCategories OSC ON O' +
        'SC.ID = AC.SubCategoryID'
      
        #9'LEFT OUTER JOIN CompanyOptions.dbo.BuilderSubCategories BSC ON ' +
        'BSC.ID = PO.BuilderSubCategoryID'
      #9'LEFT OUTER JOIN mpcs.dbo.PricingUOM UOM ON UOM.ID = PO.UOMID'
      
        #9'LEFT OUTER JOIN CompanyOptions.dbo.ProjectRooms PR ON PR.ID = P' +
        'O.ProjectRoomID'
      'WHERE PO.ProjectID = @PROJECTID '
      '')
    Left = 464
    Top = 273
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 339
      end>
  end
  object SaveDialog1: TSaveDialog
    Left = 600
    Top = 289
  end
end

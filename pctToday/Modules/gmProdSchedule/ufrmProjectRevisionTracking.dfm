object frmProjectRevisionTracking: TfrmProjectRevisionTracking
  Left = 0
  Top = 0
  Caption = 'Project Revision Tracking'
  ClientHeight = 833
  ClientWidth = 902
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 15
  object pnlJobInfo: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 902
    Height = 216
    Align = alTop
    Buttons = []
    Caption = 'Job Information:'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    Locked = True
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    object Label4: TLabel
      Left = 350
      Top = 120
      Width = 48
      Height = 15
      Caption = 'Architect'
    end
    object Label20: TLabel
      Left = 352
      Top = 149
      Width = 46
      Height = 15
      Caption = 'Designer'
    end
    object lblJobnum: TcxLabel
      Left = 46
      Top = 31
      Caption = 'Job #'
      ParentColor = False
      Style.Color = clBtnFace
      Properties.Alignment.Horz = taRightJustify
      Transparent = True
      AnchorX = 78
    end
    object edJobnum: TcxDBTextEdit
      Left = 84
      Top = 30
      DataBinding.DataField = 'JobNum'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Style.BorderColor = clWindowFrame
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clWindow
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clWindowText
      Style.TransparentBorder = True
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 75
    end
    object lblPart: TcxLabel
      Left = 197
      Top = 31
      Caption = 'Part'
      Transparent = True
    end
    object lblContractor: TcxLabel
      Left = 17
      Top = 60
      Caption = 'Contractor'
      ParentColor = False
      Style.Color = clBtnFace
      Properties.Alignment.Horz = taRightJustify
      Transparent = True
      AnchorX = 78
    end
    object edtContractor: TcxDBTextEdit
      Left = 84
      Top = 59
      TabStop = False
      DataBinding.DataField = 'Contractor'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      Width = 190
    end
    object lblJobName: TcxLabel
      Left = 21
      Top = 87
      Caption = 'Job Name'
      ParentColor = False
      Style.Color = clBtnFace
      Properties.Alignment.Horz = taRightJustify
      Transparent = True
      AnchorX = 78
    end
    object edJobName: TcxDBTextEdit
      Left = 84
      Top = 88
      TabStop = False
      DataBinding.DataField = 'Job_Name'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 6
      Width = 190
    end
    object edPart: TcxDBTextEdit
      Left = 228
      Top = 30
      DataBinding.DataField = 'Part'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Style.BorderColor = clWindowFrame
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clWindow
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clWindowText
      Style.TransparentBorder = True
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 7
      Width = 46
    end
    object cxLabel1: TcxLabel
      Left = 7
      Top = 118
      Caption = 'Job Location'
      ParentColor = False
      Style.Color = clBtnFace
      Properties.Alignment.Horz = taRightJustify
      Transparent = True
      AnchorX = 78
    end
    object edJobLocation: TcxDBTextEdit
      Left = 84
      Top = 117
      TabStop = False
      DataBinding.DataField = 'Job_Location'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 9
      Width = 190
    end
    object cxLabel2: TcxLabel
      Left = 45
      Top = 147
      Caption = 'Stage'
      ParentColor = False
      Style.Color = clBtnFace
      Properties.Alignment.Horz = taRightJustify
      Transparent = True
      AnchorX = 78
    end
    object cxLabel3: TcxLabel
      Left = 343
      Top = 31
      Caption = '# of Units'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edNumUnits: TcxDBTextEdit
      Left = 404
      Top = 30
      DataBinding.DataField = 'Number_Of_Units'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 12
      Width = 100
    end
    object cxLabel4: TcxLabel
      Left = 342
      Top = 60
      Caption = '# of Plans'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edNumPlans: TcxDBTextEdit
      Left = 404
      Top = 59
      DataBinding.DataField = 'NumOfPlans'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 14
      Width = 100
    end
    object edNumModels: TcxDBTextEdit
      Left = 404
      Top = 88
      DataBinding.DataField = 'NumOfModels'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 15
      Width = 100
    end
    object cxLabel6: TcxLabel
      Left = 331
      Top = 89
      Caption = '# of Models'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object dbModelHome: TcxDBDateEdit
      Left = 731
      Top = 88
      DataBinding.DataField = 'ModelHomeStart'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      StyleDisabled.TextColor = clWindowText
      TabOrder = 17
      Width = 100
    end
    object cxLabel7: TcxLabel
      Left = 624
      Top = 89
      Caption = 'Model Home Start'
      ParentColor = False
      Style.Color = clBtnFace
      Properties.Alignment.Horz = taRightJustify
      Transparent = True
      AnchorX = 725
    end
    object cxLabel11: TcxLabel
      Left = 617
      Top = 31
      Caption = 'Home Sq. Ft. Range'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edHomeRange: TcxDBTextEdit
      Left = 731
      Top = 30
      DataBinding.DataField = 'HomeSqFtRange'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 20
      Width = 100
    end
    object cxLabel12: TcxLabel
      Left = 609
      Top = 60
      Caption = 'Est. Sales Price Range'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edSalesRange: TcxDBTextEdit
      Left = 731
      Top = 59
      DataBinding.DataField = 'SalesPriceRange'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 22
      Width = 100
    end
    object cbProdSalesInitial: TcxDBComboBox
      Left = 731
      Top = 117
      DataBinding.DataField = 'ProposalSalesInitial'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.Items.Strings = (
        'JB'
        'PT')
      StyleDisabled.TextColor = clWindowText
      TabOrder = 23
      Width = 100
    end
    object cxLabel14: TcxLabel
      Left = 623
      Top = 118
      Caption = 'Project Sales Initial'
      ParentColor = False
      Style.Color = clBtnFace
      Properties.Alignment.Horz = taRightJustify
      Transparent = True
      AnchorX = 725
    end
    object edtArchitect: TcxDBTextEdit
      Left = 404
      Top = 117
      TabStop = False
      DataBinding.DataField = 'Architect'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 25
      Width = 190
    end
    object edtDesigner: TcxDBTextEdit
      Left = 404
      Top = 146
      TabStop = False
      DataBinding.DataField = 'Designer'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 26
      Width = 190
    end
    object cxLabel40: TcxLabel
      Left = 2
      Top = 176
      Caption = 'Project Name'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edtStage: TcxDBTextEdit
      Left = 84
      Top = 146
      TabStop = False
      DataBinding.DataField = 'Stage'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 28
      Width = 190
    end
    object edtProjectName: TcxDBTextEdit
      Left = 84
      Top = 175
      TabStop = False
      DataBinding.DataField = 'ProjectName'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 29
      Width = 190
    end
  end
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 902
    Height = 41
    Align = alTop
    TabOrder = 1
    ExplicitWidth = 898
    object pnlProductLine: TPanel
      Left = 716
      Top = 1
      Width = 185
      Height = 39
      Align = alRight
      Caption = 'Window Covering'
      Color = clBlue
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -19
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentBackground = False
      ParentFont = False
      TabOrder = 0
      ExplicitLeft = 712
    end
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 133
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmProdSchedule.imgList
      ParentShowHint = False
      ShowHint = True
      TabOrder = 1
      object Separator1: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'Separator1'
        Style = tbsSeparator
      end
      object btnCollapse: TPCTCollapseAll
        Left = 8
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'btnCollapse'
        ImageIndex = 7
        ParentShowHint = False
        ShowHint = True
        GridLink = grdTracking
      end
      object btnExpand: TPCTExpandAll
        Left = 47
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'btnExpand'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        GridLink = grdTracking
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
        ImageIndex = 35
        OnClick = btnNewClick
      end
    end
  end
  object pnlTracking: TJvCaptionPanel
    Left = 0
    Top = 257
    Width = 902
    Height = 576
    Align = alClient
    Buttons = []
    Caption = 'Revision Tracking'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    ExplicitWidth = 898
    ExplicitHeight = 575
    object grdTracking: TcxGrid
      Left = 1
      Top = 24
      Width = 894
      Height = 545
      Align = alClient
      TabOrder = 0
      ExplicitWidth = 890
      ExplicitHeight = 544
      object tvTracking: TcxGridDBTableView
        OnDblClick = tvTrackingDblClick
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnEditing = tvTrackingEditing
        DataController.DataSource = dsTracking
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'KeyID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmProdSchedule.styOddRow
        OnCustomDrawColumnHeader = tvTrackingCustomDrawColumnHeader
        object tvTrackingKeyID: TcxGridDBColumn
          DataBinding.FieldName = 'KeyID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          VisibleForCustomization = False
          Width = 55
        end
        object tvTrackingJobID: TcxGridDBColumn
          DataBinding.FieldName = 'JobID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvTrackingProductLineID: TcxGridDBColumn
          Caption = 'Product Line ID'
          DataBinding.FieldName = 'ProductLineID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvTrackingCategoryID: TcxGridDBColumn
          Caption = 'Category ID'
          DataBinding.FieldName = 'CategoryID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvTrackingSequence: TcxGridDBColumn
          DataBinding.FieldName = 'Sequence'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvTrackingCategoryName: TcxGridDBColumn
          Caption = 'Category Name'
          DataBinding.FieldName = 'CategoryName'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 120
        end
        object tvTrackingSortedCategoryName: TcxGridDBColumn
          Caption = 'Category Name'
          DataBinding.FieldName = 'SortedCategoryName'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          GroupIndex = 0
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soAscending
          Width = 150
        end
        object tvTrackingRevision: TcxGridDBColumn
          Caption = 'Rev #'
          DataBinding.FieldName = 'Revision'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          HeaderAlignmentHorz = taCenter
          SortIndex = 1
          SortOrder = soDescending
          Width = 55
        end
        object tvTrackingProductLine: TcxGridDBColumn
          Caption = 'Product Line'
          DataBinding.FieldName = 'ProductLine'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvTrackingRevisionChanges: TcxGridDBColumn
          Caption = 'Description of Changes'
          DataBinding.FieldName = 'RevisionChanges'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxMemoProperties'
          HeaderAlignmentHorz = taCenter
          Width = 250
        end
        object tvTrackingAppliedToo: TcxGridDBColumn
          Caption = 'Const. Rev Applied Too'
          DataBinding.FieldName = 'AppliedToo'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxMemoProperties'
          HeaderAlignmentHorz = taCenter
          Width = 250
        end
        object tvTrackingRevisionStatus: TcxGridDBColumn
          Caption = 'Revision Status'
          DataBinding.FieldName = 'RevisionStatus'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvTrackingLoggedBy: TcxGridDBColumn
          Caption = 'Logged By'
          DataBinding.FieldName = 'LoggedBy'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvTrackingLoggedDate: TcxGridDBColumn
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
      object lvTracking: TcxGridLevel
        GridView = tvTracking
      end
    end
  end
  object qryJobInfo: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9' JD.ID'#13#10#9',JD.JobNum'#13#10#9',JD.Part'#13#10#9',JD.Sales_Initial'#13#10#9',' +
      'JD.Job_Name'#13#10#9',JD.ContractorID'#13#10#9',C.Name AS Contractor'#13#10#9',JD.Arc' +
      'hitectID'#13#10#9',A.Name AS Arcitect'#13#10#9',JD.DesignerID'#13#10#9',D.Name AS Des' +
      'igner'#13#10#9',JD.Job_Location'#13#10#9',JD.JobFolderLink'#13#10#9',CTL.Number_Of_Un' +
      'its'#13#10#9',PR.NumOfPlans'#13#10#9',PR.NumOfModels'#13#10#9',PR.HomeSqFtRange'#13#10#9',PR' +
      '.SalesPriceRange'#13#10#9',PR.ModelHomeStart'#13#10#9',PR.ProposalSalesInitial' +
      #13#10#9',CTL.bidtype'#13#10#9',CTL.bidlogtype'#13#10#9',CTL.Street_Num'#13#10#9',CTL.Stree' +
      't_Name'#13#10#9',CTL.SuitePOBox'#13#10#9',CTL.CustomerJobStatus'#13#10#9',CTL.State'#13#10 +
      #9',CTL.Zip'#13#10#9',CTL.Comments'#13#10#9',CTL.LFbid'#13#10#9',CTL.bidsubmitted'#13#10#9',CT' +
      'L.bidamount'#13#10#9',CTL.Closet_Bid'#13#10#9',CTL.Closet_Bid_Amount'#13#10#9',CTL.lo' +
      'ggedin'#13#10#9',CTL.LoggedInBy'#13#10#9',CASE '#13#10#9#9'WHEN Shipped IS NOT NULL TH' +
      'EN '#39'6 - Shipped'#39#13#10#9#9'WHEN Finalized_Sales IS NOT NULL THEN '#39'5 - M' +
      'anufacturing'#39#13#10#9#9'WHEN Green_Folder_Completed IS NOT NULL THEN '#39'4' +
      ' - Green Folder Complete'#39#13#10#9#9'WHEN pd_POApproval IS NULL AND Fina' +
      'l_Field_Measure IS NULL THEN '#39'3 - Order Processing'#39#13#10#9#9'WHEN pd_C' +
      'onstructionReleaseDate IS NOT NULL THEN '#39'2 - Released'#39#13#10#9#9'WHEN p' +
      'd_ConstructionReleaseDate IS NULL THEN '#39'1 - Unreleased'#39#13#10#9'ELSE '#39 +
      'No Stage'#39' END AS Stage'#13#10#9',PP.ProjectName'#13#10'FROM PCJobData JD'#13#10#9'IN' +
      'NER JOIN customteamlog CTL ON CTL.jobnum = JD.ID'#13#10#9'LEFT OUTER JO' +
      'IN Contractor C ON C.ID = JD.ContractorID'#13#10#9'LEFT OUTER JOIN Cont' +
      'ractor A ON A.ID = JD.ArchitectID'#13#10#9'LEFT OUTER JOIN Contractor D' +
      ' ON D.ID = JD.DesignerID'#13#10#9'LEFT OUTER JOIN ProductProjects PP ON' +
      ' PP.ID = JD.ProjectID'#13#10#9'LEFT OUTER JOIN Production_Process PR ON' +
      ' PR.JobID = JD.ID'#13#10'WHERE JD.ID = :JobID'#13#10
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 19
        Size = 19
        Value = 3989130000c
      end>
    Left = 626
    Top = 206
  end
  object dsJobInfo: TDataSource
    DataSet = qryJobInfo
    Left = 658
    Top = 205
  end
  object qryTracking: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    AfterOpen = qryTrackingAfterOpen
    CommandText = 
      'DECLARE @JOBID INT = :JobID'#13#10#13#10'DECLARE @TABLE TABLE '#13#10#9'(JobID IN' +
      'T'#13#10#9',ProductLineID INT'#13#10#9',ProductLine VARCHAR(150)'#13#10#9',CategoryID' +
      ' INT'#13#10#9',CategoryName VARCHAR(150)'#13#10#9',RevisionChanges VARCHAR(500' +
      ')'#13#10#9',AppliedToo VARCHAR(500)'#13#10#9',Sequence INT'#13#10#9',Revision INT'#13#10#9',' +
      'RevisionStatus VARCHAR(150)'#13#10#9',LoggedBy VARCHAR(50)'#13#10#9',LoggedDat' +
      'e DATETIME)'#13#10#13#10'INSERT INTO @TABLE'#13#10'SELECT '#13#10#9'PR.JobID'#13#10#9',PR.Prod' +
      'uctLineID'#13#10#9',PL.ProductLine'#13#10#9',PR.CategoryID'#13#10#9',C.Name AS Catego' +
      'ryName'#13#10#9',PR.RevisionChanges'#13#10#9',PR.AppliedToo'#13#10#9',C.Sequence'#13#10#9',P' +
      'R.Revision'#13#10#9',S.Description AS RevisionStatus'#13#10#9',PR.LoggedBy'#13#10#9',' +
      'PR.LoggedDate'#13#10#9'--,T.JobID'#13#10'FROM ProjectRevisions PR'#13#10#9'LEFT OUTE' +
      'R JOIN ProjectRevisionCategories C ON C.ID = PR.CategoryID AND C' +
      '.ProductLineID = PR.ProductLineID'#13#10#9'LEFT OUTER JOIN ProjectRevis' +
      'ionStatus S ON S.ID = PR.RevisionStatusID'#13#10#9'LEFT OUTER JOIN Prod' +
      'uctLine PL ON PL.ID = C.ProductLineID'#13#10'WHERE PR.JobID = @JOBID'#13#10 +
      #13#10'--INSERT INTO @TABLE (JobID, ProductLineID, ProductLine, Categ' +
      'oryID, CategoryName, Sequence)'#13#10'--SELECT @JOBID, C.ProductLineID' +
      ', PL.ProductLine, C.ID, C.Name, C.Sequence --, T.JobID'#13#10'--FROM P' +
      'rojectRevisionCategories C'#13#10'--'#9'LEFT OUTER JOIN ProductLine PL ON' +
      ' PL.ID = C.ProductLineID'#13#10'--'#9'LEFT OUTER JOIN @TABLE T ON T.Produ' +
      'ctLineID = C.ProductLineID AND T.CategoryID = C.ID AND T.Sequenc' +
      'e = C.Sequence'#13#10'--WHERE T.JobID IS NULL'#9#9#13#10#13#10'SELECT '#13#10#9'CAST(Cate' +
      'goryID AS VARCHAR(10)) + CAST(ISNULL(Sequence,0) AS VARCHAR(10))' +
      ' + CAST(ISNULL(Revision,0) AS VARCHAR(10)) AS KeyID'#13#10#9',FORMAT(IS' +
      'NULL(Sequence,0),'#39'00'#39') + '#39' - '#39'+CategoryName AS SortedCategoryNam' +
      'e '#13#10#9',* '#13#10'FROM @TABLE '#13#10#13#10#13#10
    Parameters = <
      item
        Name = 'JobID'
        DataType = ftInteger
        Size = 6
        Value = 406706
      end>
    Left = 420
    Top = 406
  end
  object dsTracking: TDataSource
    DataSet = qryTracking
    Left = 420
    Top = 462
  end
end

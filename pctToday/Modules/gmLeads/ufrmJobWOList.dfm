object frmJobWOList: TfrmJobWOList
  Left = 2088
  Top = 127
  Caption = 'Company Errors for Job #'
  ClientHeight = 775
  ClientWidth = 1635
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 13
  object grdWOs: TcxGrid
    Left = 0
    Top = 41
    Width = 1635
    Height = 734
    Align = alClient
    TabOrder = 1
    ExplicitWidth = 1631
    ExplicitHeight = 733
    object tvWOs: TcxGridDBTableView
      OnDblClick = tvWOsDblClick
      Navigator.Buttons.CustomButtons = <>
      Navigator.Buttons.First.Visible = True
      Navigator.Buttons.PriorPage.Visible = True
      Navigator.Buttons.Prior.Visible = True
      Navigator.Buttons.Next.Visible = True
      Navigator.Buttons.NextPage.Visible = True
      Navigator.Buttons.Last.Visible = True
      Navigator.Buttons.Insert.Visible = True
      Navigator.Buttons.Append.Visible = False
      Navigator.Buttons.Delete.Visible = True
      Navigator.Buttons.Edit.Visible = True
      Navigator.Buttons.Post.Visible = True
      Navigator.Buttons.Cancel.Visible = True
      Navigator.Buttons.Refresh.Visible = True
      Navigator.Buttons.SaveBookmark.Visible = True
      Navigator.Buttons.GotoBookmark.Visible = True
      Navigator.Buttons.Filter.Visible = True
      ScrollbarAnnotations.CustomAnnotations = <>
      OnEditing = tvWOsEditing
      DataController.DataModeController.SmartRefresh = True
      DataController.DataSource = dsWO
      DataController.KeyFieldNames = 'ID'
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      DateTimeHandling.Grouping = dtgByDate
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.IncSearch = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Appending = True
      OptionsData.Deleting = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      Styles.ContentOdd = dmErrors.styOddRow
      Styles.Selection = dmErrors.stySelected
      OnCustomDrawColumnHeader = tvWOsCustomDrawColumnHeader
      object tvWOsID: TcxGridDBColumn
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
      object tvWOswoJobID: TcxGridDBColumn
        Caption = 'JobID'
        DataBinding.FieldName = 'woJobID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvWOsJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvWOsPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Width = 47
      end
      object tvWOsWONum: TcxGridDBColumn
        Caption = 'WO #'
        DataBinding.FieldName = 'WONum'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvWOsContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvWOsJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvWOsJob_Location: TcxGridDBColumn
        Caption = 'Job Location'
        DataBinding.FieldName = 'Job_Location'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvWOsRegion: TcxGridDBColumn
        DataBinding.FieldName = 'Region'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvWOsSales_Initial: TcxGridDBColumn
        Caption = 'Sales Rep'
        DataBinding.FieldName = 'Sales_Initial'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvWOswoClass: TcxGridDBColumn
        Caption = 'Class'
        DataBinding.FieldName = 'woClass'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvWOswocomments: TcxGridDBColumn
        Caption = 'WO Comment'
        DataBinding.FieldName = 'wocomments'
        DataBinding.IsNullValueType = True
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
      object tvWOswodescription: TcxGridDBColumn
        Caption = 'Follow-up Comments'
        DataBinding.FieldName = 'FollowUpComments'
        DataBinding.IsNullValueType = True
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
      object tvWOswoNextFollowupDate: TcxGridDBColumn
        Caption = 'Next Follow-Up Date'
        DataBinding.FieldName = 'NextFollowupDate'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 64
      end
      object tvWOswoTargetedShopComplete: TcxGridDBColumn
        Caption = 'Targeted Shop Complete'
        DataBinding.FieldName = 'woTargetedShopComplete'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 64
      end
      object tvWOswobinnum: TcxGridDBColumn
        Caption = 'Bin #'
        DataBinding.FieldName = 'wobinnum'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvWOswoapptdate: TcxGridDBColumn
        Caption = 'Appt. Date'
        DataBinding.FieldName = 'woapptdate'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Width = 64
      end
      object tvWOswoApptTime: TcxGridDBColumn
        Caption = 'Appt. Time'
        DataBinding.FieldName = 'woApptTime'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvWOswoBy: TcxGridDBColumn
        Caption = 'By'
        DataBinding.FieldName = 'woBy'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvWOsStage: TcxGridDBColumn
        DataBinding.FieldName = 'Stage'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvWOswoCancel: TcxGridDBColumn
        Caption = 'WO Cancel'
        DataBinding.FieldName = 'woCancel'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 64
      end
      object tvWOspd_LinkToBuilderPO: TcxGridDBColumn
        Caption = 'Link To Builder PO'
        DataBinding.FieldName = 'pd_LinkToBuilderPO'
        DataBinding.IsNullValueType = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 100
      end
    end
    object lvWOs: TcxGridLevel
      GridView = tvWOs
    end
  end
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 1635
    Height = 41
    Align = alTop
    TabOrder = 0
    ExplicitWidth = 1631
    object tbButtons: TToolBar
      Left = 1
      Top = 1
      Width = 196
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 39
      ButtonWidth = 44
      Color = clBtnFace
      DrawingStyle = dsGradient
      Images = dmLeads.imgList
      ParentColor = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      object btnNewWO: TToolButton
        Left = 0
        Top = 0
        Hint = 'New Workorder'
        Caption = 'New Workorder'
        ImageIndex = 37
        OnClick = btnNewWOClick
      end
      object Separator1: TToolButton
        Left = 44
        Top = 0
        Width = 10
        ImageIndex = 2
        Style = tbsSeparator
      end
      object btnPrint: TToolButton
        Left = 54
        Top = 0
        Hint = 'Print the page'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        OnClick = btnPrintClick
      end
      object Separator2: TToolButton
        Left = 98
        Top = 0
        Width = 10
        ImageIndex = 4
        Style = tbsSeparator
      end
      object btnCollapseAll: TPCTCollapseAll
        Left = 108
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'Collapse All'
        ImageIndex = 7
        ParentShowHint = False
        ShowHint = True
        GridLink = grdWOs
      end
      object btnExpandAll: TPCTExpandAll
        Left = 152
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'Expand All'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        GridLink = grdWOs
      end
    end
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    PrintTitle = 'Workorder Error Data Entry'
    Version = 0
    Left = 194
    Top = 194
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxCustomContainerReportLink
      Active = True
      Component = Owner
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
      ReportDocument.Caption = 'Workorder Error Data Entry'
      ReportDocument.CreationDate = 45321.343655821760000000
      ReportTitle.Text = 'Internal Errors List for Job #'
      ShrinkToPageWidth = True
      OptionsTransparent.Containers = False
      PixelsPerInch = 96
      BuiltInReportLink = True
      HiddenComponents = {}
      ExcludedComponents = {}
      AggregatedReportLinks = {}
    end
  end
  object qryWO: TADODataSet
    Connection = dmLeads.dbMPCS
    CursorType = ctStatic
    CommandText = 
      'SELECT '#13#10#9'WO.ID'#13#10#9',WO.WONum'#13#10#9',WO.woJobID'#13#10#9',WO.JobNum'#13#10#9',WO.Par' +
      't'#13#10#9',JD.Contractor'#13#10#9',JD.Job_Name'#13#10#9',JD.Job_Location'#13#10#9',JD.Regio' +
      'n'#13#10#9',JD.Sales_Initial'#13#10#9',WO.wodescription'#13#10#9',WO.wocomments'#13#10#9',WO' +
      '.woTargetedShopComplete'#13#10#9',WO.wobinnum'#13#10#9',WO.woapptdate'#13#10#9',WO.wo' +
      'ApptTime'#13#10#9',WO.woBy'#13#10#9',WO.Stage'#13#10#9',WO.woClass'#13#10#9',WO.woCancel'#13#10#9',' +
      'WO.pd_LinkToBuilderPO'#13#10#9',NF.Comment AS FollowUpComments'#13#10#9',NF.Ne' +
      'wWorkOrderDate AS NextFollowupDate'#13#10'FROM WorkOrder WO'#13#10#9'INNER JO' +
      'IN PCJObData JD ON JD.ID = WO.woJobID'#13#10#9'LEFT OUTER JOIN ('#13#10#9#9'SEL' +
      'ECT ID'#13#10#9#9#9',WONum'#13#10#9#9#9',ActionTaken'#13#10#9#9#9',Comment'#13#10#9#9#9',NewWorkOrde' +
      'rDate'#13#10#9#9'FROM dbo.ChangeLog_WorkOrder AS WCL'#13#10#9#9'WHERE ('#13#10#9#9#9#9'ID ' +
      'IN ('#13#10#9#9#9#9#9'SELECT MAX(ID) AS MaxID'#13#10#9#9#9#9#9'FROM dbo.ChangeLog_Work' +
      'Order AS CL2'#13#10#9#9#9#9#9'WHERE (WCL.WONum = WONum)'#13#10#9#9#9#9#9'GROUP BY WONu' +
      'm)'#13#10#9#9#9#9')'#13#10#9#9') AS NF ON NF.WONum = WO.WONum'#13#10'WHERE WO.jobnum = :' +
      'JobNum'
    Parameters = <
      item
        Name = 'JobNum'
        Attributes = [paSigned, paNullable]
        DataType = ftBCD
        Precision = 18
        Size = 19
        Value = 393630000c
      end>
    Left = 192
    Top = 264
  end
  object dsWO: TDataSource
    DataSet = qryWO
    Left = 192
    Top = 320
  end
end

inherited frmClosedBidReasons: TfrmClosedBidReasons
  Left = 2104
  Top = 53
  Caption = 'Closed Bid Reasons'
  ClientHeight = 710
  ClientWidth = 1642
  Position = poOwnerFormCenter
  ExplicitWidth = 1660
  ExplicitHeight = 751
  PixelsPerInch = 96
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 691
    Width = 1642
    ExplicitTop = 691
    ExplicitWidth = 1642
  end
  object pnlToolBar: TPanel [1]
    Left = 0
    Top = 0
    Width = 1642
    Height = 41
    Align = alTop
    TabOrder = 1
    object PCTPageSetup1: TPCTPageSetup
      Left = 192
      Top = 0
      Hint = 'Page Setup'
      Caption = 'PCTPageSetup1'
      ParentShowHint = False
      ShowHint = True
    end
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 656
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmClosedBidReasons.ButtonImageList
      TabOrder = 0
      object btnRefresh: TPCTRefreshButton
        Left = 0
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refresh Grid'
        ImageIndex = 0
        ParentShowHint = False
        ShowHint = True
        GridLink = grdReasons
      end
      object btnReset: TPCTResetGrid
        Left = 39
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'Reset Filters'
        ImageIndex = 1
        ParentShowHint = False
        ShowHint = True
        GridLink = grdReasons
      end
      object ToolButton1: TToolButton
        Left = 78
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 2
        Style = tbsSeparator
      end
      object btnPrint: TPCTPrint
        Left = 86
        Top = 0
        Hint = 'Print'
        Caption = 'btnPrint'
        ImageIndex = 2
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object btnPreview: TPCTPrintPreview
        Left = 125
        Top = 0
        Hint = 'Print Preview'
        Caption = 'btnPreview'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object btnPageSetup: TPCTPageSetup
        Left = 164
        Top = 0
        Hint = 'Page Setup'
        Caption = 'Page Setup'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object ToolButton2: TToolButton
        Left = 203
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 5
        Style = tbsSeparator
      end
      object btnCollapse: TPCTCollapseAll
        Left = 211
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'Collapse All'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
        GridLink = grdReasons
      end
      object btnExpand: TPCTExpandAll
        Left = 250
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'Expand All'
        ImageIndex = 6
        ParentShowHint = False
        ShowHint = True
        GridLink = grdReasons
      end
      object ToolButton3: TToolButton
        Left = 289
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 7
        Style = tbsSeparator
      end
      object btnAdd: TToolButton
        Left = 297
        Top = 0
        Caption = 'New Reason'
        ImageIndex = 9
        OnClick = btnAddClick
      end
    end
  end
  object grdReasons: TcxGrid [2]
    Left = 0
    Top = 41
    Width = 1642
    Height = 650
    Align = alClient
    TabOrder = 2
    object tvReasons: TcxGridDBTableView
      OnDblClick = tvReasonsDblClick
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      OnEditing = tvReasonsEditing
      DataController.DataSource = dsReasons
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvReasonsDetail
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvReasonsDetail
        end>
      DataController.Summary.SummaryGroups = <>
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmClosedBidReasons.styOddRow
      Styles.OnGetContentStyle = tvReasonsStylesGetContentStyle
      OnCustomDrawColumnHeader = tvReasonsCustomDrawColumnHeader
      object tvReasonsID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 32
      end
      object tvReasonsReasonID: TcxGridDBColumn
        DataBinding.FieldName = 'ReasonID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvReasonsReason: TcxGridDBColumn
        Caption = 'Lost Bid Reason'
        DataBinding.FieldName = 'Reason'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 111
      end
      object tvReasonsReasonRequirement: TcxGridDBColumn
        Caption = 'Lost Bid Reason Requirement'
        DataBinding.FieldName = 'ReasonRequirement'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 207
      end
      object tvReasonsDetail: TcxGridDBColumn
        Caption = 'Lost Bid Detail'
        DataBinding.FieldName = 'Detail'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 172
      end
      object tvReasonsDetailRequirement: TcxGridDBColumn
        Caption = 'Lost Bid Detail Requirement'
        DataBinding.FieldName = 'DetailRequirement'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 273
      end
      object tvReasonsAwardedTo: TcxGridDBColumn
        Caption = 'Awarded To'
        DataBinding.FieldName = 'AwardedToAction'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 105
      end
      object tvReasonsDetailComments: TcxGridDBColumn
        Caption = 'Lost Bid Detail Comments'
        DataBinding.FieldName = 'DetailComments'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 305
      end
      object tvReasonsCabCount: TcxGridDBColumn
        Caption = 'Used in Cab'
        DataBinding.FieldName = 'CabCount'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvReasonsAppCount: TcxGridDBColumn
        Caption = 'Used in App'
        DataBinding.FieldName = 'AppCount'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvReasonsSSCount: TcxGridDBColumn
        Caption = 'Used in SS'
        DataBinding.FieldName = 'SSCount'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvReasonsFLCount: TcxGridDBColumn
        Caption = 'Used in FL'
        DataBinding.FieldName = 'FLCount'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvReasonsDSCount: TcxGridDBColumn
        Caption = 'Used in DS'
        DataBinding.FieldName = 'DSCount'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvReasonsWCCount: TcxGridDBColumn
        Caption = 'Used in WC'
        DataBinding.FieldName = 'WCCount'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvReasonsClosedBy: TcxGridDBColumn
        Caption = 'Closed By'
        DataBinding.FieldName = 'ClosedBy'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 66
      end
      object tvReasonsClosedDate: TcxGridDBColumn
        Caption = 'Closed Date'
        DataBinding.FieldName = 'ClosedDate'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvReasonsClosedComments: TcxGridDBColumn
        Caption = 'Closed Comments'
        DataBinding.FieldName = 'ClosedComments'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
    end
    object lvReasons: TcxGridLevel
      GridView = tvReasons
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 590
    Top = 176
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 590
    Top = 230
  end
  inherited tmrCheckUpdate: TTimer
    Left = 590
    Top = 140
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 596
    Top = 288
  end
  object qryReasons: TADODataSet
    Connection = dmClosedBidReasons.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT *'#13#10#9',(SELECT COUNT(*) FROM customteamlog WHERE Close_Deta' +
      'il_ID = BCD.ID) AS CabCount'#13#10#9',(SELECT COUNT(*) FROM Appliance_J' +
      'obs WHERE ClosedBidDetailID = BCD.ID) AS AppCount'#13#10#9',(SELECT COU' +
      'NT(*) FROM CounterTop_Jobs WHERE ClosedBidDetailID = BCD.ID) AS ' +
      'SSCount'#13#10#9',(SELECT COUNT(*) FROM Floor_Jobs WHERE ClosedBidDetai' +
      'lID = BCD.ID) AS FLCount'#13#10#9',(SELECT COUNT(*) FROM Design_Jobs WH' +
      'ERE ClosedBidDetailID = BCD.ID) AS DSCount'#13#10#9',(SELECT COUNT(*) F' +
      'ROM Window_Jobs WHERE ClosedBidDetailID = BCD.ID) AS WCCount'#13#10'FR' +
      'OM BidCloseDetail BCD'#13#10
    Parameters = <>
    Left = 328
    Top = 112
  end
  object dsReasons: TDataSource
    DataSet = qryReasons
    Left = 328
    Top = 168
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 816
    Top = 336
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 736
    Top = 144
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = grdReasons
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
      PrinterPage.PageHeader.CenterTitle.Strings = (
        'Lost bid Reasons')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 44719.344917442130000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object qryProductLineRole: TADODataSet
    Connection = dmClosedBidReasons.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @USERID VARCHAR(25) = :UserID'#13#10'SELECT '#13#10#9'CASE '#13#10#9#9'WHEN I' +
      'SNULL(U.AllowProductLine,0) = 1 THEN '#39'IsSupervisor'#39#13#10#9#9'WHEN SR.U' +
      'serID IS NOT NULL THEN '#39'IsSales'#39#13#10#9'END AS ProductLineRole'#13#10'FROM ' +
      'gasBinder.dbo.Users U'#13#10#9'LEFT OUTER JOIN mpcs.dbo.SalesReps SR ON' +
      ' SR.UserID = U.UserID'#13#10'WHERE U.UserID = @USERID AND U.Status = '#39 +
      'Enabled'#39#13#10#9'AND (CASE '#13#10#9#9'WHEN ISNULL(U.AllowProductLine,0) = 1 T' +
      'HEN '#39'IsSupervisor'#39#13#10#9#9'WHEN SR.UserID IS NOT NULL THEN '#39'IsSales'#39#13 +
      #10#9'END'#13#10') IS NOT NULL '
    Parameters = <
      item
        Name = 'UserID'
        DataType = ftString
        Size = 6
        Value = 'DavidT'
      end>
    Left = 184
    Top = 243
  end
end

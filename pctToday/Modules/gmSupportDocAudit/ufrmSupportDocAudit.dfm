inherited frmSupportDocAudit: TfrmSupportDocAudit
  Left = 2104
  Top = 53
  Caption = 'Form'
  ClientHeight = 839
  ClientWidth = 1313
  Position = poOwnerFormCenter
  ExplicitWidth = 1331
  ExplicitHeight = 880
  PixelsPerInch = 96
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 820
    Width = 1313
    ExplicitTop = 820
    ExplicitWidth = 1313
  end
  object pnlToolBar: TPanel [1]
    Left = 0
    Top = 0
    Width = 1313
    Height = 41
    Align = alTop
    TabOrder = 1
    ExplicitWidth = 1025
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 656
      Height = 39
      Align = alLeft
      Caption = 'ToolBar1'
      TabOrder = 0
    end
  end
  object grdJobs: TcxGrid [2]
    Left = 0
    Top = 41
    Width = 1313
    Height = 779
    Align = alClient
    TabOrder = 2
    ExplicitLeft = 8
    ExplicitTop = 80
    ExplicitWidth = 1297
    ExplicitHeight = 641
    object btvJobs: TcxGridDBBandedTableView
      OnMouseDown = btvJobsMouseDown
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      OnCellDblClick = btvJobsCellDblClick
      OnEditing = btvJobsEditing
      DataController.DataSource = dsjobs
      DataController.KeyFieldNames = 'JobID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Deleting = False
      OptionsData.Inserting = False
      OptionsView.CellAutoHeight = True
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmSupportDocAudit.styOddRow
      Styles.BandHeader = dmSupportDocAudit.styBold
      Bands = <
        item
          Caption = 'Job Info'
        end
        item
          Caption = 'Appliance'
        end
        item
          Caption = 'Counter/Floor'
        end
        item
          Caption = 'Design Service'
        end
        item
          Caption = 'Window Covering'
        end>
      object btvJobsJobID: TcxGridDBBandedColumn
        DataBinding.FieldName = 'JobID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        HeaderAlignmentHorz = taCenter
        Width = 45
        Position.BandIndex = 0
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object btvJobsHasProductLines: TcxGridDBBandedColumn
        Caption = 'Has Product Lines'
        DataBinding.FieldName = 'HasProductLines'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
        Position.BandIndex = 0
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object btvJobsJobNum: TcxGridDBBandedColumn
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        HeaderAlignmentHorz = taCenter
        Width = 45
        Position.BandIndex = 0
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object btvJobsPart: TcxGridDBBandedColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 45
        Position.BandIndex = 0
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object btvJobsJob_Name: TcxGridDBBandedColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
        Position.BandIndex = 0
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object btvJobsJob_Location: TcxGridDBBandedColumn
        Caption = 'Job Location'
        DataBinding.FieldName = 'Job_Location'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
        Position.BandIndex = 0
        Position.ColIndex = 5
        Position.RowIndex = 0
      end
      object btvJobsJobFolderLink: TcxGridDBBandedColumn
        DataBinding.FieldName = 'JobFolderLink'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
        Position.BandIndex = 0
        Position.ColIndex = 6
        Position.RowIndex = 0
      end
      object btvJobsAppID: TcxGridDBBandedColumn
        DataBinding.FieldName = 'AppID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 45
        Position.BandIndex = 1
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object btvJobsAppDescription: TcxGridDBBandedColumn
        Caption = 'Description'
        DataBinding.FieldName = 'AppDescription'
        PropertiesClassName = 'TcxMemoProperties'
        HeaderAlignmentHorz = taCenter
        Width = 150
        Position.BandIndex = 1
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object btvJobsAppBidSent: TcxGridDBBandedColumn
        Caption = 'Bid Sent'
        DataBinding.FieldName = 'AppBidSent'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 64
        Position.BandIndex = 1
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object btvJobsAppSold: TcxGridDBBandedColumn
        Caption = 'Sold'
        DataBinding.FieldName = 'AppSold'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 64
        Position.BandIndex = 1
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object btvJobsAppFinal: TcxGridDBBandedColumn
        Caption = 'Final'
        DataBinding.FieldName = 'AppFinal'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 64
        Position.BandIndex = 1
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object btvJobsSSID: TcxGridDBBandedColumn
        DataBinding.FieldName = 'SSID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 45
        Position.BandIndex = 2
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object btvJobsSSDescription: TcxGridDBBandedColumn
        Caption = 'Description'
        DataBinding.FieldName = 'SSDescription'
        PropertiesClassName = 'TcxMemoProperties'
        HeaderAlignmentHorz = taCenter
        Width = 150
        Position.BandIndex = 2
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object btvJobsSSBidSent: TcxGridDBBandedColumn
        Caption = 'Bid Sent'
        DataBinding.FieldName = 'SSBidSent'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 64
        Position.BandIndex = 2
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object btvJobsSSSold: TcxGridDBBandedColumn
        Caption = 'Sold'
        DataBinding.FieldName = 'SSSold'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 64
        Position.BandIndex = 2
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object btvJobsSSFinal: TcxGridDBBandedColumn
        Caption = 'Final'
        DataBinding.FieldName = 'SSFinal'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 64
        Position.BandIndex = 2
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object btvJobsFLID: TcxGridDBBandedColumn
        DataBinding.FieldName = 'FLID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 45
        Position.BandIndex = 3
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object btvJobsFLDescription: TcxGridDBBandedColumn
        Caption = 'Description'
        DataBinding.FieldName = 'FLDescription'
        PropertiesClassName = 'TcxMemoProperties'
        HeaderAlignmentHorz = taCenter
        Width = 150
        Position.BandIndex = 3
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object btvJobsFLBidSent: TcxGridDBBandedColumn
        Caption = 'Bid Sent'
        DataBinding.FieldName = 'FLBidSent'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 64
        Position.BandIndex = 3
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object btvJobsFLSold: TcxGridDBBandedColumn
        Caption = 'Sold'
        DataBinding.FieldName = 'FLSold'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 64
        Position.BandIndex = 3
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object btvJobsFLFinal: TcxGridDBBandedColumn
        Caption = 'Final'
        DataBinding.FieldName = 'FLFinal'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 64
        Position.BandIndex = 3
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object btvJobsDSID: TcxGridDBBandedColumn
        DataBinding.FieldName = 'DSID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 45
        Position.BandIndex = 4
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object btvJobsDSDescription: TcxGridDBBandedColumn
        Caption = 'Description'
        DataBinding.FieldName = 'DSDescription'
        PropertiesClassName = 'TcxMemoProperties'
        HeaderAlignmentHorz = taCenter
        Width = 150
        Position.BandIndex = 4
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object btvJobsDSBidSent: TcxGridDBBandedColumn
        Caption = 'Bid Sent'
        DataBinding.FieldName = 'DSBidSent'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 64
        Position.BandIndex = 4
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object btvJobsDSSold: TcxGridDBBandedColumn
        Caption = 'Sold'
        DataBinding.FieldName = 'DSSold'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 64
        Position.BandIndex = 4
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object btvJobsDSFinal: TcxGridDBBandedColumn
        Caption = 'Final'
        DataBinding.FieldName = 'DSFinal'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 64
        Position.BandIndex = 4
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object btvJobsWCID: TcxGridDBBandedColumn
        DataBinding.FieldName = 'WCID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 45
        Position.BandIndex = 5
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object btvJobsWCDescription: TcxGridDBBandedColumn
        Caption = 'Description'
        DataBinding.FieldName = 'WCDescription'
        PropertiesClassName = 'TcxMemoProperties'
        HeaderAlignmentHorz = taCenter
        Width = 150
        Position.BandIndex = 5
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object btvJobsWCBidSent: TcxGridDBBandedColumn
        Caption = 'Bid Sent'
        DataBinding.FieldName = 'WCBidSent'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 64
        Position.BandIndex = 5
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object btvJobsWCSold: TcxGridDBBandedColumn
        Caption = 'Sold'
        DataBinding.FieldName = 'WCSold'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 64
        Position.BandIndex = 5
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object btvJobsWCFinal: TcxGridDBBandedColumn
        Caption = 'Final'
        DataBinding.FieldName = 'WCFinal'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 64
        Position.BandIndex = 5
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
    end
    object lvJobs: TcxGridLevel
      GridView = btvJobs
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 94
    Top = 248
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 94
    Top = 294
  end
  inherited tmrCheckUpdate: TTimer
    Left = 102
    Top = 204
  end
  object qryJobs: TADODataSet
    Connection = dmSupportDocAudit.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT TOP 1000'#13#10#9' PL.JobID'#13#10#9',PL.HasProductLines'#13#10#9',JD.JobNum'#13#10 +
      #9',JD.Part'#13#10#9',JD.Job_Name'#13#10#9',JD.Job_Location'#13#10#9',JD.JobFolderLink'#13 +
      #10#9',AJ.App_Job_ID AS AppID'#13#10#9',AJ.Description AS AppDescription'#13#10#9 +
      ',AJ.BidSent_Date AS AppBidSent'#13#10#9',AJ.Sold_Date AS AppSold'#13#10#9',AJ.' +
      'Finalized_Date AS AppFinal'#13#10#9',CJ.ID AS SSID'#13#10#9',CJ.Description AS' +
      ' SSDescription'#13#10#9',CJ.BidSent_Date AS SSBidSent'#13#10#9',CJ.Sold_Date A' +
      'S SSSold'#13#10#9',CJ.Finalized_Date AS SSFinal '#13#10#9',FJ.ID AS FLID'#13#10#9',FJ' +
      '.Description AS FLDescription'#13#10#9',FJ.BidSent_Date AS FLBidSent'#13#10#9 +
      ',FJ.Sold_Date AS FLSold'#13#10#9',FJ.Finalized_Date AS FLFinal '#13#10#9',DJ.I' +
      'D AS DSID'#13#10#9',DJ.Description AS DSDescription'#13#10#9',DJ.BidSent_Date ' +
      'AS DSBidSent'#13#10#9',DJ.Sold_Date AS DSSold'#13#10#9',DJ.Finalized_Date AS D' +
      'SFinal '#13#10#9',WJ.ID AS WCID'#13#10#9',WJ.Description AS WCDescription'#13#10#9',W' +
      'J.BidSent_Date AS WCBidSent'#13#10#9',WJ.Sold_Date AS WCSold'#13#10#9',WJ.Fina' +
      'lized_Date  AS WCFinal'#13#10'FROM vProductLines PL'#13#10#9'INNER JOIN PCJob' +
      'Data JD ON JD.ID = PL.JobID'#13#10#9'LEFT OUTER JOIN Appliance_Jobs AJ ' +
      'ON AJ.App_Job_ID = PL.AppID'#13#10#9'LEFT OUTER JOIN CounterTop_Jobs CJ' +
      ' ON CJ.ID = PL.SSID'#13#10#9'LEFT OUTER JOIN Floor_Jobs FJ ON FJ.ID = P' +
      'L.FLID'#13#10#9'LEFT OUTER JOIN Design_Jobs DJ ON DJ.ID = PL.DSID'#13#10#9'LEF' +
      'T OUTER JOIN Window_Jobs WJ ON WJ.ID = PL.WCID'#13#10'ORDER BY JD.Mfg_' +
      'Start DESC'
    Parameters = <>
    Left = 368
    Top = 240
  end
  object dsjobs: TDataSource
    DataSet = qryJobs
    Left = 368
    Top = 296
  end
  object pmJob: TPopupMenu
    Left = 656
    Top = 320
    object Cabinets1: TMenuItem
      Caption = 'Cabinets'
    end
  end
  object pmAppliance: TPopupMenu
    Left = 656
    Top = 376
    object Appliance1: TMenuItem
      Caption = 'Appliance'
    end
  end
  object pmSolidSurface: TPopupMenu
    Left = 656
    Top = 424
    object SolidSurface1: TMenuItem
      Caption = 'Solid Surface'
    end
  end
end

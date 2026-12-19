inherited frmRequestForAction: TfrmRequestForAction
  Left = 2104
  Top = 53
  Caption = 'Request'
  ClientHeight = 818
  ClientWidth = 1774
  Position = poOwnerFormCenter
  ExplicitWidth = 1788
  ExplicitHeight = 858
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 799
    Width = 1774
    ExplicitTop = 798
    ExplicitWidth = 1770
  end
  object grdRequestForAction: TcxGrid [1]
    Left = 0
    Top = 41
    Width = 1774
    Height = 758
    Align = alClient
    TabOrder = 1
    ExplicitWidth = 1770
    ExplicitHeight = 757
    object tvRequestForAction: TcxGridDBTableView
      PopupMenu = pmCancel
      OnDblClick = tvRequestForActionDblClick
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      OnEditing = tvRequestForActionEditing
      DataController.DataSource = dsRequests
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
        end
        item
          Format = ',0'
          Kind = skSum
        end>
      DataController.Summary.SummaryGroups = <>
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsSelection.InvertSelect = False
      OptionsView.ShowEditButtons = gsebAlways
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupByBox = False
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmRequestForAction.styOddRow
      Styles.OnGetContentStyle = tvRequestForActionStylesGetContentStyle
      OnCustomDrawColumnHeader = tvRequestForActionCustomDrawColumnHeader
      object tvRequestForActionID: TcxGridDBColumn
        Caption = 'RFA ID'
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
      object tvRequestForActionType: TcxGridDBColumn
        Caption = 'RFA / RFP'
        DataBinding.FieldName = 'Type'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 48
      end
      object tvRequestForActionProcess: TcxGridDBColumn
        Caption = 'Process Button'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxButtonEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.Buttons = <
          item
            Default = True
            Kind = bkEllipsis
          end>
        Properties.ViewStyle = vsButtonsOnly
        OnGetProperties = tvRequestForActionProcessGetProperties
        HeaderAlignmentHorz = taCenter
        Width = 146
      end
      object tvRequestForActionProcessType: TcxGridDBColumn
        Caption = 'Process Type'
        DataBinding.FieldName = 'ProcessType'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvRequestForActionJobID: TcxGridDBColumn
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
      object tvRequestForActionJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvRequestForActionPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvRequestForActionJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
      object tvRequestForActionJob_Location: TcxGridDBColumn
        Caption = 'Job Location'
        DataBinding.FieldName = 'Job_Location'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvRequestForActionContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
      object tvRequestForActionBuyer: TcxGridDBColumn
        DataBinding.FieldName = 'Buyer'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
      object tvRequestForActionOwner: TcxGridDBColumn
        DataBinding.FieldName = 'Owner'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
      object tvRequestForActionContactName: TcxGridDBColumn
        Caption = 'Contact Name'
        DataBinding.FieldName = 'ContactName'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
      object tvRequestForActionContactEmail: TcxGridDBColumn
        Caption = 'Contact Email'
        DataBinding.FieldName = 'ContactEmail'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 196
      end
      object tvRequestForActionContactPhone: TcxGridDBColumn
        Caption = 'Contact Phone'
        DataBinding.FieldName = 'ContactPhone'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvRequestForActionSubmittedBy: TcxGridDBColumn
        Caption = 'Submitted By'
        DataBinding.FieldName = 'SubmittedBy'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvRequestForActionSubmittedOn: TcxGridDBColumn
        Caption = 'Submitted On'
        DataBinding.FieldName = 'SubmittedOn'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvRequestForActionRoomNumber: TcxGridDBColumn
        Caption = 'Room #'
        DataBinding.FieldName = 'RoomNumber'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvRequestForActionCabinetNumber: TcxGridDBColumn
        Caption = 'Cabinet #'
        DataBinding.FieldName = 'CabinetNumber'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvRequestForActionCauseOfRequest: TcxGridDBColumn
        Caption = 'Cause Of Request'
        DataBinding.FieldName = 'CauseOfRequest'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvRequestForActionRequestedLogistics: TcxGridDBColumn
        Caption = 'Requested Logistics'
        DataBinding.FieldName = 'RequestedLogistics'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvRequestForActionBillable: TcxGridDBColumn
        DataBinding.FieldName = 'Billable'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvRequestForActionObservation: TcxGridDBColumn
        DataBinding.FieldName = 'Observation'
        DataBinding.IsNullValueType = True
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
      object tvRequestForActionProcessedDate: TcxGridDBColumn
        Caption = 'Processed Date'
        DataBinding.FieldName = 'ProcessedDate'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvRequestForActionProcessedBy: TcxGridDBColumn
        Caption = 'Processed By'
        DataBinding.FieldName = 'ProcessedBy'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvRequestForActionCancelReason: TcxGridDBColumn
        Caption = 'Cancel Reason'
        DataBinding.FieldName = 'CancelReason'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvRequestForActionMiscChargeID: TcxGridDBColumn
        Caption = 'Misc Charge ID'
        DataBinding.FieldName = 'MiscChargeID'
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
    end
    object lvRequestForAction: TcxGridLevel
      GridView = tvRequestForAction
    end
  end
  object pnlToolBar: TPanel [2]
    Left = 0
    Top = 0
    Width = 1774
    Height = 41
    Align = alTop
    TabOrder = 2
    ExplicitWidth = 1770
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 336
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmRequestForAction.ButtonImageList
      TabOrder = 0
      object btnRefreshGrid: TPCTRefreshButton
        Left = 0
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refresh Grid'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        GridLink = grdRequestForAction
      end
      object btnResetGrid: TPCTResetGrid
        Left = 39
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'Reset Grid'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        GridLink = grdRequestForAction
      end
      object ToolButton1: TToolButton
        Left = 78
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 5
        Style = tbsSeparator
      end
      object btnPrint: TPCTPrint
        Left = 86
        Top = 0
        Hint = 'Print'
        Caption = 'Print'
        ImageIndex = 7
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object btnPreview: TPCTPrintPreview
        Left = 125
        Top = 0
        Hint = 'Print Preview'
        Caption = 'Print Preview'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object btnPageSetup: TPCTPageSetup
        Left = 164
        Top = 0
        Hint = 'Page Setup'
        Caption = 'Page Setup'
        ImageIndex = 9
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object ToolButton3: TToolButton
        Left = 203
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 10
        Style = tbsSeparator
      end
      object btnCollapseAll: TPCTCollapseAll
        Left = 211
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'Collapse All'
        ImageIndex = 6
        ParentShowHint = False
        ShowHint = True
        GridLink = grdRequestForAction
      end
      object btnExpandAll: TPCTExpandAll
        Left = 250
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'Expand All'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
        GridLink = grdRequestForAction
      end
      object ToolButton2: TToolButton
        Left = 289
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 6
        Style = tbsSeparator
      end
      object btnExcel: TToolButton
        Left = 297
        Top = 0
        Caption = 'Export to Excel'
        ImageIndex = 11
        OnClick = btnExcelClick
      end
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 415
    Top = 1
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 452
    Top = 1
  end
  inherited tmrCheckUpdate: TTimer
    Left = 379
    Top = 1
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 488
    Top = 1
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 344
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 525
    Top = 1
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = grdRequestForAction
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
      PrinterPage.PageHeader.CenterTitle.Strings = (
        'Perint P F Ls')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 45215.548758726850000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object SaveDialog1: TSaveDialog
    Filter = 'Excel File|*.xls|All Files|*.*'
    Left = 232
    Top = 320
  end
  object qryRequests: TFDQuery
    Connection = dmRequestForAction.conMPCS
    SQL.Strings = (
      'SELECT'
      #9'RFA.ID'
      #9',RFA.Type'
      #9',RFA.JobID'
      #9',ISNULL(CAST(JD.JobNum AS VARCHAR(10)),RFA.JobNum) AS JobNum'
      #9',ISNULL(JD.Part, RFA.Part) AS Part'
      #9',RFA.ContactName'
      #9',RFA.ContactEmail'
      #9',RFA.ContactPhone'
      #9',RFA.SubmittedBy'
      
        #9',CONVERT(VARCHAR(10),CAST(RFA.SubmittedOn AS DATETIME),101) AS ' +
        'SubmittedOn'
      #9',RFA.RoomNumber'
      #9',RFA.CabinetNumber'
      #9',RFA.CauseOfRequest'
      #9',RFA.RequestedLogistics'
      #9',RFA.Billable'
      #9',RFA.Observation'
      
        #9',CONVERT(VARCHAR(10),CAST(RFA.ProcessedDate AS DATETIME),101) A' +
        'S ProcessedDate'
      #9',RFA.ProcessedBy'
      ' '#9',RFA.CancelReason'
      #9',JD.Job_Name'
      #9',JD.Job_Location'
      #9',JD.Buyer'
      #9',JD.Owner'
      #9',C.Name AS Contractor'
      
        ' '#9',CASE WHEN JD.ID IS NULL THEN '#39'Error'#39' WHEN RFA.Billable = '#39'Yes' +
        #39' THEN '#39'MC'#39' ELSE '#39'WO'#39' END AS ProcessType'
      #9',MC.ID AS MiscChargeID'
      'FROM RequestForAction RFA'
      #9'LEFT OUTER JOIN PCJobData JD ON JD.ID = RFA.JobID'
      #9'LEFT OUTER JOIN Contractor C ON C.ID = JD.ContractorID'
      #9'LEFT OUTER JOIN MiscCharges MC ON MC.RequestID = RFA.ID')
    Left = 80
    Top = 312
  end
  object dsRequests: TDataSource
    DataSet = qryRequests
    Left = 80
    Top = 368
  end
  object cxEditRepository1: TcxEditRepository
    Left = 224
    Top = 176
    PixelsPerInch = 96
    object btnMC: TcxEditRepositoryButtonItem
      Properties.Alignment.Horz = taCenter
      Properties.Buttons = <
        item
          Caption = 'Create Misc. Charge'
          Default = True
          Kind = bkText
        end>
      Properties.ViewStyle = vsButtonsAutoWidth
      Properties.OnButtonClick = btnMCPropertiesButtonClick
    end
    object btnWO: TcxEditRepositoryButtonItem
      Properties.Buttons = <
        item
          Caption = 'Create Workorder'
          Default = True
          Kind = bkText
        end>
      Properties.ViewStyle = vsButtonsAutoWidth
      Properties.OnButtonClick = btnWOPropertiesButtonClick
    end
    object btnError: TcxEditRepositoryButtonItem
      Properties.Buttons = <
        item
          Caption = 'Error'
          Default = True
          Kind = bkText
        end>
      Properties.ViewStyle = vsButtonsAutoWidth
      Properties.OnButtonClick = btnErrorPropertiesButtonClick
    end
  end
  object pmCancel: TPopupMenu
    Left = 600
    Top = 256
    object CancelRequest1: TMenuItem
      Caption = 'Cancel Request'
      OnClick = CancelRequest1Click
    end
  end
  object updCancel: TFDCommand
    Connection = dmRequestForAction.conMPCS
    CommandText.Strings = (
      'DECLARE @ID INT = :ID'
      'DECLARE @USERID VARCHAR(50) = :UserID'
      'DECLARE @REASON VARCHAR(250) = :Reason'
      ''
      'UPDATE RequestForAction '
      #9'SET '
      '       ProcessedDate = GETDATE()'
      '      ,ProcessedBy = @USERID'
      '      ,CancelReason = @REASON'
      'WHERE ID = @ID'
      '')
    ParamData = <
      item
        Name = 'ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'USERID'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'REASON'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
    Left = 392
    Top = 400
  end
  object InsMiscCharge: TFDCommand
    Connection = dmRequestForAction.conMPCS
    CommandText.Strings = (
      'DECLARE @REQUESTID INT = :RequestID'
      'DECLARE @USERID VARCHAR(50) = :UserID'
      'DECLARE @MISCCHARGEID INT'
      ''
      'INSERT INTO MiscCharges '
      #9'(RequestID'
      #9',JobID'
      #9',RoomNumber'
      #9',CabinetNumber'
      #9',CauseOfRequest'
      #9',RequestedLogistics'
      #9',Observation'
      #9',Billable'
      #9',LoggedDate'
      #9',LoggedBy)'
      ''
      'SELECT ID'
      #9',JobID'
      #9',RoomNumber'
      #9',CabinetNumber'
      #9',CauseOfRequest'
      #9',RequestedLogistics'
      #9',Observation'
      #9',Billable'
      #9',GETDATE()'
      #9',@USERID'
      'FROM RequestForAction'
      'WHERE ID = @REQUESTID'
      ''
      'SET @MISCCHARGEID = @@IDENTITY'
      ''
      'UPDATE RequestForAction '
      #9'SET ProcessedBy = @USERID , ProcessedDate = GETDATE() '
      'WHERE ID = @REQUESTID'
      ''
      'SELECT @MISCCHARGEID AS MiscChargeID')
    ParamData = <
      item
        Name = 'REQUESTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'USERID'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
    Left = 392
    Top = 344
  end
  object FDQuery1: TFDQuery
    Connection = dmRequestForAction.conMPCS
    SQL.Strings = (
      'DECLARE @REQUESTID INT = :RequestID'
      'DECLARE @USERID VARCHAR(50) = :UserID'
      'DECLARE @MISCCHARGEID INT'
      ''
      'INSERT INTO MiscCharges '
      #9'(RequestID'
      #9',JobID'
      #9',RoomNumber'
      #9',CabinetNumber'
      #9',CauseOfRequest'
      #9',RequestedLogistics'
      #9',Observation'
      #9',Billable'
      #9',LoggedDate'
      #9',LoggedBy)'
      ''
      'SELECT ID'
      #9',JobID'
      #9',RoomNumber'
      #9',CabinetNumber'
      #9',CauseOfRequest'
      #9',RequestedLogistics'
      #9',Observation'
      #9',Billable'
      #9',GETDATE()'
      #9',@USERID'
      'FROM RequestForAction'
      'WHERE ID = @REQUESTID'
      ''
      'SET @MISCCHARGEID = @@IDENTITY'
      ''
      'UPDATE RequestForAction '
      #9'SET ProcessedBy = @USERID , ProcessedDate = GETDATE() '
      'WHERE ID = @REQUESTID'
      ''
      'SELECT @MISCCHARGEID AS MiscChargeID')
    Left = 472
    Top = 344
    ParamData = <
      item
        Name = 'REQUESTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'USERID'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
  end
end

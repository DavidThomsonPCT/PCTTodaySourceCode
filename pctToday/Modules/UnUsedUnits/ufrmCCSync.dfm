object frmCCSync: TfrmCCSync
  Left = 0
  Top = 0
  Caption = 'Update Contract Changes Verification'
  ClientHeight = 253
  ClientWidth = 693
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 15
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 693
    Height = 121
    Align = alTop
    TabOrder = 0
    object Label1: TLabel
      Left = 56
      Top = 24
      Width = 386
      Height = 15
      Caption = 
        'Are You Sure you would like to update all below Contract Changes' +
        ' Dates?'
    end
    object btnOK: TButton
      Left = 128
      Top = 80
      Width = 75
      Height = 25
      Caption = 'OK'
      TabOrder = 0
      OnClick = btnOKClick
    end
    object btnCancel: TButton
      Left = 312
      Top = 80
      Width = 75
      Height = 25
      Caption = 'Cancel'
      TabOrder = 1
      OnClick = btnCancelClick
    end
  end
  object grdSync: TcxGrid
    Left = 0
    Top = 121
    Width = 693
    Height = 132
    Align = alClient
    TabOrder = 1
    ExplicitLeft = 8
    ExplicitTop = 143
    ExplicitWidth = 817
    ExplicitHeight = 290
    object tvSync: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      DataController.DataSource = dsCC
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'JobID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvSyncJobNum
        end>
      DataController.Summary.SummaryGroups = <>
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupByBox = False
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmDeliveryForecast.sytOdd
      object tvSyncJobID: TcxGridDBColumn
        DataBinding.FieldName = 'JobID'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvSyncJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvSyncPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvSyncContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 117
      end
      object tvSyncJobName: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'JobName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 86
      end
      object tvSyncDeliveryStatus: TcxGridDBColumn
        Caption = 'Delivery Status'
        DataBinding.FieldName = 'DeliveryStatus'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvSyncMfgStart: TcxGridDBColumn
        Caption = 'Mfg Start'
        DataBinding.FieldName = 'MfgStart'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvSyncPlannedInstall: TcxGridDBColumn
        Caption = 'Planned Install'
        DataBinding.FieldName = 'PlannedInstall'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvSyncNextFollowUp: TcxGridDBColumn
        Caption = 'Next Follow Up'
        DataBinding.FieldName = 'NextFollowUp'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvSyncSiteReady: TcxGridDBColumn
        Caption = 'Site Ready'
        DataBinding.FieldName = 'SiteReady'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvSyncCommittedDelivery: TcxGridDBColumn
        Caption = 'Committed Delivery'
        DataBinding.FieldName = 'CommittedDelivery'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
    end
    object lvSync: TcxGridLevel
      GridView = tvSync
    end
  end
  object qryCC: TADODataSet
    Connection = dmDeliveryForecast.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @MAINJOBID INT'#13#10'DECLARE @DELIVERYSTATUS VARCHAR(100)'#13#10'DE' +
      'CLARE @MFGSTART DATETIME '#13#10'DECLARE @PLANNEDINSTALL DATETIME'#13#10'DEC' +
      'LARE @NEXTFOLLOWUP DATETIME'#13#10'DECLARE @SITEREADY DATETIME'#13#10'DECLAR' +
      'E @COMMITTEDDELIVERY DATETIME'#13#10'DECLARE @TABLE TABLE '#13#10#9'(JobID IN' +
      'T'#13#10#9',JobNum INT'#13#10#9',Part VARCHAR(10)'#13#10#9',Contractor VARCHAR(250)'#13#10 +
      #9',JobName VARCHAR(250)'#13#10#9',DeliveryStatus VARCHAR(100)'#13#10#9',MfgStar' +
      't DATETIME '#13#10#9',PlannedInstall DATETIME'#13#10#9',NextFollowUp DATETIME'#13 +
      #10#9',SiteReady DATETIME'#13#10#9',CommittedDelivery DATETIME)'#13#10#13#10'INSERT I' +
      'NTO @TABLE (JobID, JobNum, Part, Contractor, JobName)'#13#10'SELECT  J' +
      'D.ID, JD.JobNum, JD.Part, C.Name, JD.Job_Name'#13#10'FROM PCJobData JD' +
      #13#10#9'LEFT OUTER JOIN Contractor C ON C.ID = JD.ContractorID'#13#10'WHERE' +
      ' JD.Part LIKE '#39'%CC%'#39' '#13#10#9'AND (CTL.Lost_Sales_Date IS NULL)'#13#10#9'AND ' +
      '(CTL.bidresultdate IS NULL)'#13#10#9'AND (JD.JobNum NOT LIKE '#39'999'#39')'#13#10#9'A' +
      'ND (JD.Shipped IS NULL OR JD.Shipped = '#39#39')'#13#10#9'AND (ISNULL(JD.Sale' +
      's_Initial, N'#39#39') NOT LIKE '#39'IT'#39')'#13#10#9'OR (JD.ID IN (409860,410282))'#13#10 +
      #13#10'IF CURSOR_STATUS('#39'global'#39','#39'cursorTable'#39')>=-1'#13#10'BEGIN'#13#10#9'DEALLOCA' +
      'TE cursorTable'#13#10'END'#13#10#13#10'DECLARE @CCJOBID INT'#13#10#13#10'DECLARE cursorTab' +
      'le CURSOR FOR'#13#10'SELECT DISTINCT JobID FROM @TABLE'#13#10#13#10'OPEN cursorT' +
      'able'#13#10#13#10'-- Perform the first fetch.'#13#10'FETCH NEXT FROM cursorTable' +
      ' INTO @CCJOBID'#13#10#13#10'-- Check @@FETCH_STATUS to see if there are an' +
      'y more rows to fetch.'#13#10'WHILE @@FETCH_STATUS = 0'#13#10'BEGIN'#13#10'   -- Th' +
      'is is executed as long as the previous fetch succeeds.'#13#10'   -- Do' +
      ' stuff'#13#10#13#10#9'SET @MAINJOBID = ('#13#10#9#9'SELECT TOP 1 JDM.ID '#13#10#9#9'FROM PC' +
      'JobData JDM'#13#10#9#9'WHERE JDM.JobNum IN'#13#10#9#9#9'(SELECT JobNum FROM PCJob' +
      'Data WHERE ID = @CCJOBID)'#13#10#9#9'ORDER BY JDM.ID)'#13#10#13#10#9'SELECT @DELIVE' +
      'RYSTATUS = DeliveryStatus'#13#10#9#9',@MFGSTART = MfgStart'#13#10#9#9',@PLANNEDI' +
      'NSTALL = PlannedInstall'#13#10#9#9',@NEXTFOLLOWUP = NextFollowUp '#13#10#9'FROM' +
      ' ChangeLog_Master '#13#10#9'WHERE JobID IN (@CCJOBID)'#13#10#13#10#9'UPDATE @TABLE' +
      ' SET DeliveryStatus = @DELIVERYSTATUS, MfgStart = @MFGSTART, Pla' +
      'nnedInstall = @PLANNEDINSTALL, NextFollowUp = @NEXTFOLLOWUP WHER' +
      'E JobID = @CCJOBID'#13#10#13#10#9'SELECT @SITEREADY = SiteReady'#13#10#9#9',@COMMIT' +
      'TEDDELIVERY = CommittedDelivery '#13#10#9'FROM ChangeLog_Master '#13#10#9'WHER' +
      'E JobID IN (@MAINJOBID)'#13#10#13#10#9'UPDATE @TABLE SET SiteReady = @SITER' +
      'EADY, CommittedDelivery = @COMMITTEDDELIVERY WHERE JobID = @CCJO' +
      'BID'#13#10#13#10#9'FETCH NEXT FROM cursorTable INTO @CCJOBID'#13#10'END'#13#10#13#10'CLOSE ' +
      'cursorTable;'#13#10'DEALLOCATE cursorTable;'#13#10#13#10'SELECT * FROM @TABLE'#13#10#13 +
      #10#13#10#13#10
    Parameters = <>
    Left = 360
    Top = 192
  end
  object dsCC: TDataSource
    DataSet = qryCC
    Left = 416
    Top = 192
  end
  object updCC: TADOCommand
    CommandText = 
      'DECLARE @CCJOBID INT = :JobID'#13#10'DECLARE @MAINJOBID INT'#13#10#13#10'DECLARE' +
      ' @LOGGEDBY VARCHAR(50) = :UserID'#13#10'DECLARE @DELIVERYSTATUS VARCHA' +
      'R(100)'#13#10'DECLARE @MFGSTART DATETIME '#13#10'DECLARE @PLANNEDINSTALL DAT' +
      'ETIME'#13#10'DECLARE @NEXTFOLLOWUP DATETIME'#13#10'DECLARE @SITEREADY DATETI' +
      'ME'#13#10'DECLARE @COMMITTEDDELIVERY DATETIME'#13#10#13#10'SET @MAINJOBID = ('#13#10#9 +
      'SELECT TOP 1 JDM.ID '#13#10#9'FROM PCJobData JDM'#13#10#9'WHERE JDM.JobNum IN'#13 +
      #10#9#9'(SELECT JobNum FROM PCJobData WHERE ID = @CCJOBID)'#13#10#9'ORDER BY' +
      ' JDM.ID)'#13#10#13#10'SELECT @DELIVERYSTATUS = DeliveryStatus'#13#10#9',@MFGSTART' +
      ' = MfgStart'#13#10#9',@PLANNEDINSTALL = PlannedInstall'#13#10#9',@NEXTFOLLOWUP' +
      ' = NextFollowUp '#13#10'FROM ChangeLog_Master '#13#10'WHERE JobID IN (@CCJOB' +
      'ID)'#13#10#13#10'SELECT @SITEREADY = SiteReady'#13#10#9',@COMMITTEDDELIVERY = Com' +
      'mittedDelivery '#13#10'FROM ChangeLog_Master '#13#10'WHERE JobID IN (@MAINJO' +
      'BID)'#13#10#13#10'INSERT INTO ChangeLog_Master (JobID, LogInDate, LoggedIn' +
      'By, Contact, Comment, SiteReady, MfgStart, CommittedDelivery, Pl' +
      'annedInstall, DeliveryStatus, NextFollowUp)'#13#10#9'VALUES (@CCJOBID, ' +
      'GETDATE(), @LOGGEDBY, '#39'SYSTEM'#39', '#39'Matched Site Ready, Committed D' +
      'elivery and Planned Install Dates'#39',@SITEREADY, @MFGSTART, @COMMI' +
      'TTEDDELIVERY, @PLANNEDINSTALL, @DELIVERYSTATUS, @NEXTFOLLOWUP)'#13#10 +
      #13#10
    Connection = dmDeliveryForecast.dbMPCS
    Parameters = <
      item
        Name = 'JobID'
        Size = -1
        Value = Null
      end
      item
        Name = 'UserID'
        Size = -1
        Value = Null
      end>
    Left = 304
    Top = 192
  end
end

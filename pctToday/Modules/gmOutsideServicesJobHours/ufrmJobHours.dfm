object frmJobHours: TfrmJobHours
  Left = 0
  Top = 0
  Caption = 'Time Cards'
  ClientHeight = 839
  ClientWidth = 902
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Menu = MainMenu
  OldCreateOrder = False
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 902
    Height = 41
    Align = alTop
    TabOrder = 0
    DesignSize = (
      902
      41)
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 366
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 38
      ButtonWidth = 41
      Caption = 'ToolBar1'
      GradientEndColor = clBtnFace
      Images = dmJobHours.ButtonImageList
      TabOrder = 0
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        Style = tbsSeparator
      end
      object btnRefreshData: TPCTRefreshButton
        Left = 8
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refresh Data'
        ImageIndex = 0
        ParentShowHint = False
        ShowHint = True
        GridLink = grdJobHours
      end
      object btnResetGrid: TPCTResetGrid
        Left = 49
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'Reset Grid'
        ImageIndex = 1
        ParentShowHint = False
        ShowHint = True
        GridLink = grdJobHours
      end
      object ToolButton2: TToolButton
        Left = 90
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object btnCollapseAll: TPCTCollapseAll
        Left = 98
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'Collapse All'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        GridLink = grdJobHours
      end
      object btnExpandAll: TPCTExpandAll
        Left = 139
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'Expand All'
        ImageIndex = 2
        ParentShowHint = False
        ShowHint = True
        GridLink = grdJobHours
      end
      object ToolButton4: TToolButton
        Left = 180
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object btnExporttoExcel: TToolButton
        Left = 188
        Top = 0
        Caption = 'Export to Excel'
        ImageIndex = 4
        OnClick = btnExporttoExcelClick
      end
      object ToolButton6: TToolButton
        Left = 229
        Top = 0
        Width = 8
        Caption = 'ToolButton6'
        ImageIndex = 10
        Style = tbsSeparator
      end
      object btnWeeklyReport: TToolButton
        Left = 237
        Top = 0
        Hint = 'Weekly CSV and PDF'
        Caption = 'Weekly Report'
        ImageIndex = 14
        ParentShowHint = False
        ShowHint = True
        OnClick = btnWeeklyReportClick
      end
      object ToolButton3: TToolButton
        Left = 278
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 15
        Style = tbsSeparator
      end
      object btnNewTimeCard: TToolButton
        Left = 286
        Top = 0
        Hint = 'New TimeCard'
        Caption = 'btnNewTimeCard'
        ImageIndex = 7
        ParentShowHint = False
        ShowHint = True
        OnClick = btnNewTimeCardClick
      end
      object ToolButton5: TToolButton
        Left = 327
        Top = 0
        Width = 39
        AutoSize = True
        Caption = 'ToolButton5'
        ImageIndex = 8
        Style = tbsSeparator
      end
    end
    object GroupBox1: TGroupBox
      Left = 353
      Top = 1
      Width = 352
      Height = 39
      TabOrder = 1
      object Label1: TLabel
        Left = 6
        Top = 13
        Width = 81
        Height = 13
        Caption = 'Start Date From:'
      end
      object Label2: TLabel
        Left = 208
        Top = 13
        Width = 16
        Height = 13
        Caption = ' to '
      end
      object deFrom: TcxDateEdit
        Left = 93
        Top = 10
        Properties.DateButtons = [btnClear, btnToday]
        Properties.SaveTime = False
        Properties.ShowTime = False
        TabOrder = 0
        Width = 109
      end
      object deTo: TcxDateEdit
        Left = 230
        Top = 10
        Properties.DateButtons = [btnClear, btnToday]
        Properties.SaveTime = False
        Properties.ShowTime = False
        TabOrder = 1
        Width = 109
      end
    end
    object btnGetTimeCards: TButton
      Left = 781
      Top = 9
      Width = 107
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = 'Get TimeCards'
      TabOrder = 2
      OnClick = btnGetTimeCardsClick
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 41
    Width = 902
    Height = 798
    Align = alClient
    TabOrder = 1
    object grdJobHours: TcxGrid
      Left = 1
      Top = 1
      Width = 900
      Height = 796
      Align = alClient
      TabOrder = 0
      RootLevelOptions.DetailTabsPosition = dtpTop
      object tvSummary: TcxGridDBTableView
        OnDblClick = tvSummaryDblClick
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = dsSummary
        DataController.KeyFieldNames = 'EmployeeID'
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Position = spFooter
            Column = tvSummarysubmittingUser
          end
          item
            Format = ',0.00;(,0.00)'
            Kind = skSum
            Position = spFooter
            Column = tvSummaryInstallHours
          end
          item
            Format = ',0.00;(,0.00)'
            Kind = skSum
            Position = spFooter
            Column = tvSummaryFixInstallHours
          end
          item
            Format = ',0.00;(,0.00)'
            Kind = skSum
            Position = spFooter
            Column = tvSummaryWorkOrderHours
          end
          item
            Format = ',0.00;(,0.00)'
            Kind = skSum
            Position = spFooter
            Column = tvSummaryDeliveryHours
          end
          item
            Format = ',0.00;(,0.00)'
            Kind = skSum
            Position = spFooter
            Column = tvSummaryTotalHours
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvSummarysubmittingUser
          end
          item
            Format = ',0.00;(,0.00)'
            Kind = skSum
            Column = tvSummaryInstallHours
          end
          item
            Format = ',0.00;(,0.00)'
            Kind = skSum
            Column = tvSummaryFixInstallHours
          end
          item
            Format = ',0.00;(,0.00)'
            Kind = skSum
            Column = tvSummaryWorkOrderHours
          end
          item
            Format = ',0.00;(,0.00)'
            Kind = skSum
            Column = tvSummaryDeliveryHours
          end
          item
            Format = ',0.00;(,0.00)'
            Kind = skSum
            Column = tvSummaryTotalHours
          end>
        DataController.Summary.SummaryGroups = <>
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Editing = False
        OptionsView.Footer = True
        OptionsView.GroupFooters = gfAlwaysVisible
        OptionsView.GroupSummaryLayout = gslAlignWithColumns
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmJobHours.styOddRow
        Styles.Header = dmJobHours.styBold
        object tvSummarysubmittingUser: TcxGridDBColumn
          Caption = 'Submitted By'
          DataBinding.FieldName = 'submittingUser'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 135
        end
        object tvSummaryInstallerName: TcxGridDBColumn
          Caption = 'Installer Name'
          DataBinding.FieldName = 'InstallerName'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 139
        end
        object tvSummaryEmployeeID: TcxGridDBColumn
          Caption = 'Employee ID'
          DataBinding.FieldName = 'EmployeeID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          HeaderAlignmentHorz = taCenter
          Width = 73
        end
        object tvSummaryJobNum: TcxGridDBColumn
          Caption = 'Job#'
          DataBinding.FieldName = 'JobNum'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvSummaryDateStartTime: TcxGridDBColumn
          Caption = 'Date Worked'
          DataBinding.FieldName = 'DateStartTime'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 73
        end
        object tvSummaryInstallHours: TcxGridDBColumn
          Caption = 'Install Hours'
          DataBinding.FieldName = 'InstallHours'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.00;(,0.00)'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvSummaryFixInstallHours: TcxGridDBColumn
          Caption = 'Fix Install Hours'
          DataBinding.FieldName = 'FixInstallHours'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.00;(,0.00)'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvSummaryWorkOrderHours: TcxGridDBColumn
          Caption = 'Work Order Hours'
          DataBinding.FieldName = 'WorkOrderHours'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.00;(,0.00)'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvSummaryDeliveryHours: TcxGridDBColumn
          Caption = 'Delivery Hours'
          DataBinding.FieldName = 'DeliveryHours'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.00;(,0.00)'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvSummaryTotalHours: TcxGridDBColumn
          Caption = 'Total Hours'
          DataBinding.FieldName = 'TotalHours'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.00;(,0.00)'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
      end
      object lvSummary: TcxGridLevel
        Caption = 'Summary'
        GridView = tvSummary
      end
    end
  end
  object SaveDialog1: TSaveDialog
    FilterIndex = 0
    Left = 110
    Top = 261
  end
  object qrySummary: TADODataSet
    Connection = dmJobHours.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @STARTDATE'#9'DATETIME = :StartDate'#13#10'DECLARE @ENDDATE'#9'DATET' +
      'IME = :EndDate'#13#10'SELECT '#13#10#9' H.submittingUser'#13#10#9',H.InstallerName'#13#10 +
      #9',H.EmployeeID'#13#10#9',D.JobNum'#13#10#9',H.DateStartTime'#13#10#9',SUM(D.InstallHo' +
      'urs) AS InstallHours'#13#10#9',SUM(D.FixInstallHours) AS FixInstallHour' +
      's'#13#10#9',SUM(D.WorkorderHours) AS WorkOrderHours'#13#10#9',SUM(D.DeliveryHo' +
      'urs) AS DeliveryHours'#13#10#9',ISNULL(SUM(D.InstallHours),0)'#13#10#9' +ISNUL' +
      'L(SUM(D.FixInstallHours),0)'#13#10#9' +ISNULL(SUM(D.WorkorderHours),0)'#13 +
      #10#9' +ISNULL(SUM(D.DeliveryHours),0) AS TotalHours'#13#10'FROM _dmJobHou' +
      'rsHeader H'#13#10#9'INNER JOIN _dmJobHoursDetail D ON D.HeaderID = H.ID' +
      #13#10'WHERE CONVERT(VARCHAR(10),H.DateStartTime, 120) BETWEEN CONVER' +
      'T(VARCHAR(10),@STARTDATE, 120) AND CONVERT(VARCHAR(10),@ENDDATE,' +
      ' 120)'#13#10'GROUP BY '#13#10#9' H.submittingUser'#13#10#9',H.InstallerName'#13#10#9',H.Emp' +
      'loyeeID'#13#10#9',D.JobNum'#13#10#9',H.DateStartTime'#13#10'ORDER BY'#13#10#9' CONVERT(VARC' +
      'HAR(10),H.DateStartTime,101)'#13#10#9',H.submittingUser'#13#10#13#10
    Parameters = <
      item
        Name = 'StartDate'
        DataType = ftDateTime
        Size = -1
        Value = 44515d
      end
      item
        Name = 'EndDate'
        DataType = ftDateTime
        Size = -1
        Value = 44515d
      end>
    Left = 112
    Top = 167
  end
  object dsSummary: TDataSource
    DataSet = qrySummary
    Left = 112
    Top = 215
  end
  object MainMenu: TMainMenu
    Left = 232
    Top = 217
    object Report1: TMenuItem
      Caption = 'Report'
      object NoSubmissions1: TMenuItem
        Caption = 'No Submissions'
        OnClick = NoSubmissions1Click
      end
      object TotalSubmittedHours1: TMenuItem
        Caption = 'Total Submitted Hours'
        OnClick = TotalSubmittedHours1Click
      end
    end
    object Modules1: TMenuItem
      Caption = 'Modules'
      object Aliases1: TMenuItem
        Caption = 'Aliases'
        OnClick = Aliases1Click
      end
    end
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 576
    Top = 305
  end
end

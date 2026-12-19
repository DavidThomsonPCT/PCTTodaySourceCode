object frmJobScheduleDatesChangeLog: TfrmJobScheduleDatesChangeLog
  Left = 0
  Top = 0
  Caption = 'Job Schedule Change Log'
  ClientHeight = 596
  ClientWidth = 1437
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnShow = FormShow
  TextHeight = 15
  object pnlDateChangeInfo: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 1437
    Height = 555
    Align = alClient
    Buttons = []
    Caption = 'Date Change Information'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    object pnlGrid: TPanel
      Left = 1
      Top = 79
      Width = 1429
      Height = 469
      Align = alClient
      TabOrder = 0
      object grdChangeLog: TcxGrid
        Left = 1
        Top = 22
        Width = 1427
        Height = 446
        Align = alClient
        TabOrder = 0
        object btvChangeLog: TcxGridDBTableView
          Navigator.Buttons.CustomButtons = <>
          ScrollbarAnnotations.CustomAnnotations = <>
          OnCanFocusRecord = btvChangeLogCanFocusRecord
          OnEditing = btvChangeLogEditing
          OnEditKeyDown = btvChangeLogEditKeyDown
          DataController.DataSource = dsChangeLog
          DataController.Filter.Options = [fcoCaseInsensitive]
          DataController.KeyFieldNames = 'ID'
          DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <>
          DataController.Summary.SummaryGroups = <>
          NewItemRow.InfoText = 'Select Product line to Adjust Schedule'
          NewItemRow.Visible = True
          OptionsBehavior.AlwaysShowEditor = True
          OptionsBehavior.FocusCellOnTab = True
          OptionsBehavior.FocusFirstCellOnNewRecord = True
          OptionsBehavior.GoToNextCellOnEnter = True
          OptionsBehavior.FocusCellOnCycle = True
          OptionsCustomize.ColumnFiltering = False
          OptionsCustomize.ColumnGrouping = False
          OptionsCustomize.ColumnHorzSizing = False
          OptionsCustomize.ColumnMoving = False
          OptionsCustomize.ColumnSorting = False
          OptionsCustomize.ColumnsQuickCustomization = True
          OptionsSelection.InvertSelect = False
          OptionsView.CellAutoHeight = True
          OptionsView.GroupByBox = False
          OptionsView.HeaderAutoHeight = True
          Styles.ContentOdd = dmOperations.styOddRow
          OnColumnHeaderClick = btvChangeLogColumnHeaderClick
          object btvChangeLogID: TcxGridDBColumn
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
          object btvChangeLogJobID: TcxGridDBColumn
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
          object btvChangeLogProjectID: TcxGridDBColumn
            DataBinding.FieldName = 'ProjectID'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '0'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 55
          end
          object btvChangeLogProductLineID: TcxGridDBColumn
            Caption = 'Product Line'
            DataBinding.FieldName = 'ProductLineID'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxLookupComboBoxProperties'
            Properties.Alignment.Horz = taCenter
            Properties.GridMode = True
            Properties.KeyFieldNames = 'ID'
            Properties.ListColumns = <
              item
                FieldName = 'ProductLine'
              end>
            Properties.ListOptions.GridLines = glNone
            Properties.ListOptions.ShowHeader = False
            Properties.ListSource = dsProductLine
            HeaderAlignmentHorz = taCenter
            Styles.OnGetContentStyle = btvChangeLogProductLineIDStylesGetContentStyle
            Width = 95
          end
          object btvChangeLogLoggedBy: TcxGridDBColumn
            Caption = 'Logged By'
            DataBinding.FieldName = 'LoggedBy'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 55
          end
          object btvChangeLogLoggedDate: TcxGridDBColumn
            Caption = 'Logged Date'
            DataBinding.FieldName = 'LoggedDate'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxDateEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.AssignedValues.DisplayFormat = True
            Properties.ShowTime = False
            HeaderAlignmentHorz = taCenter
            Width = 68
          end
          object btvChangeLogMaterialReceived: TcxGridDBColumn
            Caption = 'Project Schedule'
            DataBinding.FieldName = 'ProjectMaterialReceivedAdj'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '0'
            HeaderAlignmentHorz = taCenter
            Width = 65
          end
          object btvChangeLogMaterialReceivedAdj: TcxGridDBColumn
            Caption = 'Job Schedule Adjustment'
            DataBinding.FieldName = 'MaterialReceivedAdj'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '0'
            HeaderAlignmentHorz = taCenter
            Width = 75
          end
          object btvChangeLogMaterialReceivedDate: TcxGridDBColumn
            Caption = 'Schedule Date'
            DataBinding.FieldName = 'MaterialReceivedDate'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxDateEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DateButtons = [btnClear, btnToday]
            Properties.DisplayFormat = 'mm/dd/yy'
            Properties.OnEditValueChanged = btvChangeLogMaterialReceivedDatePropertiesEditValueChanged
            HeaderAlignmentHorz = taCenter
            Styles.Header = dmOperations.styBold
            Width = 76
          end
          object btvChangeLogMaterialReceivedActual: TcxGridDBColumn
            Caption = 'Actual Date'
            DataBinding.FieldName = 'MaterialReceivedActual'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxDateEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = 'mm/dd/yy'
            HeaderAlignmentHorz = taCenter
            Width = 76
          end
          object btvChangeLogMaterialDelivery: TcxGridDBColumn
            Caption = 'Project Schedule'
            DataBinding.FieldName = 'ProjectMaterialDeliveryAdj'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '0'
            HeaderAlignmentHorz = taCenter
            Width = 65
          end
          object btvChangeLogMaterialDeliveryAdj: TcxGridDBColumn
            Caption = 'Job Schedule Adjustment'
            DataBinding.FieldName = 'MaterialDeliveryAdj'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '0'
            HeaderAlignmentHorz = taCenter
            Width = 75
          end
          object btvChangeLogMaterialDeliveryDate: TcxGridDBColumn
            Caption = 'Schedule Date'
            DataBinding.FieldName = 'MaterialDeliveryDate'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxDateEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DateButtons = [btnClear, btnToday]
            Properties.DisplayFormat = 'mm/dd/yy'
            Properties.OnEditValueChanged = btvChangeLogMaterialDeliveryDatePropertiesEditValueChanged
            HeaderAlignmentHorz = taCenter
            Styles.Header = dmOperations.styBold
            Width = 76
          end
          object btvChangeLogMaterialDeliveryActual: TcxGridDBColumn
            Caption = 'Actual Date'
            DataBinding.FieldName = 'MaterialDeliveryActual'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxDateEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = 'mm/dd/yy'
            HeaderAlignmentHorz = taCenter
            Width = 76
          end
          object btvChangeLogInstallStart: TcxGridDBColumn
            Caption = 'Project Schedule'
            DataBinding.FieldName = 'ProjectInstallStartAdj'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '0'
            HeaderAlignmentHorz = taCenter
            Width = 65
          end
          object btvChangeLogInstallStartAdj: TcxGridDBColumn
            Caption = 'Job Schedule Adjustment'
            DataBinding.FieldName = 'InstallStartAdj'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '0'
            HeaderAlignmentHorz = taCenter
            Width = 75
          end
          object btvChangeLogInstallStartDate: TcxGridDBColumn
            Caption = 'Schedule Date'
            DataBinding.FieldName = 'InstallStartDate'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxDateEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DateButtons = [btnClear, btnToday]
            Properties.DisplayFormat = 'mm/dd/yy'
            Properties.OnEditValueChanged = btvChangeLogInstallStartDatePropertiesEditValueChanged
            HeaderAlignmentHorz = taCenter
            Styles.Header = dmOperations.styBold
            Width = 76
          end
          object btvChangeLogInstallStartActual: TcxGridDBColumn
            Caption = 'Actual Date'
            DataBinding.FieldName = 'InstallStartActual'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxDateEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = 'mm/dd/yy'
            HeaderAlignmentHorz = taCenter
            Width = 76
          end
          object btvChangeLogInstallComplete: TcxGridDBColumn
            Caption = 'Project Schedule'
            DataBinding.FieldName = 'ProjectInstallCompleteAdj'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '0'
            HeaderAlignmentHorz = taCenter
            Width = 67
          end
          object btvChangeLogInstallCompleteAdj: TcxGridDBColumn
            Caption = 'Job Schedule Adjustment'
            DataBinding.FieldName = 'InstallCompleteAdj'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '0'
            HeaderAlignmentHorz = taCenter
            Width = 75
          end
          object btvChangeLogInstallCompleteDate: TcxGridDBColumn
            Caption = 'Schedule Date'
            DataBinding.FieldName = 'InstallCompleteDate'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxDateEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = 'mm/dd/yy'
            Properties.OnEditValueChanged = btvChangeLogInstallCompleteDatePropertiesEditValueChanged
            HeaderAlignmentHorz = taCenter
            Styles.Header = dmOperations.styBold
            Width = 76
          end
          object btvChangeLogInstallCompleteActual: TcxGridDBColumn
            Caption = 'Actual Date'
            DataBinding.FieldName = 'InstallCompleteActual'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxDateEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = 'mm/dd/yy'
            HeaderAlignmentHorz = taCenter
            Width = 76
          end
        end
        object lvChangeLog: TcxGridLevel
          GridView = btvChangeLog
        end
      end
      object pnlHeader: TPanel
        Left = 1
        Top = 1
        Width = 1427
        Height = 21
        Align = alTop
        BevelOuter = bvNone
        TabOrder = 1
        object StaticText1: TStaticText
          Left = 12
          Top = 2
          Width = 220
          Height = 19
          Alignment = taCenter
          AutoSize = False
          BevelKind = bkSoft
          Caption = 'Product Line info'
          TabOrder = 0
        end
        object StaticText2: TStaticText
          Left = 230
          Top = 2
          Width = 294
          Height = 19
          Alignment = taCenter
          AutoSize = False
          BevelKind = bkSoft
          Caption = 'Material Received Schedule from Cabinet Delivery'
          TabOrder = 1
        end
        object StaticText3: TStaticText
          Left = 522
          Top = 2
          Width = 294
          Height = 19
          Alignment = taCenter
          AutoSize = False
          BevelKind = bkSoft
          Caption = 'Material Delivery Schedule from Material Received'
          TabOrder = 2
        end
        object StaticText4: TStaticText
          Left = 814
          Top = 2
          Width = 294
          Height = 19
          Alignment = taCenter
          AutoSize = False
          BevelKind = bkSoft
          Caption = 'Install Start after Schedule Material Delivery'
          TabOrder = 3
        end
        object StaticText5: TStaticText
          Left = 1106
          Top = 2
          Width = 295
          Height = 19
          Alignment = taCenter
          AutoSize = False
          BevelKind = bkSoft
          Caption = 'Install Complete after Schedule Install Start (Duration)'
          TabOrder = 4
        end
      end
    end
    object pnlDeliveryDate: TPanel
      Left = 1
      Top = 24
      Width = 1429
      Height = 55
      Align = alTop
      BevelOuter = bvNone
      TabOrder = 1
      object GroupBox1: TGroupBox
        Left = 10
        Top = 2
        Width = 343
        Height = 45
        Caption = 'Cabinet Delivery Date'
        TabOrder = 0
        object Label7: TLabel
          Left = 10
          Top = 18
          Width = 61
          Height = 15
          Alignment = taCenter
          Caption = 'Committed'
          WordWrap = True
        end
        object Label68: TLabel
          Left = 197
          Top = 18
          Width = 48
          Height = 15
          Alignment = taCenter
          Caption = 'Expected'
          WordWrap = True
        end
        object edtCommitted_Delivery_Date: TcxDBDateEdit
          Left = 77
          Top = 15
          DataBinding.DataField = 'Committed_Delivery_Date'
          DataBinding.DataSource = dsJobInfo
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          StyleDisabled.TextColor = clWindowText
          TabOrder = 0
          Width = 85
        end
        object edtCustomerExpectedDelivery: TcxDBDateEdit
          Left = 248
          Top = 15
          DataBinding.DataField = 'Customer_Expected_Delivery'
          DataBinding.DataSource = dsJobInfo
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Properties.OnEditValueChanged = edtCustomerExpectedDeliveryPropertiesEditValueChanged
          TabOrder = 1
          Width = 85
        end
      end
    end
  end
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 1437
    Height = 41
    Align = alTop
    TabOrder = 1
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 94
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmOperations.ButtonImageList
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      object Separator1: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'Separator1'
        Style = tbsSeparator
      end
      object btnSave: TToolButton
        Left = 8
        Top = 0
        Action = acSave
      end
      object btnCancel: TToolButton
        Left = 47
        Top = 0
        Action = acCancel
      end
      object ToolButton1: TToolButton
        Left = 86
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 2
        Style = tbsSeparator
      end
    end
  end
  object datJobInfo: TFDQuery
    AfterOpen = datJobInfoAfterOpen
    Connection = dmOperations.conMPCS
    SQL.Strings = (
      'SELECT '
      #9'JD.ID'
      #9',JD.JobNum'
      #9',JD.Part'
      #9',JD.Sales_Initial'
      #9',JD.Job_Name'
      #9',JD.Buyer'
      #9',JD.Owner'
      #9',JD.ProjectID'
      #9',CTL.Street_Num'
      #9',CTL.Street_Name'
      #9',CTL.SuitePOBox'
      #9',JD.Job_Location'
      #9',CTL.State'
      #9',CTL.Zip'
      #9',JD.ContractorID'
      #9',JD.pd_Plan'
      #9',C.Name AS ContractorName'
      #9',JD.JobStatus'
      #9',JD.Committed_Delivery_Date'
      #9',JD.Customer_Expected_Delivery'
      
        #9',CASE WHEN LEN(JD.Part) = 0 THEN CAST(JD.JobNum AS VARCHAR(10))' +
        ' ELSE CAST(JD.JobNum AS VARCHAR(10))+'#39'-'#39'+JD.Part END AS JobNumPa' +
        'rt'
      #9',PP.ProjectName'
      'FROM PCJobData JD'
      #9'INNER JOIN customteamlog CTL ON CTL.jobnum = JD.ID'
      #9'LEFT OUTER JOIN Contractor C ON C.ID = JD.ContractorID'
      #9'LEFT OUTER JOIN ProductProjects PP ON PP.ID = JD.ProjectID'
      'WHERE JD.ID = :JobID')
    Left = 382
    Top = 73
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 402563
      end>
  end
  object dsJobInfo: TDataSource
    DataSet = datJobInfo
    Left = 410
    Top = 73
  end
  object alDB: TActionList
    Images = dmOperations.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 280
    Top = 8
    object acSave: TAction
      Category = 'DBAction'
      Caption = '&Save'
      Hint = 'Save all changes made'
      ImageIndex = 0
      ShortCut = 16467
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Category = 'DBAction'
      Caption = '&Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 1
      ShortCut = 16474
      OnExecute = acCancelExecute
    end
  end
  object dsChangeLog: TDataSource
    DataSet = datChangeLog
    Left = 481
    Top = 288
  end
  object qryProductLine: TFDQuery
    Connection = dmOperations.conMPCS
    SQL.Strings = (
      'SELECT PL.ID, PL.ProductLine'
      'FROM ProductLine PL'
      #9'INNER JOIN ProductJobSchedule PJS ON PJS.ProductLineID = PL.ID'
      'WHERE PJS.JobID = :JobID')
    Left = 81
    Top = 232
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsProductLine: TDataSource
    DataSet = qryProductLine
    Left = 81
    Top = 264
  end
  object datChangeLog: TFDQuery
    AfterOpen = datChangeLogAfterOpen
    AfterPost = datChangeLogAfterPost
    OnNewRecord = datChangeLogNewRecord
    Connection = dmOperations.conMPCS
    SQL.Strings = (
      'SELECT CL.ID'
      #9',CL.JobID'
      #9',CL.ProjectID'
      #9',CL.ProductLineID'
      ''
      #9',CL.ProjectMaterialReceivedAdj'
      #9',CL.MaterialReceivedDate'
      #9',CL.MaterialReceivedAdj'
      #9',CL.MaterialReceivedActual'
      ''
      #9',CL.ProjectMaterialDeliveryAdj'
      #9',CL.MaterialDeliveryDate'
      #9',CL.MaterialDeliveryAdj'
      #9',CL.MaterialDeliveryActual'
      ''
      #9',CL.ProjectInstallStartAdj'
      #9',CL.InstallStartDate'
      #9',CL.InstallStartAdj'
      #9',CL.InstallStartActual'
      ''
      #9',CL.ProjectInstallCompleteAdj'
      #9',CL.InstallCompleteDate'
      #9',CL.InstallCompleteAdj'
      #9',CL.InstallCompleteActual '
      ''
      #9',CL.LoggedBy'
      #9',CL.LoggedDate'
      'FROM ChangeLog_ProductJobSchedule CL'
      'WHERE JobID = :JobID '
      'ORDER BY CL.ID DESC')
    Left = 481
    Top = 256
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 407322
      end>
  end
  object qryProjectSchedule: TFDQuery
    Connection = dmOperations.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT ProjectID'
      #9',ProductLineID'
      #9',MaterialReceived'
      #9',MaterialDelivery'
      #9',InstallStart'
      #9',InstallComplete'
      'FROM ProductProjectProductLines '
      'WHERE ProjectID = :ProjectID AND ProductLineID = :ProductLineID')
    Left = 225
    Top = 264
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end
      item
        Name = 'PRODUCTLINEID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 2
      end>
  end
  object updJobSchedule: TFDCommand
    Connection = dmOperations.conMPCS
    CommandText.Strings = (
      'DECLARE @JOBID INT = :JobID'
      'DECLARE @PRODUCTLINEID INT = :ProductLineID'
      ''
      'UPDATE ProductJobSchedule'
      
        #9'SET MaterialReceivedDate = COALESCE(CL.MaterialReceivedDate, PJ' +
        'S.MaterialReceivedDate)'
      
        #9',MaterialReceivedAdj = COALESCE(CL.MaterialReceivedAdj, PJS.Mat' +
        'erialReceivedAdj)'
      
        #9',MaterialDeliveryDate = COALESCE(CL.MaterialDeliveryDate, PJS.M' +
        'aterialDeliveryDate)'
      
        #9',MaterialDeliveryAdj = COALESCE(CL.MaterialDeliveryAdj, PJS.Mat' +
        'erialDeliveryAdj)'
      
        #9',InstallStartDate = COALESCE(CL.InstallStartDate, PJS.InstallSt' +
        'artDate)'
      
        #9',InstallStartAdj = COALESCE(CL.InstallStartAdj, PJS.InstallStar' +
        'tAdj)'
      
        #9',InstallCompleteDate = COALESCE(CL.InstallCompleteDate, PJS.Ins' +
        'tallCompleteDate)'
      
        #9',InstallCompleteAdj = COALESCE(CL.InstallCompleteAdj, PJS.Insta' +
        'llCompleteAdj)'
      
        'FROM (SELECT TOP 1 * FROM ChangeLog_ProductJobSchedule ORDER BY ' +
        'ID DESC) CL'
      
        #9'INNER JOIN ProductJobSchedule PJS ON PJS.JobID = CL.JobID AND P' +
        'JS.ProductLineID = CL.ProductLineID'
      'WHERE CL.JobID = @JOBID AND CL.ProductLineID = @PRODUCTLINEID')
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PRODUCTLINEID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    Left = 633
    Top = 240
  end
  object qryActuals: TFDQuery
    Connection = dmOperations.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @JOBID INT = :JobID'
      'DECLARE @PRODUCTLINEID INT = :ProductLineID'
      ''
      'SELECT * '
      'FROM '
      #9'(SELECT '
      #9#9' P.ID AS JobID'
      #9#9',1 AS ProductLineID'
      #9#9',P.Closed_by_Mfg AS MaterialReceivedActual'
      #9#9',P.Shipped AS MaterialDeliveryActual'
      #9#9',NULL AS InstallStartActual'
      #9#9',P.InstallScorecardDate AS InstallCompleteActual '
      
        #9'FROM (SELECT ID, Closed_by_Mfg, Shipped, Planned_Install_Date, ' +
        'InstallScorecardDate FROM PCJobData ) P '
      #9'WHERE P.ID = @JOBID'
      #9'UNION ALL'
      '        SELECT '
      #9#9'P.JobID'
      #9#9',2 AS ProductLineID'
      #9#9',P.Materials_Received_Date AS MaterialReceivedActual'
      #9#9',P.DeliveryInstall_Complete AS MaterialDeliveryActual'
      #9#9',P.InstallStart_Date AS InstallStartActual'
      #9#9',P.InstallInspected_Complete AS InstallCompleteActual '
      #9'FROM Appliance_Jobs P'
      #9'WHERE P.JobID = @JOBID'
      #9'UNION ALL'
      #9'SELECT '
      #9#9'P.JobID'
      #9#9',3 AS ProductLineID'
      #9#9',P.Materials_Received_Date AS MaterialReceivedActual'
      #9#9',P.DeliveryInstall_Complete AS MaterialDeliveryActual'
      #9#9',P.InstallStart_Date AS InstallStartActual'
      #9#9',P.InstallInspected_Complete AS InstallCompleteActual '
      #9'FROM CounterTop_Jobs P'
      #9'WHERE P.JobID = @JOBID'
      #9'UNION ALL'
      #9'SELECT '
      #9#9'P.JobID'
      #9#9',5 AS ProductLineID'
      #9#9',P.Materials_Received_Date AS MaterialReceivedActual'
      #9#9',P.DeliveryInstall_Complete AS MaterialDeliveryActual'
      #9#9',P.InstallStart_Date AS InstallStartActual'
      #9#9',P.InstallInspected_Complete AS InstallCompleteActual '
      #9'FROM Tile_Jobs P'
      #9'WHERE P.JobID = @JOBID '
      #9'UNION ALL'
      #9'SELECT '
      #9#9'P.JobID'
      #9#9',6 AS ProductLineID'
      #9#9',P.Materials_Received_Date AS MaterialReceivedActual'
      #9#9',P.DeliveryInstall_Complete AS MaterialDeliveryActual'
      #9#9',P.InstallStart_Date AS InstallStartActual'
      #9#9',P.InstallInspected_Complete AS InstallCompleteActual '
      #9'FROM Wood_Jobs P'
      #9'WHERE P.JobID = @JOBID'
      #9'UNION ALL'
      #9'SELECT '
      #9#9'P.JobID'
      #9#9',7 AS ProductLineID'
      #9#9',P.Materials_Received_Date AS MaterialReceivedActual'
      #9#9',P.DeliveryInstall_Complete AS MaterialDeliveryActual'
      #9#9',P.InstallStart_Date AS InstallStartActual'
      #9#9',P.InstallInspected_Complete AS InstallCompleteActual '
      #9'FROM Carpet_Jobs P'
      #9'WHERE P.JobID = @JOBID'
      #9'UNION ALL'
      #9'SELECT '
      #9#9'P.JobID'
      #9#9',8 AS ProductLineID'
      #9#9',P.Materials_Received_Date AS MaterialReceivedActual'
      #9#9',P.DeliveryInstall_Complete AS MaterialDeliveryActual'
      #9#9',P.InstallStart_Date AS InstallStartActual'
      #9#9',P.InstallInspected_Complete AS InstallCompleteActual '
      #9'FROM Window_Jobs P'
      #9'WHERE P.JobID = @JOBID'
      #9'UNION ALL'
      #9'SELECT '
      #9#9'P.JobID'
      #9#9',9 AS ProductLineID'
      #9#9',P.Materials_Received_Date AS MaterialReceivedActual'
      #9#9',P.DeliveryInstall_Complete AS MaterialDeliveryActual'
      #9#9',P.InstallStart_Date AS InstallStartActual'
      #9#9',P.InstallInspected_Complete AS InstallCompleteActual '
      #9'FROM Design_Jobs P'
      #9'WHERE P.JobID = @JOBID) PJ'
      'WHERE PJ.ProductLineID = @PRODUCTLINEID'
      '')
    Left = 153
    Top = 288
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 407322
      end
      item
        Name = 'PRODUCTLINEID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 6
      end>
  end
  object qrySchedule: TFDQuery
    Connection = dmOperations.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT JobID'
      #9',ProjectID'
      #9',ProductLineID'
      #9',MaterialReceivedDate'
      #9',MaterialReceivedAdj'
      #9',MaterialDeliveryDate'
      #9',MaterialDeliveryAdj'
      #9',InstallStartDate'
      #9',InstallStartAdj'
      #9',InstallCompleteDate'
      #9',InstallCompleteAdj'
      'FROM ProductJobSchedule'
      'WHERE JobID = :JobID AND ProductLineID = :ProductLineID')
    Left = 305
    Top = 288
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 407322
      end
      item
        Name = 'PRODUCTLINEID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 2
      end>
  end
  object qryGetDate: TFDQuery
    Connection = dmOperations.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate, uvLockWait]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @JOBID INT = :JobID'
      'DECLARE @PRODUCTLINEID INT = :ProductLineID'
      'DECLARE @DATE VARCHAR(20) = :ReturnDate'
      ''
      'IF @DATE = '#39'MaterialReceivedDate'#39
      'BEGIN'
      'SELECT '
      #9#9'CASE '
      #9#9#9'WHEN ISNULL(PPL.MaterialReceived, 0) >= 0'
      #9#9#9#9'THEN (SELECT C.CalendarDays'
      
        #9#9#9#9#9'  FROM (SELECT CalendarDays,(ROW_NUMBER() OVER (ORDER BY Ca' +
        'lendarDays)) - 1 AS RowNum'
      #9#9#9#9#9#9#9'FROM Calendar'
      
        #9#9#9#9#9#9#9'WHERE PDSWorkDays = '#39'WorkDay'#39'AND CalendarDays >= ISNULL(J' +
        'D.Committed_Delivery_Date,JD.Customer_Expected_Delivery)'
      #9#9#9#9#9#9#9') C'
      #9#9#9#9#9#9'WHERE C.RowNum = ISNULL(PPL.MaterialReceived, 0))'
      #9#9#9'ELSE (SELECT C.CalendarDays'
      
        #9#9#9#9'  FROM (SELECT CalendarDays,(ROW_NUMBER() OVER (ORDER BY Cal' +
        'endarDays DESC)) - 1 AS RowNum'
      #9#9#9#9#9#9'FROM Calendar'
      
        #9#9#9#9#9#9'WHERE PDSWorkDays = '#39'WorkDay'#39' AND CalendarDays <= ISNULL(J' +
        'D.Committed_Delivery_Date,JD.Customer_Expected_Delivery)'
      #9#9#9#9#9#9') C'
      #9#9#9#9'  WHERE C.RowNum = ABS(ISNULL(PPL.MaterialReceived, 0)))'
      #9#9#9'END AS MaterialReceivedDate'
      #9'FROM ProductJobSchedule PJS'
      
        #9'INNER JOIN ProductProjectProductLines PPL ON PPL.ProjectID = PJ' +
        'S.ProjectID'
      #9#9'AND PPL.ProductLineID = PJS.ProductLineID'
      
        #9'INNER JOIN (SELECT ID,Committed_Delivery_Date,Customer_Expected' +
        '_Delivery FROM PCJobData) JD ON JD.ID = PJS.JobID'
      
        #9'WHERE PJS.JobID = @JOBID AND PJS.ProductLineID = @PRODUCTLINEID' +
        ' '
      'END'
      ''
      'IF @DATE = '#39'MaterialDeliveryDate'#39
      'BEGIN'
      #9'SELECT CASE '
      
        #9#9#9'WHEN ISNULL(PPL.MaterialReceived, 0) + ISNULL(PPL.MaterialDel' +
        'ivery, 0) >= 0'
      #9#9#9#9'THEN (SELECT C.CalendarDays FROM ('
      
        #9#9#9#9#9#9#9'SELECT CalendarDays,(ROW_NUMBER() OVER (ORDER BY Calendar' +
        'Days)) - 1 AS RowNum'
      #9#9#9#9#9#9#9'FROM Calendar'
      
        #9#9#9#9#9#9#9'WHERE PDSWorkDays = '#39'WorkDay'#39' AND CalendarDays >= ISNULL(' +
        'JD.Committed_Delivery_Date,JD.Customer_Expected_Delivery)'
      #9#9#9#9#9#9#9') C'
      
        #9#9#9#9#9#9'WHERE C.RowNum = ISNULL(PPL.MaterialReceived, 0) + ISNULL(' +
        'PPL.MaterialDelivery, 0))'
      #9#9#9'ELSE (SELECT C.CalendarDays'
      
        #9#9#9#9'  FROM (SELECT CalendarDays,(ROW_NUMBER() OVER (ORDER BY Cal' +
        'endarDays DESC)) - 1 AS RowNum'
      #9#9#9#9#9#9'FROM Calendar'
      
        #9#9#9#9#9#9'WHERE PDSWorkDays = '#39'WorkDay'#39' AND CalendarDays <= ISNULL(J' +
        'D.Committed_Delivery_Date,JD.Customer_Expected_Delivery)'
      #9#9#9#9#9#9') C'
      
        #9#9#9#9'  WHERE C.RowNum = ABS(ISNULL(PPL.MaterialReceived, 0) + ISN' +
        'ULL(PPL.MaterialDelivery, 0)))'
      #9#9#9'END AS MaterialDeliveryDate'
      #9'FROM ProductJobSchedule PJS'
      
        #9'INNER JOIN ProductProjectProductLines PPL ON PPL.ProjectID = PJ' +
        'S.ProjectID'
      #9#9'AND PPL.ProductLineID = PJS.ProductLineID'
      
        #9'INNER JOIN (SELECT ID,Committed_Delivery_Date,Customer_Expected' +
        '_Delivery FROM PCJobData) JD ON JD.ID = PJS.JobID'
      
        #9'WHERE PJS.JobID = @JOBID AND PJS.ProductLineID = @PRODUCTLINEID' +
        ' '
      'END'
      ''
      'IF @DATE = '#39'InstallStartDate'#39
      'BEGIN'
      #9'SELECT CASE '
      
        #9#9#9'WHEN ISNULL(PPL.MaterialReceived, 0) + ISNULL(PPL.MaterialDel' +
        'ivery, 0) + ISNULL(PPL.InstallStart, 0) >= 0'
      #9#9#9#9'THEN (SELECT C.CalendarDays'
      
        #9#9#9#9#9'  FROM (SELECT CalendarDays,(ROW_NUMBER() OVER (ORDER BY Ca' +
        'lendarDays)) - 1 AS RowNum'
      #9#9#9#9#9#9#9'FROM Calendar'
      
        #9#9#9#9#9#9#9'WHERE PDSWorkDays = '#39'WorkDay'#39' AND CalendarDays >= ISNULL(' +
        'JD.Committed_Delivery_Date,JD.Customer_Expected_Delivery)'
      #9#9#9#9#9#9#9') C'
      
        #9#9#9#9#9'  WHERE C.RowNum = ISNULL(PPL.MaterialReceived, 0) + ISNULL' +
        '(PPL.MaterialDelivery, 0) + ISNULL(PPL.InstallStart, 0))'
      #9#9#9'ELSE (SELECT C.CalendarDays'
      
        #9#9#9#9'  FROM (SELECT CalendarDays,(ROW_NUMBER() OVER (ORDER BY Cal' +
        'endarDays DESC)) - 1 AS RowNum'
      #9#9#9#9#9#9'FROM Calendar'
      
        #9#9#9#9#9#9'WHERE PDSWorkDays = '#39'WorkDay'#39' AND CalendarDays <= ISNULL(J' +
        'D.Committed_Delivery_Date,JD.Customer_Expected_Delivery)'
      #9#9#9#9#9#9') C'
      
        #9#9#9#9#9'WHERE C.RowNum = ABS(ISNULL(PPL.MaterialReceived, 0) + ISNU' +
        'LL(PPL.MaterialDelivery, 0) + ISNULL(PPL.InstallStart, 0)))'
      #9#9#9'END AS InstallStartDate'
      #9'FROM ProductJobSchedule PJS'
      
        #9'INNER JOIN ProductProjectProductLines PPL ON PPL.ProjectID = PJ' +
        'S.ProjectID'
      #9#9'AND PPL.ProductLineID = PJS.ProductLineID'
      
        #9'INNER JOIN (SELECT ID,Committed_Delivery_Date,Customer_Expected' +
        '_Delivery FROM PCJobData) JD ON JD.ID = PJS.JobID'
      
        #9'WHERE PJS.JobID = @JOBID AND PJS.ProductLineID = @PRODUCTLINEID' +
        ' '
      'END'
      ''
      'IF @DATE = '#39'InstallCompleteDate'#39
      'BEGIN'
      #9'SELECT CASE '
      
        #9#9#9'WHEN ISNULL(PPL.MaterialReceived, 0) + ISNULL(PPL.MaterialDel' +
        'ivery, 0) + ISNULL(PPL.InstallStart, 0) + ISNULL(PPL.InstallComp' +
        'lete, 0) >= 0'
      #9#9#9#9'THEN (SELECT C.CalendarDays'
      
        #9#9#9#9#9'  FROM (SELECT CalendarDays,(ROW_NUMBER() OVER (ORDER BY Ca' +
        'lendarDays)) - 1 AS RowNum'
      #9#9#9#9#9#9#9'FROM Calendar'
      
        #9#9#9#9#9#9#9'WHERE PDSWorkDays = '#39'WorkDay'#39' AND CalendarDays >= ISNULL(' +
        'JD.Committed_Delivery_Date,JD.Customer_Expected_Delivery)'
      #9#9#9#9#9#9#9') C'
      #9#9#9#9#9'  WHERE C.RowNum = ('
      
        #9#9#9#9#9#9#9#9'ISNULL(PPL.MaterialReceived, 0) + ISNULL(PPL.MaterialDel' +
        'ivery, 0) + ISNULL(PPL.InstallStart, 0) + CASE '
      
        #9#9#9#9#9#9#9#9#9#9'WHEN ISNULL(PPL.InstallComplete, 0) > 1 THEN ISNULL(PP' +
        'L.InstallComplete, 0) - 1'
      #9#9#9#9#9#9#9#9#9#9'ELSE 0'
      #9#9#9#9#9#9#9#9#9#9'END))'
      #9#9#9'ELSE (SELECT C.CalendarDays'
      
        #9#9#9#9'  FROM (SELECT CalendarDays,(ROW_NUMBER() OVER (ORDER BY Cal' +
        'endarDays DESC)) - 1 AS RowNum'
      #9#9#9#9#9#9'FROM Calendar'
      
        #9#9#9#9#9#9'WHERE PDSWorkDays = '#39'WorkDay'#39'AND CalendarDays <= ISNULL(JD' +
        '.Committed_Delivery_Date,JD.Customer_Expected_Delivery)'
      #9#9#9#9#9#9') C'
      #9#9#9#9'  WHERE C.RowNum = ABS(('
      
        #9#9#9#9#9#9#9#9'ISNULL(PPL.MaterialReceived, 0)) + ISNULL(PPL.MaterialDe' +
        'livery, 0) + ISNULL(PPL.InstallStart, 0) + CASE '
      #9#9#9#9#9#9#9#9#9'WHEN ISNULL(PPL.InstallComplete, 0) > 1'
      #9#9#9#9#9#9#9#9#9#9'THEN ISNULL(PPL.InstallComplete, 0) - 1'
      #9#9#9#9#9#9#9#9#9'ELSE 0'
      #9#9#9#9#9#9#9#9#9'END))'
      #9#9#9'END AS InstallCompleteDate'
      #9'FROM ProductJobSchedule PJS'
      
        #9'INNER JOIN ProductProjectProductLines PPL ON PPL.ProjectID = PJ' +
        'S.ProjectID'
      #9#9'AND PPL.ProductLineID = PJS.ProductLineID'
      
        #9'INNER JOIN (SELECT ID,Committed_Delivery_Date,Customer_Expected' +
        '_Delivery FROM PCJobData) JD ON JD.ID = PJS.JobID'
      
        #9'WHERE PJS.JobID = @JOBID AND PJS.ProductLineID = @PRODUCTLINEID' +
        ' '
      'END')
    Left = 857
    Top = 336
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PRODUCTLINEID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'RETURNDATE'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryGetScheduleDays: TFDQuery
    Connection = dmOperations.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9'JobID'
      #9',ProductLineID'
      #9',MaterialReceivedAdj'
      #9',MaterialDeliveryAdj'
      #9',InstallStartAdj'
      #9',InstallCompleteAdj'
      'FROM ProductJobSchedule'
      'WHERE JobID = :JobID AND ProductLineID = :ProductLineID')
    Left = 89
    Top = 384
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PRODUCTLINEID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryDaysDiff: TFDQuery
    Connection = dmOperations.conMPCS
    SQL.Strings = (
      'DECLARE @STARTDATE DATETIME = :StartDate'
      'DECLARE @ENDDATE DATETIME = :EndDate'
      ''
      'DECLARE @LOWDATE DATETIME'
      'DECLARE @HIGHDATE DATETIME'
      ''
      'DECLARE @MODIFIER INT'
      ''
      'IF @ENDDATE < @STARTDATE'
      'BEGIN'
      #9'SET @MODIFIER = -1'
      #9'SET @LOWDATE = @ENDDATE'
      #9'SET @HIGHDATE = @STARTDATE'
      'END'
      'ELSE'
      'BEGIN'
      #9'SET @MODIFIER = 1'
      #9'SET @LOWDATE = @STARTDATE'
      #9'SET @HIGHDATE = @ENDDATE'
      'END'
      ''
      'SELECT (COUNT(CalendarDays) - 1) * @MODIFIER AS DaysDiff'
      'FROM Calendar'
      
        'WHERE CONVERT(VARCHAR(10),CalendarDays,120) BETWEEN CONVERT(VARC' +
        'HAR(10),@LOWDATE,120) AND CONVERT(VARCHAR(10),@HIGHDATE,120)'
      #9'AND PDSWorkDays = '#39'Workday'#39)
    Left = 857
    Top = 280
    ParamData = <
      item
        Name = 'STARTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ENDDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryDaysBetween: TFDQuery
    Connection = dmOperations.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @BASEDATE DATETIME = :BaseDate --'#39'04/01/2024'#39
      'DECLARE @INPUTDATE DATETIME = :InputDate --'#39'05/06/2024'#39
      'DECLARE @PROJECTDAYS INT = :ProjectDays --0'
      ''
      'DECLARE @PROJECTEDDATE DATETIME'
      ''
      'IF @PROJECTDAYS > 0'
      'BEGIN'
      #9'SELECT @PROJECTEDDATE = D.CalendarDays'
      #9'FROM'
      
        #9#9'(SELECT CalendarDays, (ROW_NUMBER() OVER(ORDER BY CalendarDays' +
        ') - 1) AS DayNumber'
      #9#9'FROM Calendar'
      #9#9'WHERE CalendarDays >= @BASEDATE AND PDSWorkDays = '#39'workday'#39') D'
      #9'WHERE  DayNumber = @PROJECTDAYS'
      'END'
      'ELSE'
      'BEGIN'
      #9'SELECT @PROJECTEDDATE = D.CalendarDays'
      #9'FROM'
      
        #9#9'(SELECT CalendarDays, (ROW_NUMBER() OVER(ORDER BY CalendarDays' +
        ' DESC) - 1) AS DayNumber'
      #9#9'FROM Calendar'
      #9#9'WHERE CalendarDays <= @BASEDATE AND PDSWorkDays = '#39'workday'#39') D'
      #9'WHERE  DayNumber = ABS(@PROJECTDAYS)'
      'END'
      ''
      'DECLARE @LOWDATE DATETIME'
      'DECLARE @HIGHDATE DATETIME'
      ''
      'DECLARE @MODIFIER INT'
      ''
      'IF @INPUTDATE < @PROJECTEDDATE'
      'BEGIN'
      #9'SET @MODIFIER = -1'
      #9'SET @LOWDATE = @INPUTDATE'
      #9'SET @HIGHDATE = @PROJECTEDDATE'
      'END'
      'ELSE'
      'BEGIN'
      #9'SET @MODIFIER = 1'
      #9'SET @LOWDATE = @PROJECTEDDATE'
      #9'SET @HIGHDATE = @INPUTDATE'
      'END'
      ''
      'SELECT (COUNT(CalendarDays) - 1) * @MODIFIER AS DaysDiff'
      'FROM Calendar'
      
        'WHERE CONVERT(VARCHAR(10),CalendarDays,120) BETWEEN CONVERT(VARC' +
        'HAR(10),@LOWDATE,120) AND CONVERT(VARCHAR(10),@HIGHDATE,120)'
      #9'AND PDSWorkDays = '#39'Workday'#39
      '')
    Left = 857
    Top = 400
    ParamData = <
      item
        Name = 'BASEDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 45383d
      end
      item
        Name = 'INPUTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 45418d
      end
      item
        Name = 'PROJECTDAYS'
        DataType = ftInteger
        ParamType = ptInput
        Value = 0
      end>
  end
end

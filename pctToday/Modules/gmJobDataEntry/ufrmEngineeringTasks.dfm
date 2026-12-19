object frmEngineeringTasks: TfrmEngineeringTasks
  Left = 1092
  Top = 285
  Caption = 'Engineering Parts and Tasks'
  ClientHeight = 529
  ClientWidth = 591
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poOwnerFormCenter
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object ToolBar1: TToolBar
    Left = 0
    Top = 0
    Width = 591
    Height = 39
    ButtonHeight = 38
    ButtonWidth = 39
    Caption = 'ToolBar1'
    DrawingStyle = dsGradient
    Images = dmJobDataEntry.ButtonImageList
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
    object ToolButton3: TToolButton
      Left = 86
      Top = 0
      Width = 8
      Caption = 'ToolButton3'
      ImageIndex = 2
      Style = tbsSeparator
    end
  end
  object pnlMain: TPanel
    Left = 0
    Top = 39
    Width = 591
    Height = 490
    Align = alClient
    TabOrder = 1
    object pnlBasicJobInfo: TJvCaptionPanel
      Left = 1
      Top = 1
      Width = 589
      Height = 96
      Align = alTop
      Buttons = []
      Caption = 'Job Information'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clWhite
      CaptionFont.Height = -11
      CaptionFont.Name = 'Tahoma'
      CaptionFont.Style = [fsBold]
      Locked = True
      Enabled = False
      OutlookLook = True
      ParentShowHint = False
      Resizable = False
      ShowHint = True
      TabOrder = 0
      object Label1: TLabel
        Left = 17
        Top = 64
        Width = 163
        Height = 13
        Caption = 'This Job Has Pre Order Materials: '
      end
      object lblJobNum: TcxLabel
        Left = 16
        Top = 28
        Caption = 'Job #'
      end
      object edJobNum: TcxDBTextEdit
        Left = 54
        Top = 27
        DataBinding.DataField = 'JobNum'
        DataBinding.DataSource = dsJobData
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Style.Color = clBtnFace
        TabOrder = 1
        Width = 84
      end
      object lblPart: TcxLabel
        Left = 155
        Top = 28
        Caption = 'Part'
      end
      object edPart: TcxDBTextEdit
        Left = 185
        Top = 27
        DataBinding.DataField = 'Part'
        DataBinding.DataSource = dsJobData
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Style.Color = clBtnFace
        TabOrder = 3
        Width = 32
      end
      object lblJobName: TcxLabel
        Left = 247
        Top = 28
        Caption = 'Job Name'
      end
      object edJobName: TcxDBTextEdit
        Left = 304
        Top = 27
        BeepOnEnter = False
        DataBinding.DataField = 'Job_Name'
        DataBinding.DataSource = dsJobData
        ParentFont = False
        Properties.ReadOnly = True
        Style.Color = clBtnFace
        TabOrder = 5
        Width = 248
      end
      object cbHasPreOrderMaterials: TcxDBCheckBox
        Left = 186
        Top = 61
        DataBinding.DataField = 'HasPreOrderMaterials'
        DataBinding.DataSource = dsPCJobData
        TabOrder = 6
        OnClick = cbHasPreOrderMaterialsClick
      end
      object btnEmail: TButton
        Left = 224
        Top = 54
        Width = 37
        Height = 34
        Hint = 'Notify Alan of PreOrder'
        ImageIndex = 14
        Images = dmJobDataEntry.ButtonImageList
        TabOrder = 7
        OnClick = btnEmailClick
      end
    end
    object pnlEngineeringParts: TJvCaptionPanel
      Left = 1
      Top = 97
      Width = 589
      Height = 392
      Align = alClient
      AutoDrag = False
      Buttons = []
      Caption = 'Engineering'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clWhite
      CaptionFont.Height = -11
      CaptionFont.Name = 'Tahoma'
      CaptionFont.Style = [fsBold]
      Locked = True
      OutlookLook = True
      Resizable = False
      TabOrder = 1
      object grdPartsQty: TcxGrid
        Left = 1
        Top = 24
        Width = 581
        Height = 361
        Align = alClient
        TabOrder = 0
        RootLevelOptions.DetailTabsPosition = dtpTop
        object tvPartsQty: TcxGridDBTableView
          OnKeyDown = tvPartsQtyKeyDown
          Navigator.Buttons.CustomButtons = <>
          ScrollbarAnnotations.CustomAnnotations = <>
          OnEditing = tvPartsQtyEditing
          OnEditKeyDown = tvPartsQtyEditKeyDown
          DataController.DataSource = dsPartsQty
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <
            item
              Format = ',0'
              Kind = skCount
              Column = tvPartsQtyPartID
            end
            item
              Format = ',0'
              Kind = skSum
              Column = tvPartsQtyTotalPartQty
            end>
          DataController.Summary.SummaryGroups = <>
          NewItemRow.InfoText = 'Click here to add a Part'
          NewItemRow.Visible = True
          OptionsCustomize.ColumnsQuickCustomization = True
          OptionsData.Deleting = False
          OptionsView.CellAutoHeight = True
          OptionsView.ColumnAutoWidth = True
          OptionsView.Footer = True
          OptionsView.GroupByBox = False
          OptionsView.HeaderAutoHeight = True
          Styles.ContentOdd = dmJobDataEntry.styOdd
          Styles.Header = dmJobDataEntry.styBold
          OnColumnHeaderClick = tvPartsQtyColumnHeaderClick
          object tvPartsQtyPartsQtyID: TcxGridDBColumn
            DataBinding.FieldName = 'PartsQtyID'
            Visible = False
            Width = 71
          end
          object tvPartsQtyJobID: TcxGridDBColumn
            DataBinding.FieldName = 'JobID'
            Visible = False
            Width = 74
          end
          object tvPartsQtyPartID: TcxGridDBColumn
            Caption = 'Part'
            DataBinding.FieldName = 'PartID'
            PropertiesClassName = 'TcxLookupComboBoxProperties'
            Properties.KeyFieldNames = 'PartID'
            Properties.ListColumns = <
              item
                FieldName = 'Part'
              end>
            Properties.ListSource = dsEngineeringParts
            Width = 142
          end
          object tvPartsQtyTotalPartQty: TcxGridDBColumn
            Caption = 'Qty'
            DataBinding.FieldName = 'TotalPartQty'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = ',0;(,0)'
            Properties.OnValidate = tvPartsQtyTotalPartQtyPropertiesValidate
            HeaderAlignmentHorz = taCenter
            Width = 88
          end
          object tvPartsQtyComments: TcxGridDBColumn
            DataBinding.FieldName = 'Comments'
            PropertiesClassName = 'TcxMemoProperties'
            Width = 252
          end
        end
        object tvTasks: TcxGridDBTableView
          Navigator.Buttons.CustomButtons = <>
          ScrollbarAnnotations.CustomAnnotations = <>
          DataController.DataSource = dsqryTasksQty
          DataController.Summary.DefaultGroupSummaryItems = <
            item
              Kind = skCount
              Position = spFooter
              Column = tvTasksDepartment
            end
            item
              Format = '0 Hrs'
              Kind = skSum
              Position = spFooter
              Column = tvTasksTotalBaselineHours
            end>
          DataController.Summary.FooterSummaryItems = <
            item
              Format = ',0'
              Kind = skCount
              Column = tvTasksDepartment
            end
            item
              Format = ',0'
              Kind = skSum
              Column = tvTasksTotalBaselineHours
            end>
          DataController.Summary.SummaryGroups = <>
          OptionsCustomize.ColumnsQuickCustomization = True
          OptionsData.Deleting = False
          OptionsData.Editing = False
          OptionsData.Inserting = False
          OptionsView.ColumnAutoWidth = True
          OptionsView.Footer = True
          OptionsView.HeaderAutoHeight = True
          Styles.ContentOdd = dmJobDataEntry.styOdd
          Styles.Header = dmJobDataEntry.styBold
          object tvTasksJobID: TcxGridDBColumn
            DataBinding.FieldName = 'JobID'
            Visible = False
          end
          object tvTasksPartID: TcxGridDBColumn
            DataBinding.FieldName = 'PartID'
            Visible = False
          end
          object tvTasksLaborID: TcxGridDBColumn
            DataBinding.FieldName = 'LaborID'
            Visible = False
          end
          object tvTasksDepartment: TcxGridDBColumn
            DataBinding.FieldName = 'Department'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 100
          end
          object tvTasksWorkCell: TcxGridDBColumn
            Caption = 'Work Cell'
            DataBinding.FieldName = 'WorkCell'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 50
          end
          object tvTasksTask_Group: TcxGridDBColumn
            DataBinding.FieldName = 'Task_Group'
            Visible = False
            Width = 100
          end
          object tvTasksTask_Type: TcxGridDBColumn
            Caption = 'Task'
            DataBinding.FieldName = 'Task_Type'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 100
          end
          object tvTasksTotalTaskQty: TcxGridDBColumn
            Caption = 'Task Qty'
            DataBinding.FieldName = 'TotalTaskQty'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = ',0;(,0)'
            HeaderAlignmentHorz = taCenter
          end
          object tvTasksCompletedTaskQty: TcxGridDBColumn
            Caption = 'Completed Qty'
            DataBinding.FieldName = 'CompletedTaskQty'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = ',0;(,0)'
            HeaderAlignmentHorz = taCenter
          end
          object tvTasksRemainingTaskQty: TcxGridDBColumn
            Caption = 'Remaining Qty'
            DataBinding.FieldName = 'RemainingTaskQty'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = ',0;(,0)'
            Visible = False
            HeaderAlignmentHorz = taCenter
          end
          object tvTasksPercentComplete: TcxGridDBColumn
            Caption = '% Complete'
            DataBinding.FieldName = 'PercentComplete'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = ',0;(,0)'
            HeaderAlignmentHorz = taCenter
          end
          object tvTasksTotalBaselineHours: TcxGridDBColumn
            Caption = 'Total Baseline Hours'
            DataBinding.FieldName = 'TotalBaselineHours'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = ',0.00;(,0.00)'
            OnGetDisplayText = tvTasksTotalBaselineHoursGetDisplayText
            HeaderAlignmentHorz = taCenter
          end
          object tvTasksPart: TcxGridDBColumn
            DataBinding.FieldName = 'Part'
            Visible = False
            Width = 110
          end
          object tvTasksPartType: TcxGridDBColumn
            DataBinding.FieldName = 'PartType'
            Visible = False
            Width = 100
          end
          object tvTasksSort_Dept: TcxGridDBColumn
            DataBinding.FieldName = 'Sort_Dept'
            Visible = False
            Width = 95
          end
          object tvTasksWorkStation: TcxGridDBColumn
            DataBinding.FieldName = 'WorkStation'
            Visible = False
            Width = 100
          end
        end
        object lvPartsQty: TcxGridLevel
          Caption = 'Parts'
          GridView = tvPartsQty
        end
        object lvTasks: TcxGridLevel
          Caption = 'Tasks'
          GridView = tvTasks
        end
      end
    end
  end
  object qryPartsTasks: TADODataSet
    Connection = conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT'#13#10#9' [PartsTasksID]'#13#10#9',[PartID]'#13#10#9',[LaborID]'#13#10#9',[Multiplier' +
      ']'#13#10#9',[ConstructionType]'#13#10#9',[Part]'#13#10#9',[Sort_Dept]'#13#10#9',[Department]' +
      #13#10#9',[WorkCell]'#13#10#9',[Workstation]'#13#10#9',[Task_Type]'#13#10'FROM [mpcs].[dbo' +
      '].[_vMfgPartsTasks]'#13#10'WHERE PartID = :PartID'
    Parameters = <
      item
        Name = 'PartID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Value = 148
      end>
    Left = 32
    Top = 328
  end
  object dsPartsTasks: TDataSource
    DataSet = qryPartsTasks
    Left = 128
    Top = 256
  end
  object qryEngineeringParts: TADODataSet
    Connection = conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9' [ConstructionTypeID]'#13#10#9',[ConstructionType]'#13#10#9',[PartID' +
      ']'#13#10#9',[Part]'#13#10#9',[PartTypeID]'#13#10#9',[PartType]'#13#10'FROM [_vMfgEngineerin' +
      'gParts]'#13#10'ORDER BY [Part]'
    Parameters = <>
    Left = 40
    Top = 288
  end
  object dsEngineeringParts: TDataSource
    DataSet = qryEngineeringParts
    Left = 56
    Top = 256
  end
  object datTasksQty: TADODataSet
    Connection = conMPCS
    CursorType = ctStatic
    CommandText = 
      'SELECT [ManufID]'#13#10'      ,[JobID]'#13#10'      ,[Task_ID]'#13#10'      ,[Tota' +
      'lQty]'#13#10'      ,[Group_Comments]'#13#10'      ,[PartID]'#13#10'      ,[PartsQt' +
      'yID]'#13#10'FROM [Manuf_Task_Quantities] '#13#10'WHERE JobID = :JobID'
    DataSource = dsPartsQty
    IndexFieldNames = 'JobID;PartID'
    MasterFields = 'JobID;PartID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paNullable]
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = Null
      end>
    Left = 112
    Top = 432
  end
  object dspTasksQty: TDataSetProvider
    DataSet = datTasksQty
    Left = 184
    Top = 432
  end
  object cdsTasksQty: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspTasksQty'
    OnNewRecord = cdsTasksQtyNewRecord
    Left = 256
    Top = 432
  end
  object dsTasksQty: TDataSource
    DataSet = cdsTasksQty
    Left = 328
    Top = 432
  end
  object alDB: TActionList
    Images = dmJobDataEntry.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 40
    Top = 432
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
      OnExecute = acSaveExecute
    end
  end
  object datPartsQty: TADODataSet
    Connection = conMPCS
    CursorType = ctStatic
    CommandText = 
      'SELECT     PQ.PartsQtyID, PQ.JobID, PQ.PartID, PQ.TotalPartQty, ' +
      'PQ.Comments, CP.PartTypeID'#13#10'FROM         _MfgPartsQty AS PQ INNE' +
      'R JOIN'#13#10'                      _vMfgConstructionParts AS CP ON PQ' +
      '.PartID = CP.PartID'#13#10'WHERE     (CP.PartTypeID = 7) AND (PQ.JobID' +
      ' = :JobID)'
    DataSource = dsJobData
    IndexFieldNames = 'JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 104
    Top = 360
    object datPartsQtyPartsQtyID: TAutoIncField
      FieldName = 'PartsQtyID'
      ReadOnly = True
    end
    object datPartsQtyJobID: TIntegerField
      FieldName = 'JobID'
    end
    object datPartsQtyPartID: TIntegerField
      FieldName = 'PartID'
    end
    object datPartsQtyTotalPartQty: TFloatField
      FieldName = 'TotalPartQty'
    end
    object datPartsQtyComments: TMemoField
      FieldName = 'Comments'
      BlobType = ftMemo
    end
    object datPartsQtyPartTypeID: TIntegerField
      FieldName = 'PartTypeID'
      ProviderFlags = []
    end
  end
  object dspPartsQty: TDataSetProvider
    DataSet = datPartsQty
    Left = 184
    Top = 360
  end
  object cdsPartsQty: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspPartsQty'
    OnNewRecord = cdsPartsQtyNewRecord
    Left = 256
    Top = 360
  end
  object dsPartsQty: TDataSource
    DataSet = cdsPartsQty
    Left = 328
    Top = 360
  end
  object qryHoursCompleted: TADODataSet
    Connection = conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT CASE WHEN ISNULL(SUM(MTQ.CompletedQty),0) = 0 THEN 0 ELSE' +
      ' 1 END AS HoursCompleted'#13#10'FROM Manuf_Task_Quantities MTQ'#13#10'WHERE ' +
      'MTQ.JobID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paNullable]
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = '386102'
      end>
    Left = 360
    Top = 224
  end
  object cmdUpdatePCJobData: TADOCommand
    Connection = conMPCS
    Parameters = <>
    Left = 472
    Top = 216
  end
  object qryJobData: TADODataSet
    Connection = conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9'ID'#13#10#9',JobNum'#13#10#9',Part'#13#10#9',CASE WHEN LEN(Part) > 0 THEN C' +
      'AST(JobNum AS VARCHAR(10))+'#39'-'#39'+Part ELSE CAST(JobNum AS VARCHAR(' +
      '10)) END AS JobNumPart'#13#10#9',Job_Name'#13#10#9',LongLeadMaterial'#13#10#9',LongLe' +
      'adComments'#13#10#9',LF_Size_Final '#13#10#9',HasPreOrderMaterials'#13#10'FROM PCJob' +
      'Data'#13#10'WHERE ID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 19
        Size = 19
        Value = 3912630000c
      end>
    Left = 424
    Top = 64
  end
  object dsJobData: TDataSource
    DataSet = qryJobData
    Left = 488
    Top = 64
  end
  object qryTasksQty: TADODataSet
    Connection = conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9' TQ.JobID'#13#10#9',TQ.PartID'#13#10#9',TQ.Task_ID AS LaborID'#13#10#9',TQ.' +
      'TotalQty AS TotalTaskQty'#13#10#9',TQ.RemainingQty AS RemainingTaskQty'#13 +
      #10#9',TQ.PercentComplete'#13#10#9',TQ.CompletedQty AS CompletedTaskQty'#13#10#9',' +
      'CP.Part'#13#10#9',CP.PartType'#13#10#9',MT.Sort_Dept'#13#10#9',MT.WorkStation'#13#10#9',MT.T' +
      'ask_Type'#13#10#9',MT.WorkCell'#13#10#9',MT.Task_Group'#13#10#9',MT.Department'#13#10#9',TQ.' +
      'TotalQty / MT.Baseline_UnitsPerHour AS TotalBaselineHours'#13#10'FROM ' +
      '[Manuf_Task_Quantities]  TQ'#13#10#9'LEFT OUTER JOIN _vMfgConstructionP' +
      'arts CP ON CP.PartID = TQ.PartID'#13#10#9'INNER JOIN _vMfgTasks MT ON M' +
      'T.LaborID = TQ.Task_ID'#13#10'WHERE JobID  = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paNullable]
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = '391098'
      end>
    Left = 360
    Top = 168
  end
  object dsqryTasksQty: TDataSource
    DataSet = qryTasksQty
    Left = 448
    Top = 168
  end
  object cmdCreateManufJobQuantities: TADOCommand
    CommandText = 
      'INSERT INTO Manuf_Job_Quantities (JobID)'#13#10'SELECT MTQ.JobID'#13#10'FROM' +
      ' Manuf_Task_Quantities MTQ'#13#10#9'INNER JOIN PCJobData JD ON JD.ID = ' +
      'MTQ.JobID'#13#10#9'LEFT OUTER JOIN Manuf_Job_Quantities MJQ ON MJQ.JobI' +
      'D = MTQ.JobID'#13#10'WHERE MTQ.JobID = :JobID AND  MJQ.JobID IS NULL'#13#10 +
      'GROUP BY JD.JobNum, JD.Part, MTQ.JobID'#13#10'ORDER BY  COUNT(Task_ID)'
    Connection = conMPCS
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paNullable]
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = Null
      end>
    Left = 472
    Top = 272
  end
  object datPCJobData: TADODataSet
    Connection = conMPCS
    CursorType = ctStatic
    CommandText = 'SELECT ID, HasPreOrderMaterials'#13#10'FROM PCJobData'#13#10'WHERE ID = :ID'
    Parameters = <
      item
        Name = 'ID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 19
        Size = 19
        Value = 3929120000c
      end>
    Left = 112
    Top = 304
  end
  object dspPCJobData: TDataSetProvider
    DataSet = datPCJobData
    Left = 184
    Top = 304
  end
  object cdsPCJobData: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspPCJobData'
    AfterApplyUpdates = cdsPCJobDataAfterApplyUpdates
    Left = 256
    Top = 304
  end
  object dsPCJobData: TDataSource
    DataSet = cdsPCJobData
    Left = 328
    Top = 304
  end
  object cmdCreateMTO: TADOCommand
    CommandText = 
      'DECLARE @JOBID'#9'INT = :JobID'#13#10'DECLARE @USERID'#9'VARCHAR(50) = :User' +
      'ID'#13#10'DECLARE @DATE'#9'DATETIME'#13#10#13#10'SET @DATE = CONVERT(VARCHAR(10), G' +
      'ETDATE(), 120)'#13#10';'#13#10'WITH periodsales AS ('#13#10#9#9'SELECT DISTINCT JD.I' +
      'D AS JobID'#13#10#9#9'FROM PCJobData JD '#13#10#9#9#9'LEFT OUTER JOIN MTO M ON JD' +
      '.ID = M.JobID '#13#10#9#9'WHERE JD.ID = @JOBID'#13#10#9')'#13#10#13#10'MERGE MTO su'#13#10'USIN' +
      'G periodsales sa ON su.JobID = sa.JobID'#13#10'WHEN NOT MATCHED BY TAR' +
      'GET THEN'#13#10#9'INSERT (JobID, MTO_LoggedInDate, MTO_LoggedInBy, MTO_' +
      'Stage, MTO_PreOrder_Start_Date, MTO_Preorder_Start_By, HasPreOrd' +
      'erMaterials)'#13#10#9'VALUES (@JOBID, @DATE, @USERID, '#39'1 - MTOs in Prog' +
      'ress'#39',@DATE, @USERID,1);'
    Connection = conMPCS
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
    Left = 472
    Top = 328
  end
  object conMPCS: TADOConnection
    ConnectionString = 
      'Provider=SQLOLEDB.1;Integrated Security=SSPI;Persist Security In' +
      'fo=False;Initial Catalog=mpcs;Data Source=PCT-SQLPROD;'
    LoginPrompt = False
    Provider = 'SQLOLEDB.1'
    Left = 184
    Top = 8
  end
  object spSendSQLEmail: TADOStoredProc
    Connection = conMPCS
    ProcedureName = 'spSendSQLEmail;1'
    Parameters = <
      item
        Name = '@RETURN_VALUE'
        DataType = ftInteger
        Direction = pdReturnValue
        Precision = 10
        Value = Null
      end
      item
        Name = '@USER'
        Attributes = [paNullable]
        DataType = ftString
        Size = 2147483647
        Value = Null
      end
      item
        Name = '@RECIPIENTS'
        Attributes = [paNullable]
        DataType = ftString
        Size = 2147483647
        Value = Null
      end
      item
        Name = '@SUBJECT'
        Attributes = [paNullable]
        DataType = ftString
        Size = 2147483647
        Value = Null
      end
      item
        Name = '@HTMLBODY'
        Attributes = [paNullable]
        DataType = ftString
        Size = 2147483647
        Value = Null
      end
      item
        Name = '@ATTACHMENT'
        Attributes = [paNullable]
        DataType = ftString
        Size = 2147483647
        Value = Null
      end>
    Prepared = True
    Left = 233
    Top = 248
  end
end

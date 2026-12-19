object frmProductionLotsForecastDEF: TfrmProductionLotsForecastDEF
  Left = 2104
  Top = 53
  Caption = 'Unit Forecast DEF'
  ClientHeight = 211
  ClientWidth = 534
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnShow = FormShow
  TextHeight = 13
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 534
    Height = 41
    Align = alTop
    TabOrder = 0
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
      Images = dmProductionLotsForecast.ButtonImageList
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
  object pnlProductionLotsForecast: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 534
    Height = 170
    Align = alClient
    Buttons = []
    Caption = 'Unit Forecast DEF'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object Label1: TLabel
      Left = 114
      Top = 28
      Width = 32
      Height = 13
      Alignment = taRightJustify
      Caption = 'Builder'
      FocusControl = edtBuilderName
    end
    object Label2: TLabel
      Left = 82
      Top = 55
      Width = 64
      Height = 13
      Alignment = taRightJustify
      Caption = 'Project Name'
      FocusControl = edtProjectName
    end
    object Label3: TLabel
      Left = 85
      Top = 82
      Width = 61
      Height = 13
      Alignment = taRightJustify
      Caption = 'Project Start'
      FocusControl = edtStartMonth
    end
    object Label4: TLabel
      Left = 20
      Top = 109
      Width = 126
      Height = 13
      Alignment = taRightJustify
      Caption = 'Forecast Finalized Amount'
      FocusControl = edtForecastFinalizedAmount
    end
    object Label5: TLabel
      Left = 25
      Top = 136
      Width = 121
      Height = 13
      Alignment = taRightJustify
      Caption = 'Forecast Units Per Month'
      FocusControl = edtForecastUnitsPerMonth
    end
    object edtBuilderName: TcxDBTextEdit
      Left = 152
      Top = 25
      DataBinding.DataField = 'BuilderName'
      DataBinding.DataSource = dsProject
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 250
    end
    object edtProjectName: TcxDBTextEdit
      Left = 152
      Top = 52
      DataBinding.DataField = 'ProjectName'
      DataBinding.DataSource = dsProject
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 250
    end
    object edtStartMonth: TcxDBDateEdit
      Left = 152
      Top = 79
      DataBinding.DataField = 'StartMonth'
      DataBinding.DataSource = dsProject
      Properties.Alignment.Horz = taCenter
      Properties.AssignedValues.EditFormat = True
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      Properties.OnValidate = edtStartMonthPropertiesValidate
      TabOrder = 2
      Width = 121
    end
    object edtForecastFinalizedAmount: TcxDBCurrencyEdit
      Left = 152
      Top = 106
      DataBinding.DataField = 'ForecastFinalizedAmount'
      DataBinding.DataSource = dsProject
      Properties.Alignment.Horz = taCenter
      TabOrder = 3
      Width = 121
    end
    object edtForecastUnitsPerMonth: TcxDBCurrencyEdit
      Left = 152
      Top = 133
      DataBinding.DataField = 'ForecastUnitsPerMonth'
      DataBinding.DataSource = dsProject
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = ',0.0;(,0.0)'
      TabOrder = 4
      Width = 121
    end
  end
  object alDB: TActionList
    Images = dmProductionLotsForecast.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 192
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
  object dsProject: TDataSource
    DataSet = datProject
    Left = 352
    Top = 128
  end
  object datProject: TFDQuery
    AfterPost = datProjectAfterPost
    Connection = dmProductionLotsForecast.conMPCS
    SQL.Strings = (
      'SELECT '
      #9'P.ID'
      #9',P.BuilderID'
      #9',C.Name As BuilderName'
      #9',P.ProjectName'
      #9',P.StartMonth'
      #9',P.ForecastFinalizedAmount'
      #9',P.ForecastUnitsPerMonth'
      'FROM ProductProjects P'
      #9'LEFT OUTER JOIN Contractor C ON C.ID = P.BuilderID'
      'WHERE P.ID = :ProjectID')
    Left = 320
    Top = 129
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object cmdForecastShipDate: TFDCommand
    Connection = dmProductionLotsForecast.conMPCS
    CommandText.Strings = (
      'DECLARE @PROJECTID INT = :ProjectID'
      'DECLARE @UNITSPERMONTH DECIMAL(5,2) '
      'DECLARE @STARTDATE DATETIME'
      'DECLARE @STARTOFYEAR DATETIME'
      'DECLARE @ENDOFYEAR DATETIME'
      'DECLARE @DAYS DECIMAL(5,2)'
      'DECLARE @MONTHS INT = 12'
      'DECLARE @DAYSBETWEEN DECIMAL(5,2)'
      ''
      'SELECT'
      #9'@STARTDATE = StartMonth'
      #9',@UNITSPERMONTH = ForecastUnitsPerMonth '
      'FROM ProductProjects WHERE ID = @PROJECTID'
      ''
      'IF ISNULL(@UNITSPERMONTH,0) <> 0'
      'BEGIN'
      #9'SET @STARTDATE = ISNULL(@STARTDATE,GETDATE())'
      
        #9'SET @STARTOFYEAR = (SELECT DATEADD(yy, DATEDIFF(yy, 0, @STARTDA' +
        'TE), 0))'
      
        #9'SET @ENDOFYEAR = (SELECT DATEADD(yy, DATEDIFF(yy, 0, @STARTDATE' +
        ') + 1, -1))'
      ''
      
        #9'SET @DAYS = (SELECT DATEDIFF(dd,@STARTOFYEAR, @ENDOFYEAR)) / 12' +
        '.00'
      ''
      #9'SET @DAYSBETWEEN = @DAYS / @UNITSPERMONTH'
      ''
      #9'DECLARE @TABLE TABLE(JobID INT, ShipDate DATETIME)'
      ''
      #9'INSERT INTO @TABLE '
      #9'SELECT '
      #9#9' JD.ID AS JobID'
      
        #9#9',DATEADD(dd,(SUM(@DAYSBETWEEN) OVER (ORDER BY ISNULL(JD.pd_Rel' +
        'ease,99999) ,ISNULL(JD.pd_BuildSequence,99999) ,JD.ID)), P.Start' +
        'Month)'
      #9'FROM ProductProjects P'
      #9#9'INNER JOIN PCJobData JD ON JD.ProjectID = P.ID'
      #9'WHERE P.ID = @PROJECTID AND'
      #9#9'JD.Sales_Initial = '#39'PD'#39' AND'
      #9#9'JD.Approved_Sales IS NOT NULL AND'
      #9#9'JD.Part IN ('#39'A'#39','#39#39') AND'
      #9#9'JD.Shipped IS NULL'
      #9'ORDER BY '
      #9#9' ISNULL(JD.pd_Release,99999)'
      #9#9',ISNULL(JD.pd_BuildSequence,99999)'
      #9#9',JD.ID;'
      ''
      #9'MERGE PCProductionData su'
      
        #9'USING @TABLE sa ON su.JobID = sa.JobID WHEN MATCHED THEN UPDATE' +
        ' SET su.ForecastShipDate = sa.ShipDate'
      ''
      
        #9'WHEN NOT MATCHED BY TARGET THEN INSERT (JobID, ForecastShipDate' +
        ') VALUES (sa.JobID, sa.ShipDate);'
      'END')
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    Left = 456
    Top = 73
  end
end

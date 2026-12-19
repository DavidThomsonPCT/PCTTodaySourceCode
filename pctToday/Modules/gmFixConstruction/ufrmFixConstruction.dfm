inherited frmFixConstruction: TfrmFixConstruction
  Left = 2104
  Top = 53
  Caption = 'Fix Multiple Constructions'
  ClientHeight = 799
  ClientWidth = 1478
  Position = poOwnerFormCenter
  ExplicitWidth = 1496
  ExplicitHeight = 840
  PixelsPerInch = 96
  TextHeight = 13
  object Splitter1: TSplitter [0]
    Left = 225
    Top = 41
    Height = 739
    ExplicitLeft = 209
    ExplicitTop = -229
    ExplicitHeight = 770
  end
  inherited pctSecureStatusBar: TStatusBar
    Top = 780
    Width = 1478
    ExplicitTop = 780
    ExplicitWidth = 1455
  end
  object pnlToolBar: TPanel [2]
    Left = 0
    Top = 0
    Width = 1478
    Height = 41
    Align = alTop
    TabOrder = 1
    ExplicitWidth = 1455
    object btnFixIt: TButton
      Left = 32
      Top = 8
      Width = 75
      Height = 25
      Caption = 'Fix it'
      TabOrder = 0
      OnClick = btnFixItClick
    end
  end
  object pnlJobs: TJvCaptionPanel [3]
    Left = 0
    Top = 41
    Width = 225
    Height = 739
    Align = alLeft
    Buttons = []
    Caption = 'Jobs'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    object grdJobs: TcxGrid
      Left = 1
      Top = 24
      Width = 217
      Height = 708
      Align = alClient
      TabOrder = 0
      ExplicitWidth = 201
      object tvJobs: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataModeController.GridMode = True
        DataController.DataSource = dsJobs
        DataController.KeyFieldNames = 'JobID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.Header = dmFixConstruction.styBold
        object tvJobsJobID: TcxGridDBColumn
          Caption = 'Job ID'
          DataBinding.FieldName = 'JobID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 53
        end
        object tvJobsJobNum: TcxGridDBColumn
          Caption = 'Job#'
          DataBinding.FieldName = 'JobNum'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvJobsPart: TcxGridDBColumn
          DataBinding.FieldName = 'Part'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 45
        end
        object tvJobsNumOfConstructionTypes: TcxGridDBColumn
          Caption = '# of Constr. Types'
          DataBinding.FieldName = 'NumOfConstructionTypes'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 85
        end
        object tvJobsJob_Name: TcxGridDBColumn
          Caption = 'Job Name'
          DataBinding.FieldName = 'Job_Name'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
      end
      object lvJobs: TcxGridLevel
        GridView = tvJobs
      end
    end
  end
  object pnlMain: TPanel [4]
    Left = 228
    Top = 41
    Width = 1250
    Height = 739
    Align = alClient
    TabOrder = 3
    ExplicitLeft = 218
    ExplicitTop = 47
    ExplicitWidth = 1207
    ExplicitHeight = 413
    object Splitter2: TSplitter
      Left = 1
      Top = 705
      Width = 1248
      Height = 3
      Cursor = crVSplit
      Align = alTop
      ExplicitTop = 201
      ExplicitWidth = 211
    end
    object pnlDetails: TJvCaptionPanel
      Left = 1
      Top = 1
      Width = 1248
      Height = 704
      Align = alTop
      Buttons = []
      Caption = 'Details'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clWhite
      CaptionFont.Height = -13
      CaptionFont.Name = 'Tahoma'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 0
      ExplicitWidth = 1241
      object grdDetails: TcxGrid
        Left = 1
        Top = 24
        Width = 1240
        Height = 673
        Align = alClient
        TabOrder = 0
        ExplicitTop = 25
        ExplicitWidth = 1233
        ExplicitHeight = 585
        object btvDetails: TcxGridDBBandedTableView
          Navigator.Buttons.CustomButtons = <>
          ScrollbarAnnotations.CustomAnnotations = <>
          OnEditing = btvDetailsEditing
          DataController.DataModeController.GridMode = True
          DataController.DataSource = dsDetails
          DataController.KeyFieldNames = 'ManufID'
          DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <>
          DataController.Summary.SummaryGroups = <>
          OptionsBehavior.CellHints = True
          OptionsCustomize.ColumnHidingOnGrouping = False
          OptionsCustomize.ColumnsQuickCustomization = True
          OptionsSelection.MultiSelect = True
          OptionsSelection.ShowCheckBoxesDynamically = True
          OptionsView.CellAutoHeight = True
          OptionsView.HeaderAutoHeight = True
          Styles.ContentOdd = dmFixConstruction.styOddRow
          Styles.Header = dmFixConstruction.styBold
          Styles.BandHeader = dmFixConstruction.styBold
          Bands = <
            item
              Caption = 'Manuf Quantities'
            end
            item
              Caption = 'Parts'
            end
            item
              Caption = 'Changelog'
            end>
          object btvDetailsJobID: TcxGridDBBandedColumn
            DataBinding.FieldName = 'JobID'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 58
            Position.BandIndex = 0
            Position.ColIndex = 0
            Position.RowIndex = 0
          end
          object btvDetailsJobNumPart: TcxGridDBBandedColumn
            Caption = 'Job#'
            DataBinding.FieldName = 'JobNumPart'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 55
            Position.BandIndex = 0
            Position.ColIndex = 1
            Position.RowIndex = 0
          end
          object btvDetailsManufID: TcxGridDBBandedColumn
            Caption = 'Manuf ID'
            DataBinding.FieldName = 'ManufID'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 55
            Position.BandIndex = 0
            Position.ColIndex = 2
            Position.RowIndex = 0
          end
          object btvDetailsPartID: TcxGridDBBandedColumn
            Caption = 'Part ID'
            DataBinding.FieldName = 'PartID'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 55
            Position.BandIndex = 0
            Position.ColIndex = 3
            Position.RowIndex = 0
          end
          object btvDetailsTask_ID: TcxGridDBBandedColumn
            Caption = 'Task ID'
            DataBinding.FieldName = 'Task_ID'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 55
            Position.BandIndex = 0
            Position.ColIndex = 4
            Position.RowIndex = 0
          end
          object btvDetailsTotalQty: TcxGridDBBandedColumn
            Caption = 'Total Qty'
            DataBinding.FieldName = 'TotalQty'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = ',0'
            HeaderAlignmentHorz = taCenter
            Width = 60
            Position.BandIndex = 0
            Position.ColIndex = 5
            Position.RowIndex = 0
          end
          object btvDetailsCompletedQty: TcxGridDBBandedColumn
            Caption = 'Comp. Qty'
            DataBinding.FieldName = 'CompletedQty'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = ',0'
            HeaderAlignmentHorz = taCenter
            Width = 60
            Position.BandIndex = 0
            Position.ColIndex = 6
            Position.RowIndex = 0
          end
          object btvDetailsConstructionType: TcxGridDBBandedColumn
            Caption = 'Construction Type'
            DataBinding.FieldName = 'ConstructionType'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            GroupIndex = 0
            HeaderAlignmentHorz = taCenter
            SortIndex = 0
            SortOrder = soAscending
            Width = 100
            Position.BandIndex = 1
            Position.ColIndex = 0
            Position.RowIndex = 0
          end
          object btvDetailsDepartment: TcxGridDBBandedColumn
            Caption = 'Dept.'
            DataBinding.FieldName = 'Department'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 100
            Position.BandIndex = 1
            Position.ColIndex = 1
            Position.RowIndex = 0
          end
          object btvDetailsPart: TcxGridDBBandedColumn
            DataBinding.FieldName = 'Part'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 150
            Position.BandIndex = 1
            Position.ColIndex = 2
            Position.RowIndex = 0
          end
          object btvDetailsTask_Type: TcxGridDBBandedColumn
            Caption = 'Task Type'
            DataBinding.FieldName = 'Task_Type'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 175
            Position.BandIndex = 1
            Position.ColIndex = 3
            Position.RowIndex = 0
          end
          object btvDetailsTotalPartQty: TcxGridDBBandedColumn
            Caption = 'Total Part Qty'
            DataBinding.FieldName = 'TotalPartQty'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = ',0'
            HeaderAlignmentHorz = taCenter
            Width = 55
            Position.BandIndex = 1
            Position.ColIndex = 4
            Position.RowIndex = 0
          end
          object btvDetailsChangelogID: TcxGridDBBandedColumn
            Caption = 'Change log ID'
            DataBinding.FieldName = 'ChangelogID'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 75
            Position.BandIndex = 2
            Position.ColIndex = 0
            Position.RowIndex = 0
          end
          object btvDetailsOldValue: TcxGridDBBandedColumn
            Caption = 'Old Value'
            DataBinding.FieldName = 'OldValue'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = ',0'
            HeaderAlignmentHorz = taCenter
            Width = 55
            Position.BandIndex = 2
            Position.ColIndex = 1
            Position.RowIndex = 0
          end
          object btvDetailsNewValue: TcxGridDBBandedColumn
            Caption = 'New Value'
            DataBinding.FieldName = 'NewValue'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = ',0'
            HeaderAlignmentHorz = taCenter
            Width = 55
            Position.BandIndex = 2
            Position.ColIndex = 2
            Position.RowIndex = 0
          end
          object btvDetailsLoggedInBy: TcxGridDBBandedColumn
            Caption = 'Logged By'
            DataBinding.FieldName = 'LoggedInBy'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 80
            Position.BandIndex = 2
            Position.ColIndex = 3
            Position.RowIndex = 0
          end
          object btvDetailsLoggedInDate: TcxGridDBBandedColumn
            Caption = 'Logged Date'
            DataBinding.FieldName = 'LoggedInDate'
            PropertiesClassName = 'TcxDateEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 75
            Position.BandIndex = 2
            Position.ColIndex = 4
            Position.RowIndex = 0
          end
        end
        object lvDetails: TcxGridLevel
          GridView = btvDetails
        end
      end
    end
    object pnlSQL: TJvCaptionPanel
      Left = 1
      Top = 708
      Width = 1248
      Height = 30
      Align = alClient
      Buttons = [capMax, capMin]
      Caption = 'SQL'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clWhite
      CaptionFont.Height = -13
      CaptionFont.Name = 'Tahoma'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 1
      OnButtonClick = pnlSQLButtonClick
      ExplicitTop = 700
      ExplicitWidth = 1241
      ExplicitHeight = 25
      object mSQL: TcxMemo
        Left = 1
        Top = 24
        Align = alClient
        TabOrder = 0
        ExplicitLeft = 16
        ExplicitTop = 32
        ExplicitWidth = 825
        ExplicitHeight = 297
        Height = 7
        Width = 1240
      end
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 62
    Top = 88
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 62
  end
  inherited tmrCheckUpdate: TTimer
    Left = 62
    Top = 52
  end
  object dsJobs: TDataSource
    DataSet = qryJobs
    Left = 400
    Top = 272
  end
  object dsDetails: TDataSource
    DataSet = qryDetails
    Left = 648
    Top = 240
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    ScrollbarMode = sbmClassic
    Left = 261
    Top = 338
  end
  object qryJobs: TFDQuery
    Connection = dmFixConstruction.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT DISTINCT'
      #9' MTQ.JobID'
      #9',JD.JobNum'
      #9',JD.Part'
      #9',JD.Job_Name'
      #9',COUNT(DISTINCT PT.ConstructionType) AS NumOfConstructionTypes'
      'FROM Manuf_Task_Quantities MTQ'
      
        #9'INNER JOIN PCJobData JD ON JD.ID = MTQ.JobID AND Shipped IS NUL' +
        'L'
      
        #9'INNER JOIN (SELECT ConstructionType, PartID, LaborID FROM _vMfg' +
        'PartsTasks) PT ON PT.PartID = MTQ.PartID AND PT.LaborID = MTQ.Ta' +
        'sk_ID'
      'GROUP BY '
      #9' MTQ.JobID'
      #9',JD.JobNum'
      #9',JD.Part'
      #9',JD.Job_Name'
      'HAVING COUNT(DISTINCT PT.ConstructionType) > 1')
    Left = 397
    Top = 210
  end
  object qryDetails: TFDQuery
    MasterSource = dsJobs
    MasterFields = 'JobID'
    Connection = dmFixConstruction.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9'MTQ.JobID'
      
        #9',CASE WHEN LEN(JD.Part) = 0 THEN CAST(JD.JobNum AS VARCHAR(10))' +
        ' ELSE CAST(JD.JobNum AS VARCHAR(10))+'#39'-'#39'+JD.Part END AS JobNumPa' +
        'rt'
      #9',MTQ.ManufID'
      #9',MTQ.PartID'
      #9',MTQ.Task_ID'
      #9',MTQ.TotalQty'
      #9',MTQ.CompletedQty'
      #9',PT.ConstructionType'
      #9',PT.Department'
      #9',PT.Part'
      #9',PT.Task_Type'
      #9',PQ.TotalPartQty'
      #9',CL.ID AS ChangelogID'
      #9',CL.OldValue'
      #9',CL.NewValue'
      #9',CL.LoggedInBy'
      #9',CL.LoggedInDate'
      'FROM Manuf_Task_Quantities MTQ'
      #9'INNER JOIN PCJobData JD ON JD.ID = MTQ.JobID'
      
        #9'INNER JOIN (SELECT ConstructionType, PartID, LaborID, Part, Tas' +
        'k_Type, Department FROM _vMfgPartsTasks) PT ON PT.PartID = MTQ.P' +
        'artID AND PT.LaborID = MTQ.Task_ID'
      
        #9'LEFT OUTER JOIN _MfgPartsQty PQ ON PQ.JobID = MTQ.JobID AND PQ.' +
        'PartID = MTQ.PartID'
      
        #9'LEFT OUTER JOIN ChangeLog_MfgQuantities CL ON CL.ManufID = MTQ.' +
        'ManufID'
      'WHERE MTQ.JobID = :JobID'
      'ORDER BY'
      #9'PT.ConstructionType'
      #9',PT.Part'
      #9',PT.Task_Type')
    Left = 645
    Top = 194
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 400506
      end>
  end
end

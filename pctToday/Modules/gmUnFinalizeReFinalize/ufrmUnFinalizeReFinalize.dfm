inherited frmUnFinalizeReFinalize: TfrmUnFinalizeReFinalize
  Left = 2104
  Top = 53
  Caption = 'Un-Finalise / Re-Finalize Job'
  ClientHeight = 607
  ClientWidth = 835
  Position = poOwnerFormCenter
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 853
  ExplicitHeight = 648
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 588
    Width = 835
    ExplicitTop = 588
    ExplicitWidth = 835
  end
  object pnlToolBar: TPanel [1]
    Left = 0
    Top = 0
    Width = 835
    Height = 41
    Align = alTop
    TabOrder = 1
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 336
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmUnFinalizeReFinalize.ButtonImageList
      TabOrder = 0
      object PCTRefreshButton1: TPCTRefreshButton
        Left = 0
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'PCTRefreshButton1'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        GridLink = grdHistory
      end
      object PCTResetGrid1: TPCTResetGrid
        Left = 39
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'PCTResetGrid1'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        GridLink = grdHistory
      end
      object ToolButton1: TToolButton
        Left = 78
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 12
        Style = tbsSeparator
      end
      object PCTCollapseAll1: TPCTCollapseAll
        Left = 86
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'PCTCollapseAll1'
        ImageIndex = 6
        ParentShowHint = False
        ShowHint = True
        GridLink = grdHistory
      end
      object PCTExpandAll1: TPCTExpandAll
        Left = 125
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'PCTExpandAll1'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
        GridLink = grdHistory
      end
      object ToolButton2: TToolButton
        Left = 164
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 12
        Style = tbsSeparator
      end
      object btnExcel: TToolButton
        Left = 172
        Top = 0
        Caption = 'Export to Excel'
        ImageIndex = 11
        OnClick = btnExcelClick
      end
    end
  end
  object cxPageControl1: TcxPageControl [2]
    Left = 0
    Top = 41
    Width = 835
    Height = 547
    Align = alClient
    TabOrder = 2
    Properties.ActivePage = tsHistory
    Properties.CustomButtons.Buttons = <>
    OnChange = cxPageControl1Change
    ClientRectBottom = 547
    ClientRectRight = 835
    ClientRectTop = 24
    object tsUnFinalize: TcxTabSheet
      Caption = 'Un-Finalize'
      ImageIndex = 0
      object pnlUnfinalize: TJvCaptionPanel
        Left = 0
        Top = 0
        Width = 835
        Height = 523
        Align = alClient
        AutoDrag = False
        Buttons = []
        Caption = 'Un-Finalize'
        CaptionPosition = dpTop
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clDefault
        CaptionFont.Height = -13
        CaptionFont.Name = 'Segoe UI'
        CaptionFont.Style = [fsBold]
        OutlookLook = True
        Resizable = False
        TabOrder = 0
        object lblJobNum: TcxLabel
          Left = 106
          Top = 56
          Caption = 'Job #'
          TabOrder = 0
        end
        object edtJobNum: TcxCurrencyEdit
          Tag = 5
          Left = 144
          Top = 55
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          TabOrder = 1
          OnEnter = edtJobNumEnter
          OnExit = edtJobNumExit
          OnKeyDown = edtJobNumKeyDown
          Width = 65
        end
        object lblPart: TcxLabel
          Left = 228
          Top = 57
          Caption = 'Part'
          Properties.Alignment.Horz = taRightJustify
          TabOrder = 2
          AnchorX = 252
        end
        object cbParts: TcxComboBox
          Left = 258
          Top = 55
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsFixedList
          Properties.ImmediateDropDownWhenActivated = True
          Properties.PopupAlignment = taCenter
          TabOrder = 3
          Width = 64
        end
        object edtPart: TcxDBTextEdit
          Left = 258
          Top = 55
          DataBinding.DataField = 'Part'
          Enabled = False
          Properties.Alignment.Horz = taCenter
          StyleDisabled.TextColor = clWindowText
          TabOrder = 4
          Width = 64
        end
        object cxLabel1: TcxLabel
          Left = 67
          Top = 83
          Caption = 'Finalized Date'
          TabOrder = 5
        end
        object edtFinalizedSales: TcxDBDateEdit
          Left = 144
          Top = 82
          DataBinding.DataField = 'Finalized_Sales'
          DataBinding.DataSource = dsJobInfo
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          StyleDisabled.TextColor = clWindowText
          TabOrder = 6
          Width = 121
        end
        object cxLabel2: TcxLabel
          Left = 53
          Top = 110
          Caption = 'Finalized Amount'
          TabOrder = 7
        end
        object edtFinalizedSalesAmount: TcxDBCurrencyEdit
          Left = 144
          Top = 109
          DataBinding.DataField = 'Finalized_Sales_Amount'
          DataBinding.DataSource = dsJobInfo
          Enabled = False
          Properties.Alignment.Horz = taCenter
          StyleDisabled.TextColor = clWindowText
          TabOrder = 8
          Width = 121
        end
        object cxLabel3: TcxLabel
          Left = 357
          Top = 56
          Caption = 'Job Name'
          TabOrder = 9
        end
        object edtJobName: TcxDBTextEdit
          Left = 414
          Top = 55
          DataBinding.DataField = 'Job_Name'
          DataBinding.DataSource = dsJobInfo
          Enabled = False
          Properties.Alignment.Horz = taCenter
          StyleDisabled.TextColor = clWindowText
          TabOrder = 10
          Width = 300
        end
        object btnUnFinalize: TButton
          Left = 299
          Top = 90
          Width = 75
          Height = 25
          Caption = 'Un-Finalize'
          Enabled = False
          TabOrder = 11
          OnClick = btnUnFinalizeClick
        end
        object btnRefinalize: TButton
          Left = 414
          Top = 90
          Width = 75
          Height = 25
          Caption = 'Re-Finalize'
          Enabled = False
          TabOrder = 12
          OnClick = btnRefinalizeClick
        end
      end
    end
    object tsHistory: TcxTabSheet
      Caption = 'History'
      ImageIndex = 1
      object grdHistory: TcxGrid
        Left = 0
        Top = 0
        Width = 835
        Height = 523
        Align = alClient
        TabOrder = 0
        object tvHistory: TcxGridDBTableView
          Navigator.Buttons.CustomButtons = <>
          ScrollbarAnnotations.CustomAnnotations = <>
          OnEditing = tvHistoryEditing
          DataController.DataSource = dsHistory
          DataController.Filter.Options = [fcoCaseInsensitive]
          DataController.KeyFieldNames = 'ID'
          DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
          DataController.Summary.DefaultGroupSummaryItems = <
            item
              Format = ',0'
              Kind = skCount
              Position = spFooter
              Column = tvHistoryJobNum
            end>
          DataController.Summary.FooterSummaryItems = <
            item
              Format = ',0'
              Kind = skCount
              Column = tvHistoryJobNum
            end>
          DataController.Summary.SummaryGroups = <>
          OptionsBehavior.CellHints = True
          OptionsCustomize.ColumnsQuickCustomization = True
          OptionsData.Deleting = False
          OptionsData.Inserting = False
          OptionsView.CellAutoHeight = True
          OptionsView.Footer = True
          OptionsView.GroupFooters = gfAlwaysVisible
          OptionsView.HeaderAutoHeight = True
          Styles.ContentOdd = dmUnFinalizeReFinalize.styOddRow
          OnCustomDrawColumnHeader = tvHistoryCustomDrawColumnHeader
          object tvHistoryID: TcxGridDBColumn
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
          object tvHistoryJobID: TcxGridDBColumn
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
          object tvHistoryJobNum: TcxGridDBColumn
            Caption = 'Job#'
            DataBinding.FieldName = 'JobNum'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '0'
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 55
          end
          object tvHistoryPart: TcxGridDBColumn
            DataBinding.FieldName = 'Part'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 45
          end
          object tvHistoryJob_Name: TcxGridDBColumn
            Caption = 'Job Name'
            DataBinding.FieldName = 'Job_Name'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 200
          end
          object tvHistoryFinalized_Sales: TcxGridDBColumn
            Caption = 'Job Finalized Date'
            DataBinding.FieldName = 'Finalized_Sales'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxDateEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = 'mm/dd/yy'
            HeaderAlignmentHorz = taCenter
            Width = 70
          end
          object tvHistoryFinalizedSales: TcxGridDBColumn
            Caption = 'Un/Re Finalized Date'
            DataBinding.FieldName = 'FinalizedSales'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxDateEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = 'mm/dd/yy'
            HeaderAlignmentHorz = taCenter
            Width = 70
          end
          object tvHistoryFinalized_Sales_Amount: TcxGridDBColumn
            Caption = 'Job Finalized Amount'
            DataBinding.FieldName = 'Finalized_Sales_Amount'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = '$,0;($,0)'
            HeaderAlignmentHorz = taCenter
            Width = 72
          end
          object tvHistoryFinalizedSalesAmount: TcxGridDBColumn
            Caption = 'Un/Re Finalized Amount'
            DataBinding.FieldName = 'FinalizedSalesAmount'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = '$,0;($,0)'
            HeaderAlignmentHorz = taCenter
            Width = 72
          end
          object tvHistoryLoggedBy: TcxGridDBColumn
            Caption = 'Logged By'
            DataBinding.FieldName = 'LoggedBy'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 60
          end
          object tvHistoryLoggedDate: TcxGridDBColumn
            Caption = 'Logged Date'
            DataBinding.FieldName = 'LoggedDate'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxDateEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            SortIndex = 0
            SortOrder = soDescending
            Width = 72
          end
          object tvHistoryReFinalized: TcxGridDBColumn
            Caption = 'Re-Finalized'
            DataBinding.FieldName = 'ReFinalized'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxImageComboBoxProperties'
            Properties.Alignment.Horz = taCenter
            Properties.Items = <
              item
                Description = 'Yes'
                ImageIndex = 0
                Value = 1
              end
              item
                Description = 'No'
                Value = 0
              end>
            HeaderAlignmentHorz = taCenter
          end
        end
        object lvHistory: TcxGridLevel
          GridView = tvHistory
        end
      end
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 662
    Top = 8
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 697
    Top = 8
  end
  inherited tmrCheckUpdate: TTimer
    Left = 627
    Top = 8
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 732
    Top = 8
  end
  object dsJobInfo: TDataSource
    DataSet = qryJobInfo
    Left = 280
    Top = 216
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 592
    Top = 8
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 768
    Top = 8
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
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
      ReportDocument.CreationDate = 45503.431883402780000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object qryJobInfo: TFDQuery
    AfterOpen = qryJobInfoAfterOpen
    Connection = dmUnFinalizeReFinalize.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT ID'
      #9',JobNum'
      #9',Part'
      #9',Finalized_Sales'
      #9',Finalized_Sales_Amount '
      #9',Job_Name'
      'FROM PCJobData'
      'WHERE ID = :JobID')
    Left = 248
    Top = 216
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryGetJobID: TFDQuery
    Connection = dmUnFinalizeReFinalize.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT ID '
      'FROM PCJobData '
      'WHERE JobNum = :JobNum')
    Left = 216
    Top = 281
    ParamData = <
      item
        Name = 'JOBNUM'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryGetParts: TFDQuery
    Connection = dmUnFinalizeReFinalize.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT Part '
      'FROM PCJobData '
      'WHERE JobNum = :JobNum'
      'ORDER BY Part')
    Left = 248
    Top = 281
    ParamData = <
      item
        Name = 'JOBNUM'
        DataType = ftInteger
        ParamType = ptInput
        Value = 48766
      end>
  end
  object qryJobsFound: TFDQuery
    Connection = dmUnFinalizeReFinalize.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT COUNT(ID) AS Matches '
      'FROM PCJobData '
      'WHERE JobNum = :JobNum'
      '')
    Left = 280
    Top = 281
    ParamData = <
      item
        Name = 'JOBNUM'
        DataType = ftInteger
        ParamType = ptInput
        Value = 48766
      end>
  end
  object qryGetJobPartID: TFDQuery
    Connection = dmUnFinalizeReFinalize.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT ID '
      'FROM PCJobData '
      'WHERE JobNum = :JobNum AND Part = :Part')
    Left = 312
    Top = 281
    ParamData = <
      item
        Name = 'JOBNUM'
        DataType = ftInteger
        ParamType = ptInput
        Value = 48766
      end
      item
        Name = 'PART'
        DataType = ftString
        ParamType = ptInput
        Value = 'A'
      end>
  end
  object cmdUnFinalized: TFDCommand
    Connection = dmUnFinalizeReFinalize.conMPCS
    CommandText.Strings = (
      '/* Un-Finalized  */'
      'DECLARE @JOBID INT = :JobID'
      'DECLARE @USERID VARCHAR(50) = :UserID'
      ''
      'SELECT * FROM UnFinalizedJobs'
      ''
      'INSERT INTO UnFinalizedJobs'
      'SELECT ID'
      #9',Finalized_Sales'
      #9',Finalized_Sales_Amount'
      #9',@USERID'
      #9',GETDATE()'
      'FROM PCJobData'
      'WHERE ID = @JOBID'
      ''
      
        'UPDATE PCJobData SET Finalized_Sales_Amount = NULL, Finalized_sa' +
        'les = NULL WHERE ID = @JOBID')
    ParamData = <
      item
        Name = 'JOBID'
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
    Left = 400
    Top = 217
  end
  object qryReFinalizedFound: TFDQuery
    Connection = dmUnFinalizeReFinalize.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT COUNT(*)'
      'FROM UnFinalizedJobs'
      'WHERE JobID = :JobID'
      '')
    Left = 464
    Top = 177
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object cmdReFinalized: TFDCommand
    Connection = dmUnFinalizeReFinalize.conMPCS
    CommandText.Strings = (
      'DECLARE @JOBID INT = :JobID'
      'DECLARE @USERID VARCHAR(50) = :UserID'
      ''
      'DECLARE @DATE DATETIME'
      'DECLARE @AMOUNT MONEY '
      ''
      'SELECT TOP 1 '
      #9'@DATE = FinalizedSales'
      #9',@AMOUNT = FinalizedSalesAmount'
      'FROM UnFinalizedJobs '
      'WHERE JobID = @JOBID'
      ''
      'UPDATE PCJobData '
      #9'SET Finalized_Sales_Amount = @AMOUNT, Finalized_Sales = @DATE '
      'WHERE ID = @JOBID'
      ''
      'INSERT INTO UnFinalizedJobs'
      'SELECT @JOBID'
      #9',NULL'
      #9',NULL'
      #9',@USERID'
      #9',GETDATE()')
    ParamData = <
      item
        Name = 'JOBID'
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
    Left = 400
    Top = 257
  end
  object qryHistory: TFDQuery
    Connection = dmUnFinalizeReFinalize.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT UF.*'
      #9',JD.JobNum'
      #9',JD.Part'
      #9',JD.Job_Name'
      #9',JD.Finalized_Sales'
      #9',JD.Finalized_Sales_Amount'
      'FROM UnFinalizedJobs UF'
      #9'INNER JOIN PCJoBData JD ON JD.ID = UF.JobID')
    Left = 368
    Top = 401
  end
  object dsHistory: TDataSource
    DataSet = qryHistory
    Left = 416
    Top = 401
  end
  object SaveDialog1: TSaveDialog
    Filter = 'Excel File|*.xls|All Files|*.*'
    Left = 560
    Top = 8
  end
end

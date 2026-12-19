object frmEmployeeCallIns: TfrmEmployeeCallIns
  Left = 0
  Top = 0
  Caption = 'Employee Call-Ins'
  ClientHeight = 658
  ClientWidth = 968
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Menu = MainMenu1
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 15
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 968
    Height = 41
    Align = alTop
    TabOrder = 0
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 496
      Height = 39
      Align = alLeft
      ButtonHeight = 40
      ButtonWidth = 40
      Caption = 'ToolBar1'
      Images = dmEmployees.pctImages
      TabOrder = 0
      object btnRefreshGrid: TPCTRefreshButton
        Left = 0
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refresh Grid'
        ImageIndex = 0
        ParentShowHint = False
        ShowHint = True
        GridLink = grdCallIns
      end
      object PCTResetGrid1: TPCTResetGrid
        Left = 40
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'PCTResetGrid1'
        ImageIndex = 1
        ParentShowHint = False
        ShowHint = True
        GridLink = grdCallIns
      end
      object ToolButton1: TToolButton
        Left = 80
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 2
        Style = tbsSeparator
      end
      object btnCollapseAll: TPCTCollapseAll
        Left = 88
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'Collapse All'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        GridLink = grdCallIns
      end
      object btnExpandAll: TPCTExpandAll
        Left = 128
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'Expand All'
        ImageIndex = 2
        ParentShowHint = False
        ShowHint = True
        GridLink = grdCallIns
      end
      object ToolButton2: TToolButton
        Left = 168
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 5
        Style = tbsSeparator
      end
      object btnNewEmployee: TToolButton
        Left = 176
        Top = 0
        Hint = 'Enter a New Employee'
        Caption = 'New Employee'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
      end
      object ToolButton3: TToolButton
        Left = 216
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 8
        Style = tbsSeparator
      end
      object btnPrint: TPCTPrint
        Left = 224
        Top = 0
        Hint = 'Print'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object btnPrintPreview: TPCTPrintPreview
        Left = 264
        Top = 0
        Hint = 'Print Preview'
        ImageIndex = 9
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object btnPrintPageSetup: TPCTPageSetup
        Left = 304
        Top = 0
        Hint = 'Page Setup'
        ImageIndex = 10
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object ToolButton4: TToolButton
        Left = 344
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
        ImageIndex = 8
        Style = tbsSeparator
      end
      object btnExportToExcel: TToolButton
        Left = 352
        Top = 0
        Caption = 'btnExportToExcel'
        ImageIndex = 7
        OnClick = btnExportToExcelClick
      end
    end
  end
  object grdCallIns: TcxGrid
    Left = 0
    Top = 41
    Width = 968
    Height = 617
    Align = alClient
    TabOrder = 1
    object tvCallIns: TcxGridDBTableView
      OnEditing = tvCallInsEditing
      DataController.DataSource = dsCallins
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'EmployeeID;PTOID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.ShowEditButtons = gsebAlways
      OptionsView.CellAutoHeight = True
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmEmployees.styOdd
      OnCustomDrawColumnHeader = tvCallInsCustomDrawColumnHeader
      object tvCallInsEmployeeID: TcxGridDBColumn
        Caption = 'Employee ID'
        DataBinding.FieldName = 'EmployeeID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvCallInsID: TcxGridDBColumn
        DataBinding.FieldName = 'CallInID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvCallInsFullName: TcxGridDBColumn
        Caption = 'Employee Name'
        DataBinding.FieldName = 'FullName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvCallInsDepartment: TcxGridDBColumn
        Caption = 'Sub Department'
        DataBinding.FieldName = 'Department'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvCallInsManager: TcxGridDBColumn
        DataBinding.FieldName = 'Manager'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvCallInsPTODate: TcxGridDBColumn
        Caption = 'Date'
        DataBinding.FieldName = 'PTODate'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvCallInsSubmittedOn: TcxGridDBColumn
        Caption = 'Call-In Time'
        DataBinding.FieldName = 'SubmittedOn'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvCallInsPartial: TcxGridDBColumn
        DataBinding.FieldName = 'Partial'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvCallInsNotes: TcxGridDBColumn
        DataBinding.FieldName = 'Notes'
        PropertiesClassName = 'TcxMemoProperties'
        HeaderAlignmentHorz = taCenter
        Width = 243
      end
      object tvCallInsAssignPoint: TcxGridDBColumn
        PropertiesClassName = 'TcxButtonEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.Buttons = <
          item
            Caption = 'Assign Point'
            Default = True
            Kind = bkText
          end>
        Properties.ViewStyle = vsButtonsAutoWidth
        Properties.OnButtonClick = tvCallInsAssignPointPropertiesButtonClick
        Width = 91
      end
    end
    object lvCallIns: TcxGridLevel
      GridView = tvCallIns
    end
  end
  object MainMenu1: TMainMenu
    Left = 192
    Top = 104
    object Modules1: TMenuItem
      Caption = 'Modules'
    end
  end
  object datCallins: TFDQuery
    Connection = dmEmployees.conHR
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.UpdateTableName = 'HR.dbo.EmployeeCallIns'
    SQL.Strings = (
      'SELECT EC.EmployeeID'
      #9',EC.PTOID'
      #9',EC.Notes'
      
        #9',CASE WHEN DATEPART(HOUR, PTO.PTODate) = 0 AND DATEPART(MINUTE,' +
        ' PTO.PTODate) = 0 THEN NULL ELSE FORMAT(PTO.PTODate, '#39'hh:mm tt'#39')' +
        ' END AS SubmittedOn'
      #9',E.Manager'
      #9',E.FullName'
      #9',E.Department'
      #9',E.TrainingEmployeeID'
      
        #9',CASE WHEN ISNULL(PTO.Partial,0) = 0 THEN '#39'No'#39' ELSE '#39'Yes'#39' END A' +
        'S [Partial]'
      #9',CAST(PTO.PTODate AS DATE) AS PTODate'
      'FROM HR.dbo.EmployeeCallIns EC'
      #9'INNER JOIN HR.dbo.vEmployeeList E ON E.ID = EC.EmployeeID'
      #9'INNER JOIN mpcs.dbo.Employee_PTO PTO ON PTO.ID = EC.PTOID'
      'ORDER BY EC.EmployeeID')
    Left = 248
    Top = 176
  end
  object dsCallins: TDataSource
    DataSet = datCallins
    Left = 248
    Top = 232
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 456
    Top = 17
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
        'Employees')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 45765.338971446760000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object SaveDialog1: TSaveDialog
    Left = 488
    Top = 17
  end
  object cmdGetCallIns: TFDCommand
    Connection = dmEmployees.conHR
    CommandText.Strings = (
      'MERGE INTO HR.dbo.EmployeeCallIns AS target'
      'USING '
      #9'('
      #9'SELECT EL.ID AS EmployeeID, PTO.ID AS PTOID'
      #9' FROM mpcs.dbo.Employee_PTO PTO'
      
        #9#9'INNER JOIN mpcs.dbo.Training_Employees TE ON TE.ID = PTO.Emplo' +
        'yeeID'
      
        #9#9'INNER JOIN HR.dbo.vEmployeeList EL ON EL.BadgeNumber = TE.Badg' +
        'eNumber'
      
        #9'WHERE ISNULL(PTO.CallIn,0) = 1 AND PTO.PTODate >= (SELECT CAST(' +
        'MIN(SubmittedOn) AS DATE) FROM mpcs.dbo.ShopCallIns) '
      #9#9') AS source'
      
        'ON target.EmployeeID = source.EmployeeID AND target.PTOID = sour' +
        'ce.PTOID'
      'WHEN NOT MATCHED THEN'
      '    INSERT (EmployeeID, PTOID)'
      '    VALUES (source.EmployeeID, source.PTOID);'
      '    '
      '-- Cancelled Call-in'
      'DELETE C '
      'FROM HR.dbo.EmployeeCallIns C'
      #9'INNER JOIN '
      #9#9'(SELECT ID AS PTOID ,EmployeeID'
      #9#9' FROM mpcs.dbo.Employee_PTO'
      
        #9#9' WHERE ISNULL(Cancelled,0) = 1) P ON P.PTOID = C.PTOID AND P.E' +
        'mployeeID = C.EmployeeID'
      '    ')
    Left = 104
    Top = 264
  end
end

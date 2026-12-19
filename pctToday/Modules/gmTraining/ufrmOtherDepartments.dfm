object frmOtherDeparmentsForm: TfrmOtherDeparmentsForm
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  BorderStyle = bsDialog
  Caption = 'Employee'#39's Other Department'
  ClientHeight = 229
  ClientWidth = 335
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object panel1: TPanel
    Left = 0
    Top = 0
    Width = 335
    Height = 194
    Align = alClient
    TabOrder = 0
    object grd: TcxGrid
      Left = 1
      Top = 1
      Width = 333
      Height = 192
      Align = alClient
      TabOrder = 0
      LookAndFeel.ScrollbarMode = sbmClassic
      object tv: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = dsOtherDepts
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0.00 Hrs'
            Kind = skSum
            Column = tvTotalHours
          end>
        DataController.Summary.SummaryGroups = <>
        OptionsCustomize.ColumnFiltering = False
        OptionsCustomize.ColumnGrouping = False
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnMoving = False
        OptionsCustomize.ColumnSorting = False
        OptionsData.Deleting = False
        OptionsData.DeletingConfirmation = False
        OptionsData.Editing = False
        OptionsData.Inserting = False
        OptionsSelection.InvertSelect = False
        OptionsView.ColumnAutoWidth = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmTrainingMain.styOddRow
        Styles.Header = dmTrainingMain.cxBold
        object tvEmployee: TcxGridDBColumn
          DataBinding.FieldName = 'Employee'
          DataBinding.IsNullValueType = True
          Visible = False
        end
        object tvDepartment: TcxGridDBColumn
          DataBinding.FieldName = 'Department'
          DataBinding.IsNullValueType = True
          Width = 122
        end
        object tvTotalHours: TcxGridDBColumn
          Caption = 'Total Hours'
          DataBinding.FieldName = 'TotalHours'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.DisplayFormat = ',0.00;(,0.00)'
          OnGetDisplayText = tvTotalHoursGetDisplayText
          HeaderAlignmentHorz = taRightJustify
          Width = 63
        end
      end
      object lv: TcxGridLevel
        GridView = tv
      end
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 194
    Width = 335
    Height = 35
    Align = alBottom
    TabOrder = 1
    DesignSize = (
      335
      35)
    object btnClose: TButton
      Left = 249
      Top = 4
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = 'Close'
      TabOrder = 0
      OnClick = btnCloseClick
    end
  end
  object dsOtherDepts: TDataSource
    DataSet = qryOtherDepts
    Left = 64
    Top = 32
  end
  object qryOtherDepts: TADODataSet
    Connection = dmTrainingMain.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE'#9'@EMPLOYEEID'#9'INT = :EmployeeID'#13#10'DECLARE @DATE'#9#9'DATETIME =' +
      ' :Date'#13#10'DECLARE @TABLE'#9#9'TABLE'#9#9'(Employee VARCHAR(150), TotalHour' +
      's FLOAT, HoursDate DATETIME, Department VARCHAR(50))'#13#10#13#10'INSERT I' +
      'NTO @TABLE'#13#10'SELECT Trainee, TotalHours, CONVERT(VARCHAR(10),Trai' +
      'ningDate,101),'#39'Engineering'#39' AS Dept FROM [dbo].[Training_Eng] WH' +
      'ERE EmployeeID = @EMPLOYEEID AND CONVERT(VARCHAR(10),TrainingDat' +
      'e,101) = @DATE'#13#10'UNION ALL'#13#10'SELECT Trainee, TotalHours, CONVERT(V' +
      'ARCHAR(10),TrainingDate,101),'#39'Milling'#39' AS Dept FROM [dbo].[Train' +
      'ing_Milling] WHERE EmployeeID = @EMPLOYEEID AND CONVERT(VARCHAR(' +
      '10),TrainingDate,101) = @DATE'#13#10'UNION ALL'#13#10'SELECT Trainee, TotalH' +
      'ours, CONVERT(VARCHAR(10),TrainingDate,101),'#39'Face Frame'#39' AS Dept' +
      ' FROM [dbo].[Training_FaceFrame] WHERE EmployeeID = @EMPLOYEEID ' +
      'AND CONVERT(VARCHAR(10),TrainingDate,101) = @DATE'#13#10'UNION ALL'#13#10'SE' +
      'LECT Trainee, TotalHours, CONVERT(VARCHAR(10),TrainingDate,101),' +
      #39'Nailing'#39' AS Dept FROM [dbo].[Training_Nailing] WHERE EmployeeID' +
      ' = @EMPLOYEEID AND CONVERT(VARCHAR(10),TrainingDate,101) = @DATE' +
      #13#10'UNION ALL'#13#10'SELECT Trainee, TotalHours, CONVERT(VARCHAR(10),Tra' +
      'iningDate,101),'#39'Line Sanding'#39' AS Dept FROM [dbo].[Training_LineS' +
      'anding] WHERE EmployeeID = @EMPLOYEEID AND CONVERT(VARCHAR(10),T' +
      'rainingDate,101) = @DATE'#13#10'UNION ALL'#13#10'SELECT Trainee, TotalHours,' +
      ' CONVERT(VARCHAR(10),TrainingDate,101),'#39'Door'#39' AS Dept FROM [dbo]' +
      '.[Training_Door] WHERE EmployeeID = @EMPLOYEEID AND CONVERT(VARC' +
      'HAR(10),TrainingDate,101) = @DATE'#13#10'UNION ALL'#13#10'SELECT Trainee, To' +
      'talHours, CONVERT(VARCHAR(10),TrainingDate,101),'#39'Custom'#39' AS Dept' +
      ' FROM [dbo].[Training_CDR] WHERE EmployeeID = @EMPLOYEEID AND CO' +
      'NVERT(VARCHAR(10),TrainingDate,101) = @DATE'#13#10'UNION ALL'#13#10'SELECT T' +
      'rainee, TotalHours, CONVERT(VARCHAR(10),TrainingDate,101),'#39'Finis' +
      'hing'#39' AS Dept FROM [dbo].[Training_Finishing] WHERE EmployeeID =' +
      ' @EMPLOYEEID AND CONVERT(VARCHAR(10),TrainingDate,101) = @DATE'#13#10 +
      'UNION ALL'#13#10'SELECT Trainee, TotalHours, CONVERT(VARCHAR(10),Train' +
      'ingDate,101),'#39'FinalAssembly'#39' AS Dept FROM [dbo].[Training_FinalA' +
      'ssembly] WHERE EmployeeID = @EMPLOYEEID AND CONVERT(VARCHAR(10),' +
      'TrainingDate,101) = @DATE'#13#10'UNION ALL'#13#10'SELECT Trainee, TotalHours' +
      ', CONVERT(VARCHAR(10),TrainingDate,101),'#39'Molding'#39' AS Dept FROM [' +
      'dbo].[Training_Molding] WHERE EmployeeID = @EMPLOYEEID AND CONVE' +
      'RT(VARCHAR(10),TrainingDate,101) = @DATE'#13#10'UNION ALL'#13#10'SELECT Trai' +
      'nee, TotalHours, CONVERT(VARCHAR(10),TrainingDate,101),'#39'Storage'#39 +
      ' AS Dept FROM [dbo].[Training_Storage] WHERE EmployeeID = @EMPLO' +
      'YEEID AND CONVERT(VARCHAR(10),TrainingDate,101) = @DATE'#13#10'UNION A' +
      'LL'#13#10'SELECT Trainee, TotalHours, CONVERT(VARCHAR(10),TrainingDate' +
      ',101),'#39'WorkOrder'#39' AS Dept FROM [dbo].[Training_WorkOrder] WHERE ' +
      'EmployeeID = @EMPLOYEEID AND CONVERT(VARCHAR(10),TrainingDate,10' +
      '1) = @DATE'#13#10'UNION ALL'#13#10'SELECT Trainee, TotalHours, CONVERT(VARCH' +
      'AR(10),TrainingDate,101),'#39'Admin'#39' AS Dept FROM [dbo].[Training_Ad' +
      'min] WHERE EmployeeID = @EMPLOYEEID AND CONVERT(VARCHAR(10),Trai' +
      'ningDate,101) = @DATE'#13#10'UNION ALL'#13#10'SELECT E.FullName AS Trainee, ' +
      'TT.TotalHours, CONVERT(VARCHAR(10),TT.TrainingDate,101),'#39'Trainin' +
      'g'#39' AS Dept '#13#10'FROM [dbo].[Training_Time] TT'#13#10#9'LEFT OUTER JOIN Tra' +
      'ining_Employees E ON E.ID = TT.EmployeeID'#13#10'WHERE TT.EmployeeID =' +
      ' @EMPLOYEEID AND CONVERT(VARCHAR(10),TT.TrainingDate,101) = @DAT' +
      'E'#13#10#13#10#13#10'SELECT Employee, Department, SUM(TotalHours) AS TotalHour' +
      's '#13#10'FROM @TABLE '#13#10'GROUP BY Employee, Department'#13#10
    Parameters = <
      item
        Name = 'EmployeeID'
        Size = -1
        Value = Null
      end
      item
        Name = 'Date'
        DataType = ftString
        Size = 10
        Value = '01/10/2018'
      end>
    Left = 32
    Top = 32
  end
end

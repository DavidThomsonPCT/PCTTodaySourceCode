object frmInstallEmployeesDEF: TfrmInstallEmployeesDEF
  Left = 0
  Top = 0
  Caption = 'Installer'
  ClientHeight = 137
  ClientWidth = 478
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poOwnerFormCenter
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 478
    Height = 41
    Align = alTop
    TabOrder = 0
    ExplicitLeft = -8
    ExplicitWidth = 635
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 633
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmInstallEmployees.ButtonImageList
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
      object btnNew: TToolButton
        Left = 86
        Top = 0
        Action = acNew
      end
      object ToolButton1: TToolButton
        Left = 125
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 2
        Style = tbsSeparator
      end
      object ToolButton2: TToolButton
        Left = 133
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 3
        Style = tbsSeparator
      end
    end
  end
  object pnlInstaller: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 478
    Height = 96
    Align = alClient
    Buttons = []
    Caption = 'Installer'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    ExplicitLeft = 8
    ExplicitTop = 46
    ExplicitWidth = 619
    ExplicitHeight = 225
    object Label1: TLabel
      Left = 24
      Top = 43
      Width = 27
      Height = 13
      Caption = 'Name'
    end
    object Label2: TLabel
      Left = 370
      Top = 21
      Width = 31
      Height = 13
      Alignment = taCenter
      Caption = 'Helper'
    end
    object Label3: TLabel
      Left = 288
      Top = 21
      Width = 29
      Height = 13
      Alignment = taCenter
      Caption = 'Driver'
    end
    object cxDBTextEdit1: TcxDBTextEdit
      Left = 57
      Top = 40
      DataBinding.DataField = 'EmployeeName'
      DataBinding.DataSource = dsInstaller
      TabOrder = 0
      Width = 201
    end
    object edtDriver: TcxDBCheckBox
      Left = 296
      Top = 43
      DataBinding.DataField = 'Driver'
      DataBinding.DataSource = dsInstaller
      Properties.Alignment = taCenter
      Properties.ValueChecked = '1'
      Properties.ValueUnchecked = '0'
      Style.TransparentBorder = False
      TabOrder = 1
      Width = 13
    end
    object edtHelper: TcxDBCheckBox
      Left = 379
      Top = 43
      DataBinding.DataField = 'Helper'
      DataBinding.DataSource = dsInstaller
      Properties.Alignment = taCenter
      Properties.ValueChecked = '1'
      Properties.ValueUnchecked = '0'
      Style.TransparentBorder = False
      TabOrder = 2
      Width = 13
    end
  end
  object datInstaller: TADODataSet
    Connection = dmInstallEmployees.conMPCS
    CursorType = ctStatic
    CommandText = 
      'SELECT '#13#10#9' EmployeeName'#13#10#9',SubDept'#13#10#9',SUM(CASE WHEN Title  = '#39'He' +
      'lper'#39' THEN 1 ELSE 0 END) AS Helper'#13#10#9',SUM(CASE WHEN Title  = '#39'Dr' +
      'iver'#39' THEN 1 ELSE 0 END) AS Driver'#13#10'FROM Install_Employees'#13#10'WHER' +
      'E Title IS NOT NULL AND EmployeeName = :EmployeeName'#13#10'GROUP BY '#13 +
      #10#9' EmployeeName'#13#10#9',SubDept'
    Parameters = <
      item
        Name = 'EmployeeName'
        Attributes = [paNullable]
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 150
        Value = Null
      end>
    Left = 160
    Top = 63
    object datInstallerEmployeeName: TWideStringField
      FieldName = 'EmployeeName'
      Size = 150
    end
    object datInstallerSubDept: TWideStringField
      FieldName = 'SubDept'
      Size = 150
    end
    object datInstallerHelper: TIntegerField
      FieldName = 'Helper'
    end
    object datInstallerDriver: TIntegerField
      FieldName = 'Driver'
    end
  end
  object cdsInstaller: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspInstaller'
    OnNewRecord = cdsInstallerNewRecord
    Left = 192
    Top = 63
  end
  object dspInstaller: TDataSetProvider
    DataSet = datInstaller
    Left = 224
    Top = 63
  end
  object dsInstaller: TDataSource
    DataSet = cdsInstaller
    Left = 256
    Top = 63
  end
  object updInstallEmployees: TADOCommand
    CommandText = 
      'DECLARE @EMPLOYEENAME VARCHAR(100) = :EmployeeName'#13#10'DECLARE @DRI' +
      'VER BIT = :Driver'#13#10'DECLARE @HELPER BIT = :Helper'#13#10#13#10'DECLARE @DRI' +
      'VERFOUND BIT = 0'#13#10'DECLARE @HELPERFOUND BIT = 0'#13#10#13#10'SET @DRIVERFOU' +
      'ND = (SELECT COUNT(*) FROM Install_Employees WHERE EmployeeName ' +
      '= @EMPLOYEENAME AND Title LIKE '#39'Driver%'#39')'#13#10'SET @HELPERFOUND = (S' +
      'ELECT COUNT(*) FROM Install_Employees WHERE EmployeeName = @EMPL' +
      'OYEENAME AND Title LIKE '#39'Helper%'#39')'#13#10#13#10'SELECT @DRIVER AS Driver, ' +
      '@HELPER AS Helper, @DRIVERFOUND AS DriverFound, @HELPERFOUND AS ' +
      'HelperFound'#13#10#13#10#13#10'IF @DRIVERFOUND = 0'#13#10'BEGIN'#13#10#9'IF @DRIVER = 1'#13#10#9'B' +
      'EGIN'#13#10#9#9'INSERT INTO Install_Employees VALUES '#13#10#9#9#9'(@EMPLOYEENAME' +
      ', NULL, '#39'Delivery'#39', NULL, NULL, '#39'Driver'#39',NULL, NULL)'#13#10#9'END'#13#10'END'#13 +
      #10#13#10'IF @HELPERFOUND = 0'#13#10'BEGIN'#13#10#9'IF @HELPER = 1'#13#10#9'BEGIN'#13#10#9#9'INSERT' +
      ' INTO Install_Employees VALUES '#13#10#9#9#9'(@EMPLOYEENAME, NULL, '#39'Deliv' +
      'ery'#39', NULL, NULL, '#39'Helper'#39',NULL, NULL)'#13#10#9'END'#13#10'END'#13#10#13#10'IF @DRIVERF' +
      'OUND = 1'#13#10'BEGIN'#13#10#9'IF @DRIVER = 1'#13#10#9'BEGIN'#13#10#9#9'UPDATE Install_Emplo' +
      'yees '#13#10#9#9#9'SET EmployeeName = @EMPLOYEENAME,'#13#10#9#9#9#9'Title = '#39'Driver' +
      #39#13#10#9#9'WHERE EmployeeName = @EMPLOYEENAME AND Title LIKE '#39'Driver%'#39 +
      #13#10#9'END'#13#10#9'IF @DRIVER = 0'#13#10#9'BEGIN'#13#10#9#9'UPDATE Install_Employees '#13#10#9#9 +
      #9'SET EmployeeName = @EMPLOYEENAME,'#13#10#9#9#9#9'Title = '#39'Driver - Del'#39#13#10 +
      #9#9'WHERE EmployeeName = @EMPLOYEENAME AND Title LIKE '#39'Driver%'#39#13#10#9 +
      'END'#13#10'END'#13#10#13#10'IF @HELPERFOUND = 1'#13#10'BEGIN'#13#10#9'IF @HELPER = 1'#13#10#9'BEGIN'#13 +
      #10#9#9'UPDATE Install_Employees '#13#10#9#9#9'SET EmployeeName = @EMPLOYEENAM' +
      'E,'#13#10#9#9#9#9'Title = '#39'Helper'#39#13#10#9#9'WHERE EmployeeName = @EMPLOYEENAME A' +
      'ND Title LIKE '#39'Helper%'#39#13#10#9'END'#13#10#9'IF @HELPER = 0'#13#10#9'BEGIN'#13#10#9#9'UPDATE' +
      ' Install_Employees '#13#10#9#9#9'SET EmployeeName = @EMPLOYEENAME,'#13#10#9#9#9#9'T' +
      'itle = '#39'Helper - Del'#39#13#10#9#9'WHERE EmployeeName = @EMPLOYEENAME AND ' +
      'Title LIKE '#39'Helper%'#39#13#10#9'END'#13#10'END'#13#10
    Connection = dmInstallEmployees.conMPCS
    Parameters = <
      item
        Name = 'EmployeeName'
        DataType = ftString
        Size = -1
        Value = Null
      end
      item
        Name = 'Driver'
        DataType = ftBoolean
        Size = -1
        Value = Null
      end
      item
        Name = 'Helper'
        DataType = ftBoolean
        Size = -1
        Value = Null
      end>
    Left = 232
    Top = 7
  end
  object ActionList1: TActionList
    Images = dmInstallEmployees.ButtonImageList
    OnUpdate = ActionList1Update
    Left = 168
    Top = 7
    object acSave: TAction
      Caption = 'Save'
      ImageIndex = 0
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Caption = 'Cancel'
      ImageIndex = 1
      OnExecute = acCancelExecute
    end
    object acNew: TAction
      Caption = 'New'
      ImageIndex = 2
      OnExecute = acNewExecute
    end
  end
end

inherited frmTrainingAddEmployee: TfrmTrainingAddEmployee
  Left = 2229
  Top = 253
  Caption = 'Add Employee'
  ClientHeight = 138
  ClientWidth = 413
  ExplicitWidth = 431
  ExplicitHeight = 179
  PixelsPerInch = 96
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 119
    Width = 413
    ExplicitTop = 119
    ExplicitWidth = 413
  end
  object JvCaptionPanel1: TJvCaptionPanel [1]
    Left = 0
    Top = 39
    Width = 413
    Height = 80
    Align = alClient
    Buttons = []
    Caption = ''
    CaptionColor = clBtnFace
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object Label1: TLabel
      Left = 22
      Top = 24
      Width = 76
      Height = 13
      Caption = 'Employee Name'
    end
    object cbAddEmployee: TcxLookupComboBox
      Left = 104
      Top = 21
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'FullName'
        end>
      Properties.ListSource = dsEmployees
      Properties.OnEditValueChanged = cbAddEmployeePropertiesEditValueChanged
      TabOrder = 0
      Width = 225
    end
  end
  object ToolBar1: TToolBar [2]
    Left = 0
    Top = 0
    Width = 413
    Height = 39
    ButtonHeight = 38
    ButtonWidth = 41
    Caption = 'ToolBar1'
    Images = dmTrainingMain.imgList
    TabOrder = 2
    object ToolButton1: TToolButton
      Left = 0
      Top = 0
      Width = 8
      Caption = 'ToolButton1'
      Style = tbsSeparator
    end
    object btnPost: TToolButton
      Left = 8
      Top = 0
      Caption = 'btnPost'
      Enabled = False
      ImageIndex = 11
      OnClick = btnPostClick
    end
    object ToolButton4: TToolButton
      Left = 49
      Top = 0
      Width = 8
      Caption = 'ToolButton4'
      ImageIndex = 1
      Style = tbsSeparator
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 260
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 292
  end
  inherited tmrCheckUpdate: TTimer
    Left = 228
  end
  object qryExists: TADODataSet
    Connection = dmTrainingMain.dbMPCS
    LockType = ltReadOnly
    CommandText = 'SELECT * FROM Training_WorkOrder WHERE EmployeeID = :ID'
    Parameters = <
      item
        Name = 'ID'
        Attributes = [paSigned, paNullable]
        DataType = ftBCD
        Precision = 18
        Size = 19
        Value = Null
      end>
    Left = 88
    Top = 3
  end
  object dsEmployees: TDataSource
    DataSet = qryEmployees
    Left = 140
    Top = 3
  end
  object qryEmployees: TADOQuery
    Connection = dmTrainingMain.dbMPCS
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT * '
      'FROM Training_Employees '
      'WHERE LEN(FullName) > 0 AND '
      
        '(TermDate IS NULL OR CONVERT(VARCHAR(10),TermDate,120) = CONVERT' +
        '(VARCHAR(10),GETDATE(),120))'
      'ORDER BY FullName')
    Left = 170
    Top = 3
  end
end

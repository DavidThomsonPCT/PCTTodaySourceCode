object frmMaintAddItem: TfrmMaintAddItem
  Left = 2426
  Top = 203
  Caption = 'Add New Item'
  ClientHeight = 134
  ClientWidth = 483
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 15
  object ToolBar1: TToolBar
    Left = 0
    Top = 0
    Width = 483
    Height = 39
    ButtonHeight = 38
    ButtonWidth = 41
    Caption = 'ToolBar1'
    Color = clGradientInactiveCaption
    Images = dmMaintenance.imgList
    ParentColor = False
    TabOrder = 1
    ExplicitWidth = 479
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
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 39
    Width = 483
    Height = 95
    Align = alClient
    Buttons = []
    Caption = ''
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    TabOrder = 0
    ExplicitWidth = 479
    ExplicitHeight = 94
    object Label1: TLabel
      Left = 58
      Top = 28
      Width = 63
      Height = 15
      Caption = 'Department'
    end
    object Label4: TLabel
      Left = 28
      Top = 57
      Width = 93
      Height = 15
      Caption = 'Equipment Name'
    end
    object edName: TcxTextEdit
      Left = 127
      Top = 54
      Properties.OnEditValueChanged = cbDeptPropertiesEditValueChanged
      TabOrder = 1
      Width = 300
    end
    object cbDept: TcxLookupComboBox
      Left = 127
      Top = 25
      Properties.Alignment.Horz = taCenter
      Properties.KeyFieldNames = 'Dept'
      Properties.ListColumns = <
        item
          FieldName = 'Dept'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsDept
      TabOrder = 0
      Width = 177
    end
  end
  object datMaintenance: TADODataSet
    Connection = dmMaintenance.conMPCS
    CommandText = 
      'DECLARE @DEPT VARCHAR(50) = :Dept'#13#10'DECLARE @NAME VARCHAR(300) = ' +
      ':Name'#13#10'DECLARE @ID INT'#13#10#13#10'INSERT into Maintenance (Dept, Name) V' +
      'ALUES (@DEPT, @NAME)'#13#10#13#10'SET @ID = @@IDENTITY'#13#10#13#10'SELECT @ID AS [N' +
      'ewID]'
    Parameters = <
      item
        Name = 'Dept'
        DataType = ftString
        Size = -1
        Value = Null
      end
      item
        Name = 'Name'
        DataType = ftString
        Size = -1
        Value = Null
      end>
    Left = 120
    Top = 8
  end
  object qryDept: TADODataSet
    Connection = dmMaintenance.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT Dept '#13#10'FROM Maintenance_Dept '#13#10'ORDER BY Dept'
    Parameters = <>
    Left = 304
    Top = 16
  end
  object dsDept: TDataSource
    DataSet = qryDept
    Left = 304
    Top = 48
  end
end

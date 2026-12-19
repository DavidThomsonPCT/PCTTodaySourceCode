object frmTrainingTasks: TfrmTrainingTasks
  Left = 2104
  Top = 53
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'Training Tasks'
  ClientHeight = 157
  ClientWidth = 341
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = True
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 341
    Height = 41
    Align = alTop
    TabOrder = 1
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 180
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmTrainingDepstTasks.imgList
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
        ImageIndex = 12
      end
      object btnCancel: TToolButton
        Left = 47
        Top = 0
        Action = acCancel
        ImageIndex = 13
      end
      object ToolButton1: TToolButton
        Left = 86
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 2
        Style = tbsSeparator
      end
      object btnNew: TToolButton
        Left = 94
        Top = 0
        Action = acNew
        ImageIndex = 1
      end
      object ToolButton2: TToolButton
        Left = 133
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 3
        Style = tbsSeparator
      end
      object btnDepartments: TToolButton
        Left = 141
        Top = 0
        Hint = 'Edit Department'
        Caption = 'btnDepartments'
        ImageIndex = 21
        OnClick = btnDepartmentsClick
      end
    end
  end
  object pnlTasks: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 341
    Height = 116
    Align = alClient
    Buttons = []
    Caption = 'Training Tasks'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    object Label1: TLabel
      Left = 19
      Top = 32
      Width = 51
      Height = 13
      Alignment = taRightJustify
      Caption = 'Deprtment'
    end
    object Label2: TLabel
      Left = 48
      Top = 59
      Width = 22
      Height = 13
      Alignment = taRightJustify
      Caption = 'Task'
    end
    object edtDepartment: TcxDBLookupComboBox
      Left = 76
      Top = 29
      DataBinding.DataField = 'DepartmentID'
      DataBinding.DataSource = dsTasks
      Properties.Alignment.Horz = taCenter
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'Department'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsDepartments
      TabOrder = 0
      Width = 200
    end
    object edtTask: TcxDBTextEdit
      Left = 76
      Top = 56
      DataBinding.DataField = 'Task'
      DataBinding.DataSource = dsTasks
      Properties.Alignment.Horz = taCenter
      TabOrder = 1
      Width = 200
    end
  end
  object alDB: TActionList
    OnUpdate = alDBUpdate
    Left = 96
    Top = 56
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
    object acNew: TAction
      Category = 'DBAction'
      Caption = 'New'
      ImageIndex = 2
      OnExecute = acNewExecute
    end
  end
  object datTasks: TADODataSet
    Connection = dmTrainingDepstTasks.conMPCS
    CursorType = ctStatic
    CommandText = 'SELECT * '#13#10'FROM Training_Time_Tasks'#13#10'WHERE ID = :TaskID'
    Parameters = <
      item
        Name = 'TaskID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 88
    Top = 112
  end
  object dsTasks: TDataSource
    DataSet = datTasks
    Left = 120
    Top = 112
  end
  object qryDepartments: TADODataSet
    Connection = dmTrainingDepstTasks.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT * '#13#10'FROM Training_Time_Departments'#13#10'ORDER BY Department'
    Parameters = <>
    Left = 152
    Top = 112
  end
  object dsDepartments: TDataSource
    DataSet = qryDepartments
    Left = 184
    Top = 112
  end
end

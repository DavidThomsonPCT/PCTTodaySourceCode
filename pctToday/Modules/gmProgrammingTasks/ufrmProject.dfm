object frmProject: TfrmProject
  Left = 0
  Top = 0
  Caption = 'Project'
  ClientHeight = 447
  ClientWidth = 581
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
  object pnlMain: TPanel
    Left = 0
    Top = 25
    Width = 581
    Height = 422
    Align = alClient
    TabOrder = 0
    ExplicitWidth = 577
    ExplicitHeight = 421
    object Label2: TLabel
      Left = 37
      Top = 42
      Width = 57
      Height = 13
      Alignment = taRightJustify
      Caption = 'Description:'
      FocusControl = edtDescription
    end
    object Label3: TLabel
      Left = 24
      Top = 69
      Width = 70
      Height = 13
      Alignment = taRightJustify
      Caption = 'Request Date:'
      FocusControl = edtRequestDate
    end
    object Label4: TLabel
      Left = 35
      Top = 96
      Width = 59
      Height = 13
      Alignment = taRightJustify
      Caption = 'Request By:'
    end
    object Label1: TLabel
      Left = 40
      Top = 123
      Width = 54
      Height = 13
      Alignment = taRightJustify
      Caption = 'Comments:'
    end
    object Label12: TLabel
      Left = 23
      Top = 15
      Width = 71
      Height = 13
      Alignment = taRightJustify
      Caption = 'Business Area:'
    end
    object edtDescription: TcxDBTextEdit
      Left = 100
      Top = 39
      DataBinding.DataField = 'Description'
      DataBinding.DataSource = dsProject
      TabOrder = 1
      Width = 450
    end
    object edtRequestDate: TcxDBDateEdit
      Left = 100
      Top = 66
      DataBinding.DataField = 'RequestDate'
      DataBinding.DataSource = dsProject
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      TabOrder = 2
      Width = 157
    end
    object cbRequestBy: TcxDBLookupComboBox
      Left = 100
      Top = 93
      DataBinding.DataField = 'RequestBy'
      DataBinding.DataSource = dsProject
      Properties.Alignment.Horz = taCenter
      Properties.KeyFieldNames = 'UserID'
      Properties.ListColumns = <
        item
          FieldName = 'FullName'
        end>
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsUser
      TabOrder = 3
      Width = 157
    end
    object mComments: TcxDBMemo
      Left = 100
      Top = 120
      DataBinding.DataField = 'Comments'
      DataBinding.DataSource = dsProject
      TabOrder = 4
      Height = 281
      Width = 450
    end
    object cbBusinessAreaID: TcxDBLookupComboBox
      Left = 100
      Top = 12
      DataBinding.DataField = 'BusinessAreaID'
      DataBinding.DataSource = dsProject
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsEditList
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'BusinessArea'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsBusinessArea
      Properties.OnNewLookupDisplayText = cbBusinessAreaIDPropertiesNewLookupDisplayText
      TabOrder = 0
      Width = 145
    end
  end
  object ActionToolBar1: TActionToolBar
    Left = 0
    Top = 0
    Width = 581
    Height = 25
    ActionManager = ActionManager1
    Caption = 'ActionToolBar1'
    Color = clMenuBar
    ColorMap.DisabledFontColor = 7171437
    ColorMap.HighlightColor = clWhite
    ColorMap.BtnSelectedFont = clBlack
    ColorMap.UnusedColor = clWhite
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clBlack
    Font.Height = -12
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
    Spacing = 0
    ExplicitWidth = 577
  end
  object datProject: TFDQuery
    CachedUpdates = True
    Connection = dmProgrammingTasks.conITAssests
    SQL.Strings = (
      'SELECT * FROM Project WHERE ProjectID = :ProjectID')
    Left = 296
    Top = 56
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end>
  end
  object dsProject: TDataSource
    DataSet = datProject
    Left = 360
    Top = 56
  end
  object qryUser: TFDQuery
    Connection = dmProgrammingTasks.conITAssests
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      
        'SELECT UserID, FullName FROM gasBinder.dbo.Users WHERE Status = ' +
        #39'ENABLED'#39' ORDER BY FullName')
    Left = 296
    Top = 105
  end
  object dsUser: TDataSource
    DataSet = qryUser
    Left = 360
    Top = 105
  end
  object ActionManager1: TActionManager
    ActionBars = <
      item
        Items = <
          item
            Action = acSave
            Caption = '&Save'
            ImageIndex = 1
          end
          item
            Action = acCancel
            Caption = '&Cancel'
            ImageIndex = 2
          end
          item
            Caption = '-'
          end>
      end
      item
        Items = <
          item
            Action = acSave
            Caption = '&Save'
            ImageIndex = 1
          end>
      end
      item
        Items = <
          item
            Action = acSave
            Caption = '&Save'
            ImageIndex = 1
          end
          item
            Caption = '-'
          end
          item
            Action = acCancel
            Caption = '&Cancel'
            ImageIndex = 2
          end>
      end
      item
        Items = <
          item
            Caption = '-'
          end
          item
            Action = acSave
            Caption = '&Save'
            ImageIndex = 1
          end
          item
            Caption = '-'
          end
          item
            Action = acCancel
            Caption = '&Cancel'
            ImageIndex = 2
          end>
        ActionBar = ActionToolBar1
      end>
    OnUpdate = ActionManager1Update
    Left = 376
    Top = 264
    StyleName = 'Platform Default'
    object acSave: TAction
      Caption = 'Save'
      ImageIndex = 1
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Caption = 'Cancel'
      ImageIndex = 2
      OnExecute = acCancelExecute
    end
  end
  object qryBusinessArea: TFDQuery
    Connection = dmProgrammingTasks.conITAssests
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT ID, Description AS BusinessArea FROM BusinessArea')
    Left = 288
    Top = 180
  end
  object dsBusinessArea: TDataSource
    DataSet = qryBusinessArea
    Left = 376
    Top = 180
  end
  object cmdAddBusinessArea: TFDCommand
    Connection = dmProgrammingTasks.conITAssests
    CommandText.Strings = (
      'DECLARE @DESCRIPTION VARCHAR(150) = :Description'
      ''
      
        'IF (SELECT COUNT(*) FROM BusinessArea WHERE Description = @DESCR' +
        'IPTION) = 0 '
      'BEGIN'
      #9'INSERT INTO BusinessArea (Description) VALUES (@DESCRIPTION)'
      'END')
    ParamData = <
      item
        Name = 'DESCRIPTION'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
    Left = 152
    Top = 289
  end
end

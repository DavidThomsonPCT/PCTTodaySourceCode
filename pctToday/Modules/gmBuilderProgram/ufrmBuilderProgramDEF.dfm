object frmBuilderProgramDEF: TfrmBuilderProgramDEF
  Left = 2104
  Top = 53
  Caption = 'Builder Program'
  ClientHeight = 244
  ClientWidth = 507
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
  object pnlBuilderProgram: TJvCaptionPanel
    Left = 0
    Top = 42
    Width = 507
    Height = 202
    Align = alClient
    AutoDrag = False
    Buttons = []
    Caption = 'Builder Program'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    object cxLabel1: TcxLabel
      Left = 50
      Top = 25
      Caption = 'Builder'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 0
      AnchorX = 86
    end
    object cbBuilderID: TcxDBLookupComboBox
      Left = 92
      Top = 24
      DataBinding.DataField = 'BuilderID'
      DataBinding.DataSource = dsProgram
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'Name'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsBuilders
      TabOrder = 1
      Width = 350
    end
    object cxLabel2: TcxLabel
      Left = 12
      Top = 51
      Caption = 'Program Name'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 2
      AnchorX = 86
    end
    object edtDescription: TcxDBTextEdit
      Left = 92
      Top = 51
      DataBinding.DataField = 'Description'
      DataBinding.DataSource = dsProgram
      Properties.Alignment.Horz = taCenter
      TabOrder = 3
      Width = 350
    end
    object btnOptions: TButton
      Left = 92
      Top = 88
      Width = 350
      Height = 25
      Action = acOptions
      TabOrder = 4
    end
    object cxLabel3: TcxLabel
      Left = 17
      Top = 169
      Caption = 'Inactive Date'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 5
      AnchorX = 86
    end
    object cxLabel4: TcxLabel
      Left = 286
      Top = 167
      Caption = 'Inactive By'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 6
      AnchorX = 344
    end
    object edtInActiveDate: TcxDBDateEdit
      Left = 92
      Top = 168
      DataBinding.DataField = 'InActiveDate'
      DataBinding.DataSource = dsProgram
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      Properties.OnCloseUp = edtInActiveDatePropertiesCloseUp
      TabOrder = 7
      OnExit = edtInActiveDatePropertiesCloseUp
      Width = 121
    end
    object edtInActiveBy: TcxDBTextEdit
      Left = 350
      Top = 168
      DataBinding.DataField = 'InActiveBy'
      DataBinding.DataSource = dsProgram
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 8
      Width = 92
    end
  end
  object ActionToolBar1: TActionToolBar
    Left = 0
    Top = 0
    Width = 507
    Height = 42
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
  end
  object btnBuilderSubCategories: TButton
    Left = 360
    Top = 10
    Width = 123
    Height = 25
    Action = acSubCategories
    TabOrder = 2
  end
  object dsProgram: TDataSource
    DataSet = datProgram
    Left = 208
    Top = 72
  end
  object datProgram: TFDQuery
    AfterOpen = datProgramAfterOpen
    BeforePost = datProgramBeforePost
    AfterPost = datProgramAfterOpen
    OnNewRecord = datProgramNewRecord
    Connection = dmBuilderProgram.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM CompanyOptions.dbo.BuilderProgram BP'
      'WHERE BP.ID = :ProgramID'
      '')
    Left = 176
    Top = 73
    ParamData = <
      item
        Name = 'PROGRAMID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryBuilders: TFDQuery
    Connection = dmBuilderProgram.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT C.ID'
      #9',C.Name'
      #9',CSS.ContractorStatus'
      'FROM mpcs.dbo.Contractor C'
      
        #9'LEFT OUTER JOIN mpcs.dbo.vContractorStatusStage CSS ON CSS.Cont' +
        'ractorID = C.ID'
      'WHERE CSS.ContractorStatus NOT LIKE '#39'%Closed%'#39
      'ORDER BY Name')
    Left = 280
    Top = 73
  end
  object dsBuilders: TDataSource
    DataSet = qryBuilders
    Left = 320
    Top = 73
  end
  object qryAlreadyExists: TFDQuery
    Connection = dmBuilderProgram.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT COUNT(*) AS TypeCount '
      'FROM CompanyOptions.dbo.BuilderProgram'
      'WHERE BuilderID = :BuilderID AND Description = :ProgramName'
      '')
    Left = 48
    Top = 105
    ParamData = <
      item
        Name = 'BUILDERID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PROGRAMNAME'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
  end
  object ActionManager1: TActionManager
    ActionBars = <
      item
        Items = <
          item
            Action = acSave
            Caption = '&Save'
            ImageIndex = 0
          end
          item
            Action = acCancel
            Caption = '&Cancel'
            ImageIndex = 1
          end
          item
            Caption = '-'
          end
          item
            Action = acNew
            Caption = '&New'
            ImageIndex = 2
          end>
        ActionBar = ActionToolBar1
      end>
    Images = dmBuilderProgram.ButtonImageList
    OnUpdate = ActionManager1Update
    Left = 368
    Top = 113
    StyleName = 'Platform Default'
    object acSave: TAction
      Caption = 'Save'
      Hint = 'Save Changes'
      ImageIndex = 0
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Caption = 'Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 1
      OnExecute = acCancelExecute
    end
    object acNew: TAction
      Caption = 'New'
      Hint = 'New Program'
      ImageIndex = 2
      OnExecute = acNewExecute
    end
    object acOptions: TAction
      Caption = 'Builder Options'
      Hint = 'Assign Company Options'
      OnExecute = acOptionsExecute
    end
    object acSubCategories: TAction
      Caption = 'Builder Sub Categories'
      Hint = 'Builder Sub Categories'
      OnExecute = acSubCategoriesExecute
    end
  end
end

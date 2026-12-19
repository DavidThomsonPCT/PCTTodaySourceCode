object frmOptionsImport: TfrmOptionsImport
  Left = 0
  Top = 0
  Caption = 'Options Import'
  ClientHeight = 703
  ClientWidth = 1064
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnShow = FormShow
  TextHeight = 15
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 1064
    Height = 41
    Align = alTop
    TabOrder = 0
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 94
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmOptions.imgList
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
      object ToolButton1: TToolButton
        Left = 86
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 2
        Style = tbsSeparator
      end
    end
  end
  object pnlProjectInfo: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 1064
    Height = 86
    Align = alTop
    AutoDrag = False
    Buttons = []
    Caption = 'Project Info'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object cxLabel1: TcxLabel
      Left = 73
      Top = 24
      Caption = 'Builder'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 0
      AnchorX = 114
    end
    object cxLabel2: TcxLabel
      Left = 38
      Top = 53
      Caption = 'Project Name'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 1
      AnchorX = 114
    end
    object cxLabel3: TcxLabel
      Left = 603
      Top = 24
      Caption = 'Logged Date'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 2
      AnchorX = 674
    end
    object cxLabel4: TcxLabel
      Left = 614
      Top = 49
      Caption = 'Logged By'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 3
      AnchorX = 674
    end
    object edtBuilder: TcxDBTextEdit
      Left = 120
      Top = 23
      DataBinding.DataField = 'Builder'
      DataBinding.DataSource = dsProjectInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      Width = 250
    end
    object edtProjectName: TcxDBTextEdit
      Left = 120
      Top = 52
      DataBinding.DataField = 'ProjectName'
      DataBinding.DataSource = dsProjectInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 250
    end
    object edtLoggedDate: TcxDateEdit
      Left = 680
      Top = 23
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 6
      Width = 121
    end
    object edtLoggedBy: TcxTextEdit
      Left = 680
      Top = 52
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 7
      Width = 121
    end
  end
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 127
    Width = 1064
    Height = 576
    Align = alClient
    AutoDrag = False
    Buttons = []
    Caption = 'Imported Info'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    object grdImport: TcxGrid
      Left = 1
      Top = 24
      Width = 1056
      Height = 545
      Align = alClient
      TabOrder = 0
      object tvImport: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnEditing = tvImportEditing
        DataController.DataSource = dsImport
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvImportOptionCode
          end>
        DataController.Summary.SummaryGroups = <>
        OptionsCustomize.ColumnFiltering = False
        OptionsCustomize.ColumnMoving = False
        OptionsCustomize.ColumnSorting = False
        OptionsData.Deleting = False
        OptionsData.DeletingConfirmation = False
        OptionsData.Editing = False
        OptionsData.Inserting = False
        OptionsSelection.CellSelect = False
        OptionsSelection.InvertSelect = False
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        Styles.ContentOdd = dmOptions.styOddRow
        object tvImportOptionCode: TcxGridDBColumn
          DataBinding.FieldName = 'Option Code'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 130
        end
        object tvImportOptionCategory: TcxGridDBColumn
          DataBinding.FieldName = 'Option Category'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 220
        end
        object tvImportDescription: TcxGridDBColumn
          DataBinding.FieldName = 'Description'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 422
        end
        object tvImportChoice1Name: TcxGridDBColumn
          DataBinding.FieldName = 'Choice 1 Name'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 130
        end
        object tvImportChoice2Name: TcxGridDBColumn
          DataBinding.FieldName = 'Choice 2 Name'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 130
        end
      end
      object lvImport: TcxGridLevel
        GridView = tvImport
      end
    end
  end
  object ActionList1: TActionList
    Images = dmOptions.imgList
    OnUpdate = ActionList1Update
    Left = 360
    Top = 56
    object acSave: TAction
      Caption = 'Save Changes'
      Hint = 'Save Changes'
      ImageIndex = 10
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Caption = 'Cancel Changes'
      Hint = 'Cancel Changes'
      ImageIndex = 11
      OnExecute = acCancelExecute
    end
  end
  object qryProjectInfo: TFDQuery
    Connection = dmOptions.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9'PP.ID'
      #9',PP.ProjectName'
      #9',C.Name AS Builder'
      'FROM ProductProjects PP'
      #9'INNER JOIN Contractor C ON C.ID = PP.BuilderID'
      'WHERE PP.ID = :ProjectID')
    Left = 504
    Top = 81
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 339
      end>
  end
  object dsProjectInfo: TDataSource
    DataSet = qryProjectInfo
    Left = 544
    Top = 81
  end
  object conImport: TADOConnection
    ConnectionString = 
      'Provider=Microsoft.Jet.OLEDB.4.0;Data Source=\\PCT-FS1\PCT Publi' +
      'c Share\David Thomson\Project Options Import Template1.xls;'
    LoginPrompt = False
    Mode = cmShareDenyNone
    Provider = 'Microsoft.Jet.OLEDB.4.0'
    Left = 56
    Top = 202
  end
  object qryImport: TADODataSet
    Connection = conImport
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT * FROM [Sheet1$]'#13#10#13#10
    Parameters = <>
    Left = 56
    Top = 258
  end
  object dsImport: TDataSource
    DataSet = mImport
    Left = 56
    Top = 314
  end
  object mImport: TdxMemData
    Indexes = <>
    SortOptions = []
    Left = 144
    Top = 263
  end
  object datOptionsCabinets: TFDQuery
    Connection = dmOptions.conMPCS
    SQL.Strings = (
      'SELECT ProjectID'
      #9',OptionsCategoryID'
      #9',OptionCode'
      #9',Description'
      #9',Choice1'
      #9',Choice2'
      #9',LoggedBy'
      #9',LoggedDate'
      #9',InactiveDate'
      'FROM OptionsCabinets'
      'WHERE ID = -1')
    Left = 264
    Top = 215
  end
  object qryOptionsCategories: TFDQuery
    Connection = dmOptions.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT ID'
      
        #9',CAST(ISNULL(SelectionSort,'#39#39') AS VARCHAR(2)) +'#39' - '#39'+Descriptio' +
        'n AS Description'
      'FROM OptionsCategories')
    Left = 264
    Top = 271
  end
end

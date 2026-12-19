object frmFinishType: TfrmFinishType
  Left = 0
  Top = 0
  Caption = 'Finish Type'
  ClientHeight = 610
  ClientWidth = 432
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
  object pnlTop: TPanel
    Left = 0
    Top = 0
    Width = 432
    Height = 41
    Align = alTop
    ParentBackground = False
    TabOrder = 1
    object tbPCT: TToolBar
      Left = 1
      Top = 1
      Width = 86
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      DrawingStyle = dsGradient
      Images = dmFinishes.ButtonImageList
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      object btnSave: TToolButton
        Left = 0
        Top = 0
        Action = acPost
      end
      object btnCancel: TToolButton
        Left = 39
        Top = 0
        Action = acCancel
      end
      object Separator1: TToolButton
        Left = 78
        Top = 0
        Width = 8
        Caption = 'Separator1'
        Style = tbsSeparator
      end
    end
  end
  object pnlMain: TPanel
    Left = 0
    Top = 41
    Width = 432
    Height = 569
    Align = alClient
    ParentBackground = False
    TabOrder = 0
    object grdFinishType: TcxGrid
      Left = 1
      Top = 1
      Width = 430
      Height = 567
      Align = alClient
      TabOrder = 0
      LookAndFeel.ScrollbarMode = sbmClassic
      ExplicitTop = 0
      object tvFinishType: TcxGridDBTableView
        DataController.DataSource = dsFinishType
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvFinishTypeDescription
          end>
        NewItemRow.InfoText = 'Click here to add a new Finish Type'
        NewItemRow.Visible = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Deleting = False
        OptionsData.DeletingConfirmation = False
        OptionsView.ColumnAutoWidth = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmFinishes.styOdd
        Styles.Header = dmFinishes.styBold
        OnCustomDrawColumnHeader = tvFinishTypeCustomDrawColumnHeader
        object tvFinishTypeFinishTypeID: TcxGridDBColumn
          Caption = 'Wood Type ID'
          DataBinding.FieldName = 'FinishTypeID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 45
        end
        object tvFinishTypeDescription: TcxGridDBColumn
          Caption = 'Wood Type'
          DataBinding.FieldName = 'Description'
          HeaderAlignmentHorz = taCenter
          Width = 337
        end
      end
      object lvFinishType: TcxGridLevel
        GridView = tvFinishType
      end
    end
  end
  object alDB: TActionList
    OnUpdate = alDBUpdate
    Left = 168
    Top = 120
    object acNew: TAction
      Category = 'DBAction'
      Caption = '&New'
      Hint = 'Click to create a Finish Type'
      ShortCut = 16429
      OnExecute = acNewExecute
    end
    object acPost: TAction
      Category = 'DBAction'
      Caption = '&Post'
      Hint = 'Post all changes made'
      ImageIndex = 0
      ShortCut = 16467
      OnExecute = acPostExecute
    end
    object acCancel: TAction
      Category = 'DBAction'
      Caption = '&Cancel'
      Hint = 'Cancel changes'
      ImageIndex = 1
      ShortCut = 16474
      OnExecute = acCancelExecute
    end
  end
  object dsFinishType: TDataSource
    DataSet = datFinishType
    Left = 152
    Top = 240
  end
  object datFinishType: TFDQuery
    BeforePost = datFinishTypeBeforePost
    Connection = dmFinishes.conMPCS
    SQL.Strings = (
      'SELECT * '
      'FROM _MfgFinishType '
      'ORDER BY  Description'
      '')
    Left = 152
    Top = 185
  end
  object qryAlreadyExists: TFDQuery
    Connection = dmFinishes.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT COUNT(*) AS TypeCount '
      'FROM _MfgFinishType'
      'WHERE Description = :Description')
    Left = 96
    Top = 385
    ParamData = <
      item
        Name = 'DESCRIPTION'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
  end
end

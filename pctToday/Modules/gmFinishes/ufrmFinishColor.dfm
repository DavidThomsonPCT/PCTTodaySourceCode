object frmFinishColor: TfrmFinishColor
  Left = 0
  Top = 0
  Caption = 'Finish Color'
  ClientHeight = 610
  ClientWidth = 382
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
    Width = 382
    Height = 41
    Align = alTop
    ParentBackground = False
    TabOrder = 1
    object tbPCT: TToolBar
      Left = 1
      Top = 1
      Width = 380
      Height = 39
      Align = alClient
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
    Width = 382
    Height = 569
    Align = alClient
    ParentBackground = False
    TabOrder = 0
    object grdFinishColor: TcxGrid
      Left = 1
      Top = 1
      Width = 380
      Height = 567
      Align = alClient
      TabOrder = 0
      LookAndFeel.ScrollbarMode = sbmClassic
      object tvFinishColor: TcxGridDBTableView
        DataController.DataSource = dsFinishColor
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvFinishColorDescription
          end>
        NewItemRow.InfoText = 'Click here to add a new Finish Color'
        NewItemRow.Visible = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Deleting = False
        OptionsData.DeletingConfirmation = False
        OptionsView.ColumnAutoWidth = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        Styles.ContentOdd = dmFinishes.styOdd
        Styles.Header = dmFinishes.styBold
        OnCustomDrawColumnHeader = tvFinishColorCustomDrawColumnHeader
        object tvFinishColorFinishColorID: TcxGridDBColumn
          Caption = 'Finish Color ID'
          DataBinding.FieldName = 'FinishColorID'
          Visible = False
        end
        object tvFinishColorDescription: TcxGridDBColumn
          Caption = 'Finish Color'
          DataBinding.FieldName = 'Description'
          HeaderAlignmentHorz = taCenter
        end
      end
      object lvFinishColor: TcxGridLevel
        GridView = tvFinishColor
      end
    end
  end
  object alDB: TActionList
    OnUpdate = alDBUpdate
    Left = 72
    Top = 112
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
  object dsFinishColor: TDataSource
    DataSet = datFinishColor
    Left = 120
    Top = 256
  end
  object datFinishColor: TFDQuery
    BeforePost = datFinishColorBeforePost
    Connection = dmFinishes.conMPCS
    SQL.Strings = (
      'SELECT * '
      'FROM _MfgFinishColor'
      'ORDER BY  Description')
    Left = 120
    Top = 201
  end
  object qryAlreadyExists: TFDQuery
    Connection = dmFinishes.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT COUNT(*) AS ColorCount '
      'FROM _MfgFinishColor'
      'WHERE Description = :Description'
      '')
    Left = 72
    Top = 321
    ParamData = <
      item
        Name = 'DESCRIPTION'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
  end
end

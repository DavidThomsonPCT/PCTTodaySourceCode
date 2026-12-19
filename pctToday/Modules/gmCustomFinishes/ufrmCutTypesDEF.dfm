object frmCutTypesDEF: TfrmCutTypesDEF
  Left = 0
  Top = 0
  Caption = 'Cut Types'
  ClientHeight = 446
  ClientWidth = 525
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
    Width = 525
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
      Images = dmCustomFinishes.imgList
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
    Width = 525
    Height = 405
    Align = alClient
    ParentBackground = False
    TabOrder = 0
    object grdCutTypes: TcxGrid
      Left = 1
      Top = 1
      Width = 523
      Height = 403
      Align = alClient
      TabOrder = 0
      LookAndFeel.ScrollbarMode = sbmClassic
      object tvCutTypes: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = dsCutTypes
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvCutTypesDescription
          end>
        DataController.Summary.SummaryGroups = <>
        NewItemRow.InfoText = 'Click here to add a new Cut Type'
        NewItemRow.Visible = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmCustomFinishes.styOddRow
        Styles.Header = dmCustomFinishes.styBold
        OnCustomDrawColumnHeader = tvCutTypesCustomDrawColumnHeader
        object tvCutTypesID: TcxGridDBColumn
          Caption = 'Location ID'
          DataBinding.FieldName = 'ID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 45
        end
        object tvCutTypesWoodTypeID: TcxGridDBColumn
          Caption = 'Wood Type'
          DataBinding.FieldName = 'WoodTypeID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsFixedList
          Properties.KeyFieldNames = 'WoodTypeID'
          Properties.ListColumns = <
            item
              FieldName = 'Description'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsWoodTypes
          HeaderAlignmentHorz = taCenter
          Width = 218
        end
        object tvCutTypesDescription: TcxGridDBColumn
          Caption = 'Cut Type'
          DataBinding.FieldName = 'Description'
          DataBinding.IsNullValueType = True
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 262
        end
      end
      object lvCutTypes: TcxGridLevel
        GridView = tvCutTypes
      end
    end
  end
  object alDB: TActionList
    Images = dmCustomFinishes.imgList
    OnUpdate = alDBUpdate
    Left = 160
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
      ImageIndex = 11
      ShortCut = 16467
      OnExecute = acPostExecute
    end
    object acCancel: TAction
      Category = 'DBAction'
      Caption = '&Cancel'
      Hint = 'Cancel changes'
      ImageIndex = 12
      ShortCut = 16474
      OnExecute = acCancelExecute
    end
  end
  object dsCutTypes: TDataSource
    DataSet = datCutTypes
    Left = 144
    Top = 272
  end
  object qryAlreadyExists: TADODataSet
    Connection = dmCustomFinishes.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT COUNT(*) AS RoomCount '#13#10'FROM CC_CutType'#13#10'WHERE Descriptio' +
      'n = :CutType'#13#10#9'AND WoodTypeID = :WoodTypeID'
    Parameters = <
      item
        Name = 'CutType'
        Attributes = [paNullable]
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 150
        Value = Null
      end
      item
        Name = 'WoodTypeID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 56
    Top = 113
  end
  object datCutTypes: TADODataSet
    Connection = dmCustomFinishes.dbMPCS
    CursorType = ctStatic
    BeforePost = datCutTypesBeforePost
    CommandText = 'SELECT *'#13#10'FROM CC_CutType'#13#10'ORDER BY Description '
    Parameters = <>
    Left = 120
    Top = 177
  end
  object qryWoodTypes: TADODataSet
    Connection = dmCustomFinishes.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT *'#13#10'FROM _MfgWoodType'#13#10'WHERE WoodtypeID IN('#39'8'#39','#39'11'#39','#39'13'#39','#39 +
      '37'#39','#39'41'#39','#39'50'#39','#39'53'#39','#39'98'#39','#39'101'#39','#39'163'#39')'#13#10
    Parameters = <>
    Left = 216
    Top = 193
  end
  object dsWoodTypes: TDataSource
    DataSet = qryWoodTypes
    Left = 224
    Top = 256
  end
end

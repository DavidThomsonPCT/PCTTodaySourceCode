object frmBuilderInvoiceInstructionsDEF: TfrmBuilderInvoiceInstructionsDEF
  Left = 0
  Top = 0
  Caption = 'Builder Invoice Process Instructions DEF'
  ClientHeight = 333
  ClientWidth = 825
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
    Width = 825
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
      Images = dmAccounting.imgList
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
    object btnAddImage: TButton
      Left = 640
      Top = 8
      Width = 155
      Height = 25
      Caption = 'Add Billing Sheet Image'
      TabOrder = 1
      OnClick = btnAddImageClick
    end
  end
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 825
    Height = 292
    Align = alClient
    AutoDrag = False
    Buttons = []
    Caption = 'Builder Invoice Process Instructions'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object mInvoiceProcess: TcxDBMemo
      Left = 354
      Top = 96
      DataBinding.DataField = 'InvoiceProcess'
      DataBinding.DataSource = dsBuilder
      TabOrder = 0
      Height = 185
      Width = 439
    end
    object cxLabel2: TcxLabel
      Left = 354
      Top = 71
      Caption = 'Invoice Process'
      TabOrder = 1
    end
    object grdProcess: TcxGrid
      Left = 6
      Top = 27
      Width = 321
      Height = 254
      TabOrder = 2
      object tvProcess: TcxGridDBTableView
        OnCellClick = tvProcessCellClick
        DataController.DataSource = dsBuilder
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'BuilderID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvProcessBuilderID
          end>
        NewItemRow.InfoText = 'Click here to add a new Builder'
        NewItemRow.Visible = True
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmAccounting.styOddRow
        object tvProcessBuilderID: TcxGridDBColumn
          Caption = 'Builder'
          DataBinding.FieldName = 'BuilderID'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'Name'
            end>
          Properties.ListSource = dsContractors
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 288
        end
        object tvProcessInvoiceProcess: TcxGridDBColumn
          Caption = 'Invoice Process'
          DataBinding.FieldName = 'InvoiceProcess'
          PropertiesClassName = 'TcxMemoProperties'
          Visible = False
          Width = 151
        end
      end
      object lvProcess: TcxGridLevel
        GridView = tvProcess
      end
    end
    object cxLabel1: TcxLabel
      Left = 354
      Top = 39
      Caption = 'Billing Sheet Version'
      TabOrder = 3
    end
    object cbBillingSheetVersion: TcxDBLookupComboBox
      Left = 470
      Top = 38
      DataBinding.DataField = 'BillingSheetVersion'
      DataBinding.DataSource = dsBuilder
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'ID'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsVersions
      TabOrder = 4
      OnEnter = cbBillingSheetVersionEnter
      Width = 91
    end
  end
  object alDB: TActionList
    Images = dmAccounting.imgList
    OnUpdate = alDBUpdate
    Left = 264
    Top = 8
    object acSave: TAction
      Category = 'DBAction'
      Caption = '&Save'
      Hint = 'Save all changes made'
      ImageIndex = 11
      ShortCut = 16467
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Category = 'DBAction'
      Caption = '&Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 12
      ShortCut = 16474
      OnExecute = acCancelExecute
    end
  end
  object datBuilder: TADODataSet
    Connection = dmAccounting.dbMPCS
    CursorType = ctStatic
    OnNewRecord = datBuilderNewRecord
    CommandText = 'SELECT *'#13#10'FROM LotBillingBuilderProcessNotes'#13#10#13#10
    Parameters = <>
    Left = 40
    Top = 128
  end
  object dsBuilder: TDataSource
    DataSet = datBuilder
    Left = 72
    Top = 128
  end
  object qryContractors: TADODataSet
    Connection = dmAccounting.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT ID, Name'#13#10'FROM Contractor'#13#10'ORDER BY Name'
    Parameters = <>
    Left = 64
    Top = 200
  end
  object dsContractors: TDataSource
    DataSet = qryContractors
    Left = 96
    Top = 200
  end
  object qryVersion: TADODataSet
    Connection = dmAccounting.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT ID '#13#10'FROM LotBillingSheetImages'#13#10'ORDER BY ID'
    Parameters = <>
    Left = 648
    Top = 81
  end
  object dsVersions: TDataSource
    DataSet = qryVersion
    Left = 680
    Top = 81
  end
  object qryIsIT: TADODataSet
    Connection = dmAccounting.dbMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT UserID, CAST(CASE WHEN SubDept = '#39'IT'#39' THEN 1 ELSE 0 END A' +
      'S BIT) AS IsIT'#13#10'FROM gasBinder.dbo.Users'#13#10'WHERE UserID = :UserID'
    Parameters = <
      item
        Name = 'UserID'
        DataType = ftString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = Null
      end>
    Left = 408
    Top = 233
  end
end

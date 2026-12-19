object frmSKUDEF: TfrmSKUDEF
  Left = 0
  Top = 0
  Caption = 'SKU DEF'
  ClientHeight = 415
  ClientWidth = 1258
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
    Width = 1258
    Height = 41
    Align = alTop
    TabOrder = 0
    ExplicitWidth = 951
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
      Images = dmHardwareProducts.ButtonImageList
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      object Separator1: TToolButton
        Tag = 1
        Left = 0
        Top = 0
        Width = 8
        Caption = 'Separator1'
        Style = tbsSeparator
      end
      object btnSave: TToolButton
        Tag = 1
        Left = 8
        Top = 0
        Action = acSave
      end
      object btnCancel: TToolButton
        Tag = 1
        Left = 47
        Top = 0
        Action = acCancel
      end
      object ToolButton1: TToolButton
        Tag = 1
        Left = 86
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 2
        Style = tbsSeparator
      end
    end
  end
  object pnlRight: TPanel
    Left = 912
    Top = 41
    Width = 346
    Height = 374
    Align = alRight
    BevelOuter = bvNone
    TabOrder = 1
    ExplicitHeight = 570
    object JvCaptionPanel3: TJvCaptionPanel
      Left = 0
      Top = 0
      Width = 346
      Height = 374
      Align = alClient
      AutoDrag = False
      Buttons = []
      Caption = 'SKU Costs'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clDefault
      CaptionFont.Height = -13
      CaptionFont.Name = 'Segoe UI'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 0
      ExplicitWidth = 452
      ExplicitHeight = 570
      object grdCosts: TcxGrid
        Left = 1
        Top = 24
        Width = 338
        Height = 343
        Align = alClient
        TabOrder = 0
        ExplicitLeft = 3
        ExplicitTop = 27
        ExplicitWidth = 438
        ExplicitHeight = 454
        object tvCosts: TcxGridDBTableView
          DataController.DataSource = dsCosts
          DataController.Filter.Options = [fcoCaseInsensitive]
          DataController.KeyFieldNames = 'ID'
          DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
          DataController.Summary.FooterSummaryItems = <
            item
              Format = ',0'
              Kind = skCount
              Column = tvCostsCost
            end>
          NewItemRow.InfoText = 'Click here to add a new Cost'
          NewItemRow.Visible = True
          OptionsBehavior.CellHints = True
          OptionsBehavior.FocusCellOnTab = True
          OptionsBehavior.FocusFirstCellOnNewRecord = True
          OptionsBehavior.GoToNextCellOnEnter = True
          OptionsBehavior.FocusCellOnCycle = True
          OptionsCustomize.ColumnsQuickCustomization = True
          OptionsView.CellAutoHeight = True
          OptionsView.Footer = True
          OptionsView.GroupByBox = False
          OptionsView.HeaderAutoHeight = True
          Styles.ContentOdd = dmHardwareProducts.styOddRow
          object tvCostsID: TcxGridDBColumn
            DataBinding.FieldName = 'ID'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '0'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 55
          end
          object tvCostsSKUID: TcxGridDBColumn
            Caption = 'SKU ID'
            DataBinding.FieldName = 'SKUID'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '0'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 55
          end
          object tvCostsCost: TcxGridDBColumn
            DataBinding.FieldName = 'Cost'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 70
          end
          object tvCostsExpireDate: TcxGridDBColumn
            Caption = 'Expire Date'
            DataBinding.FieldName = 'ExpireDate'
            PropertiesClassName = 'TcxDateEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DateButtons = [btnClear, btnToday]
            Properties.DisplayFormat = 'mm/dd/yy'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 72
          end
          object tvCostsEffectiveDate: TcxGridDBColumn
            Caption = 'Effective Date'
            DataBinding.FieldName = 'EffectiveDate'
            PropertiesClassName = 'TcxDateEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DateButtons = [btnClear, btnToday]
            Properties.DisplayFormat = 'mm/dd/yy'
            HeaderAlignmentHorz = taCenter
            Width = 72
          end
          object tvCostsComments: TcxGridDBColumn
            DataBinding.FieldName = 'Comments'
            PropertiesClassName = 'TcxTextEditProperties'
            HeaderAlignmentHorz = taCenter
            Width = 150
          end
          object tvCostsLoggedBy: TcxGridDBColumn
            Caption = 'Logged By'
            DataBinding.FieldName = 'LoggedBy'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 55
          end
          object tvCostsLoggedDate: TcxGridDBColumn
            Caption = 'Logged Date'
            DataBinding.FieldName = 'LoggedDate'
            PropertiesClassName = 'TcxDateEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DateButtons = [btnClear, btnToday]
            Properties.DisplayFormat = 'mm/dd/yy'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 72
          end
        end
        object lvCosts: TcxGridLevel
          GridView = tvCosts
        end
      end
    end
  end
  object pnlMain: TPanel
    Left = 0
    Top = 41
    Width = 912
    Height = 374
    Align = alClient
    BevelOuter = bvNone
    TabOrder = 2
    ExplicitWidth = 945
    ExplicitHeight = 570
    object JvCaptionPanel1: TJvCaptionPanel
      Left = 0
      Top = 0
      Width = 912
      Height = 96
      Align = alTop
      AutoDrag = False
      Buttons = []
      Caption = 'Product info'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clDefault
      CaptionFont.Height = -13
      CaptionFont.Name = 'Segoe UI'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 0
      ExplicitLeft = -15
      ExplicitTop = 35
      ExplicitWidth = 913
      object cxLabel1: TcxLabel
        Left = 51
        Top = 24
        Caption = 'Vendor'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 0
        AnchorX = 92
      end
      object edtVendor: TcxDBTextEdit
        Left = 98
        Top = 23
        DataBinding.DataField = 'Vendor'
        DataBinding.DataSource = dsProductInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 1
        Width = 250
      end
      object edtProductName: TcxDBTextEdit
        Left = 98
        Top = 52
        DataBinding.DataField = 'ProductName'
        DataBinding.DataSource = dsProductInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 2
        Width = 250
      end
      object cxLabel2: TcxLabel
        Left = 11
        Top = 53
        Caption = 'Product Name'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 3
        AnchorX = 92
      end
      object mProductDescription: TcxDBMemo
        Left = 461
        Top = 23
        DataBinding.DataField = 'ProductDescription'
        DataBinding.DataSource = dsProductInfo
        Properties.ReadOnly = True
        Properties.ScrollBars = ssVertical
        Style.Color = clBtnFace
        TabOrder = 4
        Height = 52
        Width = 404
      end
      object cxLabel3: TcxLabel
        Left = 391
        Top = 24
        Caption = 'Description'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 5
        AnchorX = 455
      end
    end
    object JvCaptionPanel2: TJvCaptionPanel
      Left = 0
      Top = 96
      Width = 912
      Height = 278
      Align = alClient
      AutoDrag = False
      Buttons = []
      Caption = 'SKU'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clDefault
      CaptionFont.Height = -13
      CaptionFont.Name = 'Segoe UI'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 1
      ExplicitLeft = -15
      ExplicitTop = 118
      ExplicitWidth = 913
      ExplicitHeight = 150
      object cxLabel4: TcxLabel
        Left = 10
        Top = 24
        Caption = 'Type'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 0
        AnchorX = 38
      end
      object edtHardwareType: TcxDBTextEdit
        Left = 44
        Top = 23
        DataBinding.DataField = 'HardwareType'
        DataBinding.DataSource = dsSKU
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 1
        Width = 225
      end
      object cxLabel6: TcxLabel
        Left = 3
        Top = 53
        Caption = 'Part #'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 2
        AnchorX = 38
      end
      object edtPartNumber: TcxDBTextEdit
        Left = 44
        Top = 52
        DataBinding.DataField = 'PartNumber'
        DataBinding.DataSource = dsSKU
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 3
        Width = 225
      end
      object cxLabel7: TcxLabel
        Left = 286
        Top = 24
        Caption = 'Finish'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 4
        AnchorX = 321
      end
      object edtFinish: TcxDBTextEdit
        Left = 327
        Top = 23
        DataBinding.DataField = 'Finish'
        DataBinding.DataSource = dsSKU
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 5
        Width = 225
      end
      object cxLabel8: TcxLabel
        Left = 619
        Top = 53
        Caption = 'Overall'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 6
        AnchorX = 660
      end
      object edtOverAll: TcxDBTextEdit
        Left = 666
        Top = 52
        DataBinding.DataField = 'OverAll'
        DataBinding.DataSource = dsSKU
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 7
        Width = 225
      end
      object cxLabel9: TcxLabel
        Left = 569
        Top = 24
        Caption = 'Center to Center'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 8
        AnchorX = 660
      end
      object edtCenterToCenter: TcxDBTextEdit
        Left = 666
        Top = 23
        DataBinding.DataField = 'CenterToCenter'
        DataBinding.DataSource = dsSKU
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 9
        Width = 225
      end
      object cxLabel10: TcxLabel
        Left = 301
        Top = 109
        Caption = 'Discontinued Date'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 10
        AnchorX = 402
      end
      object edtDiscontinuedDate: TcxDBDateEdit
        Left = 408
        Top = 108
        DataBinding.DataField = 'DiscontinuedDate'
        DataBinding.DataSource = dsSKU
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        TabOrder = 11
        Width = 121
      end
    end
  end
  object alDB: TActionList
    Images = dmHardwareProducts.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 288
    Top = 8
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
  end
  object qryProductInfo: TFDQuery
    Connection = dmHardwareProducts.conHardware
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT P.*'
      #9',V.CompanyName AS Vendor'
      'FROM Products P'
      #9'LEFT OUTER JOIN mpcs.dbo.Vendor V ON V.VendorID = P.VendorID'
      'WHERE ID = :ProductID')
    Left = 568
    Top = 79
    ParamData = <
      item
        Name = 'PRODUCTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 3
      end>
  end
  object datSKU: TFDQuery
    BeforePost = datSKUBeforePost
    Connection = dmHardwareProducts.conHardware
    SQL.Strings = (
      'SELECT S.*'
      #9',HF.Description AS Finish'
      #9',PC.CenterToCenter'
      #9',PC.OverAll'
      #9',HT.Description AS HardwareType'
      'FROM SKUs S'
      
        #9'LEFT OUTER JOIN ProductFinishes PF ON PF.ProductID = S.ProductI' +
        'D AND PF.HardwareFinishID = S.ProductFinishID'
      
        #9'LEFT OUTER JOIN HardwareFinishes HF ON HF.ID = PF.HardwareFinis' +
        'hID'
      #9'LEFT OUTER JOIN ProductChoices PC ON PC.ID = S.ProductChoiceID'
      ' '#9'LEFT OUTER JOIN HardwareTypes HT ON HT.ID = PC.HardwareTypeID'
      'WHERE S.ID = :SKUID')
    Left = 440
    Top = 190
    ParamData = <
      item
        Name = 'SKUID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsProductInfo: TDataSource
    DataSet = qryProductInfo
    Left = 600
    Top = 79
  end
  object dsSKU: TDataSource
    DataSet = datSKU
    Left = 480
    Top = 190
  end
  object datCosts: TFDQuery
    OnNewRecord = datCostsNewRecord
    Connection = dmHardwareProducts.conHardware
    SQL.Strings = (
      'SELECT *'
      'FROM SKUCosts'
      'WHERE SKUID = :SKUID')
    Left = 952
    Top = 225
    ParamData = <
      item
        Name = 'SKUID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end>
  end
  object dsCosts: TDataSource
    DataSet = datCosts
    Left = 984
    Top = 225
  end
end

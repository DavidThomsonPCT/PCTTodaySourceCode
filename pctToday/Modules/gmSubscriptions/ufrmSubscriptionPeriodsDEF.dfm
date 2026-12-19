object frmSubscriptionPeriodsDEF: TfrmSubscriptionPeriodsDEF
  Left = 0
  Top = 0
  Caption = 'Subscription Periods'
  ClientHeight = 288
  ClientWidth = 456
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
    Width = 456
    Height = 41
    Align = alTop
    TabOrder = 0
    ExplicitWidth = 419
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
      Images = dmSubscriptions.ButtonImageList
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
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 456
    Height = 247
    Align = alClient
    Buttons = []
    Caption = 'Subscription Periods'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    ExplicitWidth = 419
    object grdPeriods: TcxGrid
      Left = 1
      Top = 24
      Width = 448
      Height = 216
      Align = alClient
      TabOrder = 0
      ExplicitWidth = 411
      object tvPeriods: TcxGridDBTableView
        DataController.DataSource = dsPeriods
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvPeriodsRenewalPeriod
          end>
        NewItemRow.InfoText = 'Click here to add a new Period'
        NewItemRow.Visible = True
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmSubscriptions.styOddRow
        object tvPeriodsID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvPeriodsRenewalPeriod: TcxGridDBColumn
          Caption = 'Renewal Period'
          DataBinding.FieldName = 'RenewalPeriod'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 300
        end
        object tvPeriodsMultiplier: TcxGridDBColumn
          Caption = '    Multiplier    (for Yearly Cost)'
          DataBinding.FieldName = 'Multiplier'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.00'
          HeaderAlignmentHorz = taCenter
          Width = 95
        end
      end
      object lvPeriods: TcxGridLevel
        GridView = tvPeriods
      end
    end
  end
  object alDB: TActionList
    Images = dmSubscriptions.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 168
    Top = 88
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
  object datPeriods: TFDQuery
    Active = True
    Connection = dmSubscriptions.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM SubscriptionPeriods')
    Left = 88
    Top = 104
  end
  object dsPeriods: TDataSource
    DataSet = datPeriods
    Left = 88
    Top = 160
  end
end

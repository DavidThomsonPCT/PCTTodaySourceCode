object frmPurchaseOrderPayments: TfrmPurchaseOrderPayments
  Left = 0
  Top = 0
  Caption = 'Purchase Order Payments'
  ClientHeight = 299
  ClientWidth = 504
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poOwnerFormCenter
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object grdPayments: TcxGrid
    Left = 0
    Top = 0
    Width = 504
    Height = 299
    Align = alClient
    TabOrder = 0
    ExplicitWidth = 384
    object tvPayments: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      OnEditing = tvPaymentsEditing
      DataController.DataSource = dsPayments
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'SplitNumber'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = '$,0.00;($,0.00)'
          Kind = skSum
          Column = tvPaymentsAmount
        end>
      DataController.Summary.SummaryGroups = <>
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnFiltering = False
      OptionsCustomize.ColumnGrouping = False
      OptionsCustomize.ColumnMoving = False
      OptionsCustomize.ColumnSorting = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupByBox = False
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmOperations.styOddRow
      object tvPaymentsSplitNumber: TcxGridDBColumn
        Caption = 'Part'
        DataBinding.FieldName = 'SplitNumber'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        HeaderAlignmentHorz = taCenter
      end
      object tvPaymentsAmount: TcxGridDBColumn
        DataBinding.FieldName = 'Amount'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 122
      end
      object tvPaymentsPaidDate: TcxGridDBColumn
        Caption = 'Paid Date'
        DataBinding.FieldName = 'PaidDate'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 89
      end
      object tvPaymentsPaidBy: TcxGridDBColumn
        Caption = 'Paid By'
        DataBinding.FieldName = 'PaidBy'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 84
      end
      object tvPaymentsCancelledDate: TcxGridDBColumn
        Caption = 'Cancelled Date'
        DataBinding.FieldName = 'CancelledDate'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvPaymentsCancelledBy: TcxGridDBColumn
        Caption = 'Cancelled By'
        DataBinding.FieldName = 'CancelledBy'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
    end
    object lvPayments: TcxGridLevel
      GridView = tvPayments
    end
  end
  object dsPayments: TDataSource
    DataSet = qryPayments
    Left = 128
    Top = 152
  end
  object qryPayments: TFDQuery
    Connection = dmOperations.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9'SplitNumber'
      #9',Amount'
      #9',PaidDate'
      #9',PaidBy'
      #9',CancelledDate'
      #9',CancelledBy'
      'FROM _MTO_PurchaseOrders'
      'WHERE ISNULL(PONumMain, PO_Num) = :PONum')
    Left = 128
    Top = 104
    ParamData = <
      item
        Name = 'PONUM'
        DataType = ftInteger
        ParamType = ptInput
        Value = 86933
      end>
  end
end

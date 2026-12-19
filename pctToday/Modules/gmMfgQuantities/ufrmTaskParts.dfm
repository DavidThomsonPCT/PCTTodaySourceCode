object frmTaskPartsForm: TfrmTaskPartsForm
  Left = 0
  Top = 0
  BorderStyle = bsDialog
  Caption = 'Task Parts'
  ClientHeight = 221
  ClientWidth = 347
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
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 347
    Height = 180
    Align = alClient
    TabOrder = 0
    object grd: TcxGrid
      Left = 1
      Top = 1
      Width = 345
      Height = 178
      Align = alClient
      TabOrder = 0
      LookAndFeel.ScrollbarMode = sbmClassic
      object tv: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        DataController.DataSource = dsTaskParts
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvPart
          end>
        DataController.Summary.SummaryGroups = <>
        OptionsView.ColumnAutoWidth = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        Styles.ContentOdd = dmMfgQuantities.styOdder
        Styles.Header = dmMfgQuantities.styBold
        object tvPart: TcxGridDBColumn
          DataBinding.FieldName = 'Part'
          Width = 200
        end
        object tvPartType: TcxGridDBColumn
          Caption = 'Type'
          DataBinding.FieldName = 'PartType'
          Width = 200
        end
      end
      object lv: TcxGridLevel
        GridView = tv
      end
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 180
    Width = 347
    Height = 41
    Align = alBottom
    TabOrder = 1
    object btnClose: TButton
      Left = 136
      Top = 7
      Width = 75
      Height = 25
      Caption = 'Close'
      Default = True
      ModalResult = 2
      TabOrder = 0
    end
  end
  object qryTaskParts: TADODataSet
    Connection = dmMfgQuantities.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9'P.Part'#13#10#9',P.PartType'#13#10'FROM _vMfgTasks T'#13#10#9'INNER JOIN _' +
      'vMfgPartsTasks PT ON PT.LaborID = T.LaborID'#13#10#9'INNER JOIN _vMfgCo' +
      'nstructionParts P ON P.PartID = PT.PartID'#13#10'WHERE T.LaborID = :La' +
      'borID'#13#10'ORDER BY P.Part'
    Parameters = <
      item
        Name = 'LaborID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 18
        Size = 19
        Value = 540000c
      end>
    Left = 160
    Top = 96
  end
  object dsTaskParts: TDataSource
    DataSet = qryTaskParts
    Left = 192
    Top = 96
  end
end

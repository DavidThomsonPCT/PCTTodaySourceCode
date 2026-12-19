inherited frmDateVariables: TfrmDateVariables
  Left = 1030
  Top = 511
  Caption = 'Date Variables'
  ClientHeight = 184
  ClientWidth = 309
  ExplicitWidth = 327
  ExplicitHeight = 224
  PixelsPerInch = 96
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 165
    Width = 309
    ExplicitTop = 165
    ExplicitWidth = 309
  end
  object cxGrid1: TcxGrid [1]
    Left = 0
    Top = 0
    Width = 309
    Height = 165
    Align = alClient
    TabOrder = 1
    ExplicitWidth = 877
    ExplicitHeight = 334
    object gvDateVariables: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      Navigator.Buttons.First.Visible = True
      Navigator.Buttons.PriorPage.Visible = True
      Navigator.Buttons.Prior.Visible = True
      Navigator.Buttons.Next.Visible = True
      Navigator.Buttons.NextPage.Visible = True
      Navigator.Buttons.Last.Visible = True
      Navigator.Buttons.Insert.Visible = True
      Navigator.Buttons.Append.Visible = False
      Navigator.Buttons.Delete.Visible = True
      Navigator.Buttons.Edit.Visible = True
      Navigator.Buttons.Post.Visible = True
      Navigator.Buttons.Cancel.Visible = True
      Navigator.Buttons.Refresh.Visible = True
      Navigator.Buttons.SaveBookmark.Visible = True
      Navigator.Buttons.GotoBookmark.Visible = True
      Navigator.Buttons.Filter.Visible = True
      DataController.DataSource = dmProdSchedule.dsVar
      DataController.KeyFieldNames = 'ID'
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
        end>
      DataController.Summary.SummaryGroups = <>
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.FocusCellOnTab = True
      OptionsBehavior.IncSearch = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsData.Appending = True
      OptionsData.Deleting = False
      OptionsData.Inserting = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupByBox = False
      OptionsView.HeaderAutoHeight = True
      Styles.Inactive = dmProdSchedule.cxStyle3
      object gvDateVariablesID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        Visible = False
        Width = 50
      end
      object gvDateVariablesGridField: TcxGridDBColumn
        Caption = 'Highlighted Field'
        DataBinding.FieldName = 'GridField'
        Width = 138
      end
      object gvDateVariablesYellow: TcxGridDBColumn
        DataBinding.FieldName = 'Yellow'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvDateVariablesOrange: TcxGridDBColumn
        DataBinding.FieldName = 'Orange'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvDateVariablesRed: TcxGridDBColumn
        DataBinding.FieldName = 'Red'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
    end
    object cxGrid1Level1: TcxGridLevel
      GridView = gvDateVariables
    end
  end
end

object frmDoorSamples: TfrmDoorSamples
  Left = 751
  Top = 283
  Caption = 'Door Sample Requests:'
  ClientHeight = 555
  ClientWidth = 587
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 15
  object ToolBar1: TToolBar
    Left = 0
    Top = 0
    Width = 587
    Height = 39
    ButtonHeight = 38
    ButtonWidth = 41
    Caption = 'ToolBar1'
    DrawingStyle = dsGradient
    Images = dmPctToday.imgLstButtonGlyphs
    TabOrder = 1
  end
  object cxGrid1: TcxGrid
    Left = 0
    Top = 39
    Width = 587
    Height = 516
    Align = alClient
    TabOrder = 0
    object gvDoorSamples: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      OnEditing = gvDoorSamplesEditing
      DataController.DataSource = dsDoorSamples
      DataController.KeyFieldNames = 'ID'
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = gvDoorSamplesCAID
        end>
      DataController.Summary.SummaryGroups = <>
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Deleting = False
      OptionsData.Editing = False
      OptionsData.Inserting = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.HeaderAutoHeight = True
      object gvDoorSamplesID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvDoorSamplesCAID: TcxGridDBColumn
        DataBinding.FieldName = 'CAID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvDoorSamplesMaterial: TcxGridDBColumn
        DataBinding.FieldName = 'Material'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object gvDoorSamplesDoorStyle: TcxGridDBColumn
        Caption = 'Door Style'
        DataBinding.FieldName = 'DoorStyle'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object gvDoorSamplesFinish_Color: TcxGridDBColumn
        Caption = 'Finish Color'
        DataBinding.FieldName = 'Finish_Color'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object gvDoorSamplesQuantity: TcxGridDBColumn
        Caption = 'Qty'
        DataBinding.FieldName = 'Quantity'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 35
      end
      object gvDoorSamplesApprox_LF: TcxGridDBColumn
        Caption = 'Approx LF'
        DataBinding.FieldName = 'Approx_LF'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvDoorSamplesSampleDoor_Comments: TcxGridDBColumn
        Caption = 'Comments'
        DataBinding.FieldName = 'SampleDoor_Comments'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 180
      end
    end
    object cxGrid1Level1: TcxGridLevel
      GridView = gvDoorSamples
    end
  end
  object qryDoorSamples: TFDQuery
    Connection = dmSalesDashBoard.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT * '
      'FROM CustomAppsView_Finish'
      'WHERE (MainCat = '#39'Door Sample'#39') '
      #9'AND Int_DeliverToOffice IS NULL')
    Left = 264
    Top = 218
  end
  object dsDoorSamples: TDataSource
    DataSet = qryDoorSamples
    Left = 262
    Top = 266
  end
end

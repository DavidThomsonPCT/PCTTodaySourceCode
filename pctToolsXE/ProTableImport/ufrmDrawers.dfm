object frmDrawers: TfrmDrawers
  Left = 2089
  Top = 457
  Caption = 'Drawer Boxes'
  ClientHeight = 648
  ClientWidth = 909
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poScreenCenter
  OnShow = FormShow
  TextHeight = 13
  object ToolBar1: TToolBar
    Left = 0
    Top = 0
    Width = 909
    Height = 39
    ButtonHeight = 38
    ButtonWidth = 39
    Caption = 'ToolBar1'
    Images = dmMain.imgList
    TabOrder = 0
    object ToolButton1: TToolButton
      Left = 0
      Top = 0
      Width = 30
      Caption = 'ToolButton1'
      Style = tbsSeparator
    end
    object edJobNum: TEdit
      Left = 30
      Top = 0
      Width = 121
      Height = 38
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
    end
    object ToolButton3: TToolButton
      Left = 151
      Top = 0
      Width = 30
      Caption = 'ToolButton3'
      ImageIndex = 0
      Style = tbsSeparator
    end
    object Label2: TLabel
      Left = 181
      Top = 0
      Width = 111
      Height = 16
      Caption = '  Drawer Boxes:  '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      Layout = tlCenter
    end
    object btnDrawerBoxPartsList: TToolButton
      Left = 292
      Top = 0
      Hint = 'Create Drawer Boxes Parts List'
      Caption = 'Drawer Boxes'
      ImageIndex = 18
      ParentShowHint = False
      ShowHint = True
      OnClick = btnDrawerBoxPartsListClick
    end
    object btnExport2: TToolButton
      Left = 331
      Top = 0
      Hint = 'Export Doors and Drawers'
      Caption = 'Export to CSV'
      ImageIndex = 15
      ParentShowHint = False
      ShowHint = True
      OnClick = btnExport2Click
    end
    object ToolButton2: TToolButton
      Left = 370
      Top = 0
      Width = 8
      Caption = 'ToolButton2'
      ImageIndex = 1
      Style = tbsSeparator
    end
  end
  object pnlBoxes: TJvCaptionPanel
    Left = 0
    Top = 39
    Width = 909
    Height = 609
    Align = alClient
    Buttons = []
    Caption = 'Drawer Boxes'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object cxGrid2: TcxGrid
      Left = 1
      Top = 24
      Width = 901
      Height = 578
      Align = alClient
      TabOrder = 0
      object gvBoxes: TcxGridDBTableView
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoSortByDisplayText, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Position = spFooter
            Column = cxGridDBColumn2
          end
          item
            Format = ',0'
            Kind = skSum
            Position = spFooter
            Column = cxGridDBColumn4
          end>
        OptionsData.Appending = True
        OptionsData.Deleting = False
        OptionsData.Inserting = False
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.GroupFooters = gfAlwaysVisible
        OptionsView.HeaderAutoHeight = True
        OptionsView.HeaderHeight = 38
        OptionsView.Indicator = True
        object cxGridDBColumn1: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soAscending
          Width = 50
        end
        object cxGridDBColumn2: TcxGridDBColumn
          Caption = 'Job #'
          DataBinding.FieldName = 'jobnum'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object cxGridDBColumn4: TcxGridDBColumn
          Caption = 'Qty'
          DataBinding.FieldName = 'qty'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 40
        end
        object cxGridDBColumn5: TcxGridDBColumn
          Caption = 'Description'
          DataBinding.FieldName = 'description'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          SortIndex = 4
          SortOrder = soDescending
          Width = 180
        end
        object cxGridDBColumn6: TcxGridDBColumn
          Caption = 'Height'
          DataBinding.FieldName = 'height'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          SortIndex = 1
          SortOrder = soDescending
          Width = 100
        end
        object cxGridDBColumn7: TcxGridDBColumn
          Caption = 'Width'
          DataBinding.FieldName = 'width'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          SortIndex = 2
          SortOrder = soDescending
          Width = 100
        end
        object gvBoxesdepth: TcxGridDBColumn
          Caption = 'Length'
          DataBinding.FieldName = 'length'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          SortIndex = 3
          SortOrder = soDescending
          Width = 100
        end
        object cxGridDBColumn8: TcxGridDBColumn
          Caption = 'Room/Cabinet-Opening'
          DataBinding.FieldName = 'roomcab_opening'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 80
        end
        object gvBoxesslidetype: TcxGridDBColumn
          Caption = 'Slide Type'
          DataBinding.FieldName = 'slidetype'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 200
        end
      end
      object cxGridLevel1: TcxGridLevel
        GridView = gvBoxes
      end
    end
  end
  object SaveDialog2: TSaveDialog
    InitialDir = '\\Pct-fs1\door measuring\Drawer Boxes'
    Left = 466
    Top = 8
  end
end

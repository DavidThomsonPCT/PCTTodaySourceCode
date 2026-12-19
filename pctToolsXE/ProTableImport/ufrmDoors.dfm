object frmDoors: TfrmDoors
  Left = 2110
  Top = 451
  Caption = 'Doors & Drawer Faces'
  ClientHeight = 672
  ClientWidth = 1290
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
    Width = 1290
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
      Alignment = taCenter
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
      Width = 179
      Height = 38
      Caption = '  Doors and Drawer Faces:  '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      Layout = tlCenter
    end
    object btnDoorDrawerPartsList: TToolButton
      Left = 360
      Top = 0
      Hint = 'Create Door and Drawer Face Parts List'
      Caption = 'Door and Drawer Face'
      ImageIndex = 17
      ParentShowHint = False
      ShowHint = True
      OnClick = btnDoorDrawerPartsListClick
    end
    object btnExport: TToolButton
      Left = 399
      Top = 0
      Hint = 'Export Doors and Drawers'
      Caption = 'Export to CSV'
      ImageIndex = 15
      ParentShowHint = False
      ShowHint = True
      OnClick = btnExportClick
    end
    object ToolButton2: TToolButton
      Left = 438
      Top = 0
      Width = 8
      Caption = 'ToolButton2'
      ImageIndex = 1
      Style = tbsSeparator
    end
    object ToolButton4: TToolButton
      Left = 446
      Top = 0
      Width = 30
      Caption = 'ToolButton4'
      ImageIndex = 2
      Style = tbsSeparator
    end
    object edDeleteJobNum: TEdit
      Left = 476
      Top = 0
      Width = 121
      Height = 38
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 1
    end
    object ToolButton5: TToolButton
      Left = 597
      Top = 0
      Width = 30
      Caption = 'ToolButton5'
      ImageIndex = 3
      Style = tbsSeparator
    end
    object btnView: TSpeedButton
      Left = 627
      Top = 0
      Width = 150
      Height = 38
      Caption = 'View Parts List'
      Glyph.Data = {
        36100000424D3610000000000000360000002800000020000000200000000100
        2000000000000010000000000000000000000000000000000000FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00966447004D1C1C004D1C1C004D1C1C004D1C1C004D1C1C004D1C
        1C004D1C1C004D1C1C004D1C1C00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00966447004D1C1C004D1C1C004D1C1C004D1C1C004D1C1C004D1C1C004D1C
        1C004D1C1C004D1C1C00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF0096644700DAB8A500EDDAD000F2E6E100DEC4B500CBA38C00B883
        6700A666440078391C004D1C1C00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF0096644700DAB8A500EDDAD000F2E6E100DEC4B500CBA38C00B8836700A666
        440078391C004D1C1C00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF0096644700DAB8A500EDDAD000F2E6E100DEC4B500CBA38C00B883
        6700A666440078391C004D1C1C00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF0096644700DAB8A500EDDAD000F2E6E100DEC4B500CBA38C00B8836700A666
        440078391C004D1C1C00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF0096644700DAB8A500EDDAD000F2E6E100DEC4B500CBA38C00B883
        6700A666440078391C004D1C1C00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF0096644700DAB8A500EDDAD000F2E6E100DEC4B500CBA38C00B8836700A666
        440078391C004D1C1C00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF0096644700DAB8A500EDDAD000F2E6E100DEC4B500CBA38C00B883
        6700A666440078391C004D1C1C00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF0096644700DAB8A500EDDAD000F2E6E100DEC4B500CBA38C00B8836700A666
        440078391C004D1C1C00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF0096644700DAB8A500EDDAD000F2E6E100DEC4B500CBA38C00B883
        6700A666440078391C004D1C1C00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF0096644700DAB8A500EDDAD000F2E6E100DEC4B500CBA38C00B8836700A666
        440078391C004D1C1C00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF0096644700DAB8A500EDDAD000F2E6E100DEC4B500CBA38C00B883
        6700A666440078391C0049141500FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF0096644700DAB8A500EDDAD000F2E6E100DEC4B500CBA38C00B8836700A666
        440078391C004D1C1C00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF0096644700DAB8A500EDDAD000F2E6E100DEC4B500CBA38C00B883
        6700A666440078391C0049141500FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF0096644700DAB8A500EDDAD000F2E6E100DEC4B500CBA38C00B8836700A666
        440078391C004D1C1C00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF0096644700DAB8A500EDDAD000F2E6E100DEC4B500CBA38C00B883
        6700A666440078391C0049141500FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF0096644700DAB8A500EDDAD000F2E6E100DEC4B500CBA38C00B8836700A666
        440078391C004D1C1C00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00966447006B3637006B3637006B3637006B3637006B3637006B36
        3700491415004914150049141500410D0F00FF00FF00FF00FF00FF00FF00410D
        0F005D2828006B3637006B3637006B3637006B3637006B3637006B3637004914
        1500491415004D1C1C00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF0096644700DAB8A500EDDAD000F2E6E100DEC4B500CBA3
        8C00B8836700A666440078391C00491415004914150049141500491415004914
        1500DAB8A500EDDAD000F2E6E100DEC4B500CBA38C00B8836700A66644007839
        1C004D1C1C00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF0096644700DAB8A500EDDAD000F2E6E100DEC4B500CBA3
        8C00B8836700A666440078391C0049141500835152006B363700491415004914
        1500DAB8A500EDDAD000F2E6E100DEC4B500CBA38C00B8836700A66644007839
        1C004D1C1C00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF0096644700DAB8A500EDDAD000F2E6E100DEC4B500CBA3
        8C00B8836700A666440078391C004914150091606000835152006B3637004914
        1500DAB8A500EDDAD000F2E6E100DEC4B500CBA38C00B8836700A66644007839
        1C004D1C1C00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF0096644700DAB8A500F2E6E100DEC4B500CBA3
        8C00B8836700A666440078391C004A1A19009160600091606000835152004914
        1500DAB8A500EDDAD000F2E6E100DEC4B500CBA38C00B883670078391C004D1C
        1C00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00966447006B3637006B3637006B36
        37006B3637004914150049141500421212009160600091606000916060004212
        12006B3637006B3637006B3637006B36370049141500491415004D1C1C00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF0096644700DAB8A500FFFFFF00E3CC
        C100C99E8800AF735400A6664400491415004914150049141500491415004914
        1500DAB8A500FFFFFF00E3CCC100C99E8800AF735400A66644004D1C1C00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF0096644700DAB8A500FFFFFF00E3CC
        C100C99E8800AF735400A66644004F171700FF00FF00FF00FF00FF00FF009664
        4700DAB8A500FFFFFF00E3CCC100C99E8800AF735400A66644004D1C1C00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF009664470096644700966447004D1C
        1C004D1C1C004D1C1C004D1C1C004D1C1C00FF00FF00FF00FF00FF00FF009664
        4700966447004D1C1C004D1C1C004D1C1C004D1C1C004D1C1C004D1C1C00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF0096644700FFFF
        FF00C2957B00A666440043131500FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF0096644700FFFFFF00C2957B00A66644004D1C1C00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF0096644700FFFF
        FF00C2957B00A66644004D1C1C00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF0096644700FFFFFF00C2957B00A66644004D1C1C00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF0096644700FFFF
        FF00C2957B00A66644004D1C1C00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF0096644700FFFFFF00C2957B00A66644004D1C1C00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00966447008351
        520083515200835152004D1C1C00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00966447008351520083515200835152004D1C1C00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00}
      OnClick = btnViewClick
    end
    object ToolButton6: TToolButton
      Left = 777
      Top = 0
      Width = 30
      Caption = 'ToolButton6'
      ImageIndex = 4
      Style = tbsSeparator
    end
    object btnDelete: TSpeedButton
      Left = 807
      Top = 0
      Width = 150
      Height = 38
      Caption = 'Delete Parts List'
      Glyph.Data = {
        42010000424D4201000000000000760000002800000011000000110000000100
        040000000000CC00000000000000000000001000000010000000000000000000
        BF0000BF000000BFBF00BF000000BF00BF00BFBF0000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00777777777777
        777770000000777777777777777770000000777777777777770F700000007777
        0F777777777770000000777000F7777770F770000000777000F777770F777000
        00007777000F77700F777000000077777000F700F7777000000077777700000F
        7777700000007777777000F777777000000077777700000F7777700000007777
        7000F70F7777700000007770000F77700F7770000000770000F7777700F77000
        00007700F7777777700F70000000777777777777777770000000777777777777
        777770000000}
      OnClick = btnDeleteClick
    end
  end
  object pnlParts: TJvCaptionPanel
    Left = 0
    Top = 39
    Width = 1290
    Height = 633
    Align = alClient
    Buttons = []
    Caption = 'Doors & Drawer Faces'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object cxPageControl1: TcxPageControl
      Left = 1
      Top = 24
      Width = 1282
      Height = 602
      Align = alClient
      TabOrder = 0
      Properties.ActivePage = tsDoors
      Properties.CustomButtons.Buttons = <>
      ClientRectBottom = 598
      ClientRectLeft = 4
      ClientRectRight = 1278
      ClientRectTop = 24
      object tsDoors: TcxTabSheet
        Caption = 'Doors'
        ImageIndex = 0
        object cxGrid1: TcxGrid
          Left = 0
          Top = 0
          Width = 1274
          Height = 574
          Align = alClient
          TabOrder = 0
          object gvDoors: TcxGridDBTableView
            Navigator.Buttons.CustomButtons = <>
            ScrollbarAnnotations.CustomAnnotations = <>
            DataController.DataSource = dmMain.dsPartsList
            DataController.KeyFieldNames = 'ID'
            DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoSortByDisplayText, dcoFocusTopRowAfterSorting]
            DataController.Summary.DefaultGroupSummaryItems = <
              item
                Format = ',0'
                Kind = skCount
                Position = spFooter
                Column = gvDoorsjobnum
              end
              item
                Format = ',0'
                Kind = skSum
                Position = spFooter
                Column = gvDoorsqty
              end>
            DataController.Summary.FooterSummaryItems = <
              item
                Kind = skCount
                Column = gvDoorsjobnum
              end>
            DataController.Summary.SummaryGroups = <>
            OptionsData.Appending = True
            OptionsData.Inserting = False
            OptionsView.CellAutoHeight = True
            OptionsView.GroupByBox = False
            OptionsView.GroupFooters = gfAlwaysVisible
            OptionsView.HeaderAutoHeight = True
            OptionsView.Indicator = True
            Styles.ContentOdd = dmMain.styOdd
            Styles.Header = dmMain.styHeader
            object gvDoorsID: TcxGridDBColumn
              DataBinding.FieldName = 'ID'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.ReadOnly = True
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 50
            end
            object gvDoorsjobnum: TcxGridDBColumn
              Caption = 'Job #'
              DataBinding.FieldName = 'jobnum'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.ReadOnly = True
              FooterAlignmentHorz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 65
            end
            object gvDoorsdescription: TcxGridDBColumn
              Caption = 'Type'
              DataBinding.FieldName = 'piece'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.ReadOnly = True
              HeaderAlignmentHorz = taCenter
              SortIndex = 0
              SortOrder = soAscending
              Width = 75
            end
            object gvDoorsqty: TcxGridDBColumn
              Caption = 'Qty'
              DataBinding.FieldName = 'qty'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.ReadOnly = True
              HeaderAlignmentHorz = taCenter
              Width = 40
            end
            object gvDoorsdoorstyle: TcxGridDBColumn
              Caption = 'Description'
              DataBinding.FieldName = 'description'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.ReadOnly = True
              HeaderAlignmentHorz = taCenter
              Width = 180
            end
            object gvDoorswidth: TcxGridDBColumn
              Caption = 'Width'
              DataBinding.FieldName = 'width'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.ReadOnly = False
              HeaderAlignmentHorz = taCenter
              SortIndex = 2
              SortOrder = soAscending
              Width = 100
            end
            object gvDoorslength: TcxGridDBColumn
              Caption = 'Length'
              DataBinding.FieldName = 'length'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.ReadOnly = False
              HeaderAlignmentHorz = taCenter
              SortIndex = 1
              SortOrder = soAscending
              Width = 100
            end
            object gvDoorsroomcab: TcxGridDBColumn
              Caption = 'Room-Cab'
              DataBinding.FieldName = 'roomcab'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.ReadOnly = True
              HeaderAlignmentHorz = taCenter
              Width = 78
            end
            object gvDoorssection: TcxGridDBColumn
              Caption = 'Section'
              DataBinding.FieldName = 'section'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.ReadOnly = False
              HeaderAlignmentHorz = taCenter
              Width = 64
            end
            object gvDoorsfinish: TcxGridDBColumn
              Caption = 'Finish'
              DataBinding.FieldName = 'finish'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.ReadOnly = False
              HeaderAlignmentHorz = taCenter
              Width = 120
            end
            object gvDoorsmaterial: TcxGridDBColumn
              Caption = 'Material'
              DataBinding.FieldName = 'material'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.ReadOnly = True
              HeaderAlignmentHorz = taCenter
              Width = 180
            end
            object gvDoorshinge_location: TcxGridDBColumn
              Caption = 'Hinge Direction'
              DataBinding.FieldName = 'hingelocation'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.ReadOnly = False
              OnGetDisplayText = gvDoorshinge_locationGetDisplayText
              HeaderAlignmentHorz = taCenter
              Width = 70
            end
            object gvDoorshinge_type: TcxGridDBColumn
              Caption = 'Hinge Type'
              DataBinding.FieldName = 'hingetype'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.ReadOnly = False
              HeaderAlignmentHorz = taCenter
              Width = 180
            end
            object gvDoorstopbore: TcxGridDBColumn
              Caption = 'Top Bore'
              DataBinding.FieldName = 'topbore'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 3
              Properties.DisplayFormat = ',0.000;(,0.000)'
              HeaderAlignmentHorz = taCenter
              Width = 75
            end
            object gvDoorsbottombore: TcxGridDBColumn
              Caption = 'Bottom Bore'
              DataBinding.FieldName = 'bottombore'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 3
              Properties.DisplayFormat = ',0.000;(,0.000)'
              HeaderAlignmentHorz = taCenter
              Width = 75
            end
            object gvDoorskeyid: TcxGridDBColumn
              Caption = 'Unique ID'
              DataBinding.FieldName = 'keyid'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.ReadOnly = True
              HeaderAlignmentHorz = taCenter
              Width = 57
            end
            object gvDoorsmachining: TcxGridDBColumn
              Caption = 'Machining'
              DataBinding.FieldName = 'machining'
              DataBinding.IsNullValueType = True
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 150
            end
            object gvDoorssendto: TcxGridDBColumn
              Caption = 'Send To'
              DataBinding.FieldName = 'sendto'
              DataBinding.IsNullValueType = True
              HeaderAlignmentHorz = taCenter
              Width = 150
            end
            object gvDoorsusermessage: TcxGridDBColumn
              Caption = 'User Message'
              DataBinding.FieldName = 'usermessage'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 150
            end
            object gvDoorscomment: TcxGridDBColumn
              Caption = 'Comment'
              DataBinding.FieldName = 'comment'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 150
            end
            object gvDoorsuserdefined3: TcxGridDBColumn
              Caption = 'User Defined 3'
              DataBinding.FieldName = 'userdefined3'
              DataBinding.IsNullValueType = True
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 150
            end
          end
          object cxGrid1Level1: TcxGridLevel
            GridView = gvDoors
          end
        end
      end
      object tsParser: TcxTabSheet
        Caption = 'Parser'
        ImageIndex = 1
        ExplicitLeft = 0
        ExplicitTop = 0
        ExplicitWidth = 0
        ExplicitHeight = 0
        object cxGrid2: TcxGrid
          Left = 0
          Top = 0
          Width = 1274
          Height = 574
          Align = alClient
          TabOrder = 0
          object gvCSVParser: TcxGridDBTableView
            Navigator.Buttons.CustomButtons = <>
            FilterBox.Visible = fvAlways
            ScrollbarAnnotations.CustomAnnotations = <>
            DataController.DataSource = dsCSVFile
            DataController.Summary.DefaultGroupSummaryItems = <>
            DataController.Summary.FooterSummaryItems = <
              item
                Kind = skCount
                Column = gvCSVParserColumn1
              end>
            DataController.Summary.SummaryGroups = <>
            OptionsCustomize.ColumnGrouping = False
            OptionsCustomize.ColumnHidingOnGrouping = False
            OptionsCustomize.ColumnHorzSizing = False
            OptionsCustomize.ColumnMoving = False
            OptionsCustomize.ColumnsQuickCustomizationShowCommands = False
            OptionsView.Footer = True
            OptionsView.GroupByBox = False
            object gvCSVParserColumn1: TcxGridDBColumn
              DataBinding.FieldName = 'COL1'
              DataBinding.IsNullValueType = True
              Width = 170
            end
            object gvCSVParserColumn2: TcxGridDBColumn
              DataBinding.FieldName = 'COL2'
              DataBinding.IsNullValueType = True
              Width = 117
            end
            object gvCSVParserColumn3: TcxGridDBColumn
              DataBinding.FieldName = 'COL3'
              DataBinding.IsNullValueType = True
              Width = 85
            end
            object gvCSVParserColumn4: TcxGridDBColumn
              DataBinding.FieldName = 'COL4'
              DataBinding.IsNullValueType = True
              Width = 85
            end
            object gvCSVParserColumn5: TcxGridDBColumn
              DataBinding.FieldName = 'COL5'
              DataBinding.IsNullValueType = True
              Width = 85
            end
            object gvCSVParserColumn6: TcxGridDBColumn
              DataBinding.FieldName = 'COL6'
              DataBinding.IsNullValueType = True
              Width = 85
            end
            object gvCSVParserColumn7: TcxGridDBColumn
              DataBinding.FieldName = 'COL7'
              DataBinding.IsNullValueType = True
              Width = 85
            end
            object gvCSVParserColumn8: TcxGridDBColumn
              DataBinding.FieldName = 'COL8'
              DataBinding.IsNullValueType = True
              Width = 85
            end
            object gvCSVParserColumn9: TcxGridDBColumn
              DataBinding.FieldName = 'COL9'
              DataBinding.IsNullValueType = True
              Width = 175
            end
            object gvCSVParserColumn10: TcxGridDBColumn
              DataBinding.FieldName = 'COL10'
              DataBinding.IsNullValueType = True
              Width = 150
            end
            object gvCSVParserColumn11: TcxGridDBColumn
              DataBinding.FieldName = 'COL31'
              DataBinding.IsNullValueType = True
              Width = 95
            end
          end
          object cxGrid2Level1: TcxGridLevel
            GridView = gvCSVParser
          end
        end
      end
    end
  end
  object SaveDialog1: TSaveDialog
    InitialDir = '\\Pct-fs1\door measuring\Doors and Drawer Faces'
    Left = 116
    Top = 140
  end
  object dsCSVFile: TDataSource
    DataSet = datCSV
    Left = 336
    Top = 279
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    ScrollbarMode = sbmClassic
    Left = 112
    Top = 207
  end
  object datCSV: TdxMemData
    Indexes = <>
    SortOptions = []
    Left = 264
    Top = 279
  end
end

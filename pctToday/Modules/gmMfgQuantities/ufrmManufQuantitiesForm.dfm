inherited frmManufQuantitiesForm: TfrmManufQuantitiesForm
  Left = 2081
  Top = 218
  Caption = 'Manufacturing Quantities Data Entry Form'
  ClientHeight = 656
  ClientWidth = 1016
  ExplicitWidth = 1034
  ExplicitHeight = 696
  PixelsPerInch = 96
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 637
    Width = 1016
    ExplicitTop = 637
    ExplicitWidth = 1016
  end
  object ToolBar1: TToolBar [1]
    Left = 0
    Top = 0
    Width = 1016
    Height = 39
    ButtonHeight = 39
    ButtonWidth = 39
    Caption = 'ToolBar1'
    Images = dmManufQuantities.imgList
    TabOrder = 1
    object ToolButton1: TToolButton
      Left = 0
      Top = 0
      Width = 8
      Caption = 'ToolButton1'
      Style = tbsSeparator
    end
    object btnPost: TToolButton
      Left = 8
      Top = 0
      Caption = 'btnPost'
      ImageIndex = 11
      OnClick = btnPostClick
    end
    object btnCancel: TToolButton
      Left = 47
      Top = 0
      Caption = 'btnCancel'
      ImageIndex = 12
    end
    object ToolButton4: TToolButton
      Left = 86
      Top = 0
      Width = 8
      Caption = 'ToolButton4'
      ImageIndex = 1
      Style = tbsSeparator
    end
    object ToolButton2: TToolButton
      Left = 94
      Top = 0
      Caption = 'ToolButton2'
      ImageIndex = 3
    end
  end
  object JvCaptionPanel1: TJvCaptionPanel [2]
    Left = 0
    Top = 39
    Width = 479
    Height = 148
    Align = alCustom
    Buttons = []
    Caption = 'Job Information'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    TabOrder = 2
    object lblFinalDate: TLabel
      Left = 257
      Top = 32
      Width = 67
      Height = 13
      Caption = 'Finalized Date'
    end
    object lblFinalAmount: TLabel
      Left = 243
      Top = 57
      Width = 81
      Height = 13
      Caption = 'Finalized Amount'
    end
    object lblFinalLF: TLabel
      Left = 269
      Top = 82
      Width = 55
      Height = 13
      Caption = 'Finalized LF'
    end
    object Label1: TLabel
      Left = 253
      Top = 109
      Width = 71
      Height = 13
      Caption = 'Mfg Start Date'
    end
    object lblJobnum: TcxLabel
      Left = 45
      Top = 29
      Caption = 'Job #'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edJobnum: TcxDBTextEdit
      Left = 83
      Top = 28
      DataBinding.DataField = 'JobNum'
      DataBinding.DataSource = dmManufQuantities.dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Style.BorderColor = clWindowFrame
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clWindow
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clWindowText
      Style.TransparentBorder = True
      TabOrder = 1
      Width = 55
    end
    object lblPart: TcxLabel
      Left = 158
      Top = 29
      Caption = 'Part'
    end
    object lblContractor: TcxLabel
      Left = 21
      Top = 55
      Caption = 'Contractor'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edContractor: TcxDBTextEdit
      Left = 83
      Top = 54
      TabStop = False
      DataBinding.DataField = 'Contractor'
      DataBinding.DataSource = dmManufQuantities.dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      TabOrder = 4
      Width = 140
    end
    object lblJobName: TcxLabel
      Left = 26
      Top = 81
      Caption = 'Job Name'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edJobName: TcxDBTextEdit
      Left = 83
      Top = 80
      TabStop = False
      DataBinding.DataField = 'Job_Name'
      DataBinding.DataSource = dmManufQuantities.dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      TabOrder = 6
      Width = 140
    end
    object edFinalizedDate: TcxDBDateEdit
      Left = 330
      Top = 28
      TabStop = False
      DataBinding.DataField = 'Finalized_Sales'
      DataBinding.DataSource = dmManufQuantities.dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taLeftJustify
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      TabOrder = 7
      Width = 80
    end
    object edFinalizedAmount: TcxDBCurrencyEdit
      Left = 330
      Top = 54
      TabStop = False
      DataBinding.DataField = 'Finalized_Sales_Amount'
      DataBinding.DataSource = dmManufQuantities.dsJobInfo
      Enabled = False
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = '$,0;($,0)'
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      TabOrder = 8
      Width = 80
    end
    object lblJobLocation: TcxLabel
      Left = 10
      Top = 107
      Caption = 'Job  Location'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edJobLocation: TcxDBTextEdit
      Left = 83
      Top = 106
      TabStop = False
      DataBinding.DataField = 'Job_Location'
      DataBinding.DataSource = dmManufQuantities.dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      TabOrder = 10
      Width = 140
    end
    object edFinalizedLF: TcxDBTextEdit
      Left = 330
      Top = 80
      TabStop = False
      DataBinding.DataField = 'LF_Size_Final'
      DataBinding.DataSource = dmManufQuantities.dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taLeftJustify
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      TabOrder = 11
      Width = 80
    end
    object edPart: TcxDBTextEdit
      Left = 188
      Top = 28
      DataBinding.DataField = 'Part'
      DataBinding.DataSource = dmManufQuantities.dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Style.BorderColor = clWindowFrame
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clWindow
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clWindowText
      Style.TransparentBorder = True
      TabOrder = 12
      Width = 35
    end
    object edMfgStartDate: TcxDBDateEdit
      Left = 330
      Top = 105
      TabStop = False
      DataBinding.DataField = 'Mfg_Start'
      DataBinding.DataSource = dmManufQuantities.dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taLeftJustify
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      TabOrder = 13
      Width = 80
    end
  end
  object JvCaptionPanel2: TJvCaptionPanel [3]
    Left = 0
    Top = 187
    Width = 1016
    Height = 237
    Align = alBottom
    Buttons = []
    Caption = 'Job Quantities'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    TabOrder = 3
    ExplicitTop = 226
    ExplicitWidth = 1060
    object cxGrid1: TcxGrid
      Left = 1
      Top = 20
      Width = 1008
      Height = 210
      Align = alClient
      TabOrder = 0
      ExplicitLeft = 0
      ExplicitWidth = 1052
      ExplicitHeight = 874
      object gvJobQuantities: TcxGridDBTableView
        OnKeyDown = gvJobQuantitiesKeyDown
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
        OnCanFocusRecord = gvJobQuantitiesCanFocusRecord
        OnEditing = gvJobQuantitiesEditing
        OnEditKeyDown = gvJobQuantitiesEditKeyDown
        DataController.DataSource = dmManufQuantities.dsManufFinishQuantities
        DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0;(,0)'
            Kind = skSum
            Column = gvJobQuantitiesCustom_LF
          end
          item
            Format = ',0;(,0)'
            Kind = skSum
            Column = gvJobQuantitiesProduction_LF
          end
          item
            Format = ',0;(,0)'
            Kind = skSum
            Column = gvJobQuantitiesRaisedPanels
          end
          item
            Format = ',0;(,0)'
            Kind = skSum
            Column = gvJobQuantitiesSheetCount
          end
          item
            Format = ',0;(,0)'
            Kind = skSum
            Column = gvJobQuantitiesDrawerBoxes
          end
          item
            Format = ',0;(,0)'
            Kind = skSum
            Column = gvJobQuantitiesFaceFrames
          end
          item
            Format = ',0;(,0)'
            Kind = skSum
            Column = gvJobQuantitiesBeadedOpenings
          end
          item
            Format = ',0;(,0)'
            Kind = skSum
            Column = gvJobQuantitiesFluting
          end
          item
            Format = ',0;(,0)'
            Kind = skSum
            Column = gvJobQuantitiesQuarterPanels
          end
          item
            Format = ',0;(,0)'
            Kind = skSum
            Column = gvJobQuantitiesShakerPanel
          end
          item
            Format = ',0;(,0)'
            Kind = skSum
            Column = gvJobQuantitiesCorbels
          end
          item
            Format = ',0;(,0)'
            Kind = skSum
            Column = gvJobQuantitiesDoors
          end
          item
            Format = ',0;(,0)'
            Kind = skSum
            Column = gvJobQuantitiesDrawerFaces
          end
          item
            Format = ',0;(,0)'
            Kind = skSum
            Column = gvJobQuantitiesPullOutShelves
          end
          item
            Format = ',0;(,0)'
            Kind = skSum
            Column = gvJobQuantitiesShelves
          end
          item
            Format = ',0;(,0)'
            Kind = skSum
            Column = gvJobQuantitiesDadoDrawerBoxes
          end
          item
            Format = ',0;(,0)'
            Kind = skSum
            Column = gvJobQuantitiesDovetailDrawers
          end
          item
            Format = ',0;(,0)'
            Kind = skSum
            Column = gvJobQuantitiesMoldings
          end
          item
            Format = ',0;(,0)'
            Kind = skSum
            Column = gvJobQuantitiesNum_of_Cabs
          end
          item
            Kind = skCount
            Column = gvJobQuantitiesManuf_Part
          end>
        DataController.Summary.SummaryGroups = <>
        DataController.OnDataChanged = gvJobQuantitiesDataControllerDataChanged
        Filtering.ColumnFilteredItemsList = True
        NewItemRow.Visible = True
        OptionsBehavior.GoToNextCellOnEnter = True
        OptionsBehavior.IncSearch = True
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        OptionsView.Indicator = True
        Styles.Header = dmManufQuantities.cxStyle1
        OnColumnHeaderClick = gvJobQuantitiesColumnHeaderClick
        object gvJobQuantitiesManuf_Finish_ID: TcxGridDBColumn
          DataBinding.FieldName = 'Manuf_Finish_ID'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Styles.Header = dmManufQuantities.cxStyle1
          VisibleForCustomization = False
        end
        object gvJobQuantitiesJobID: TcxGridDBColumn
          DataBinding.FieldName = 'JobID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Styles.Header = dmManufQuantities.cxStyle1
          VisibleForCustomization = False
        end
        object gvJobQuantitiesManuf_Part: TcxGridDBColumn
          Caption = 'Mfg Part'
          DataBinding.FieldName = 'Manuf_Part'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.Header = dmManufQuantities.cxStyle1
          Width = 30
        end
        object gvJobQuantitiesWood_Type: TcxGridDBColumn
          Caption = 'Wood Type'
          DataBinding.FieldName = 'Wood_Type'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DropDownWidth = 150
          Properties.KeyFieldNames = 'Wood_type'
          Properties.ListColumns = <
            item
              FieldName = 'Wood_type'
            end>
          Properties.ListSource = dmManufQuantities.dsWoodLookup
          HeaderAlignmentHorz = taCenter
          Styles.Header = dmManufQuantities.cxStyle1
          Width = 65
        end
        object gvJobQuantitiesFinish_Type: TcxGridDBColumn
          Caption = 'Finish Type'
          DataBinding.FieldName = 'Finish_Type'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.DropDownWidth = 150
          Properties.KeyFieldNames = 'Finish_Type'
          Properties.ListColumns = <
            item
              FieldName = 'Finish_Type'
            end>
          Properties.ListSource = dmManufQuantities.dsFinishTypeLookup
          HeaderAlignmentHorz = taCenter
          Styles.Header = dmManufQuantities.cxStyle1
          Width = 70
        end
        object gvJobQuantitiesFinish_Color: TcxGridDBColumn
          Caption = 'Finish Color'
          DataBinding.FieldName = 'Finish_Color'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DropDownWidth = 150
          Properties.KeyFieldNames = 'Finish_Color'
          Properties.ListColumns = <
            item
              FieldName = 'Finish_Color'
            end>
          Properties.ListSource = dmManufQuantities.dsFinishColorLookup
          HeaderAlignmentHorz = taCenter
          Styles.Header = dmManufQuantities.cxStyle1
          Width = 70
        end
        object gvJobQuantitiesCustom_LF: TcxGridDBColumn
          Caption = 'Custom LF'
          DataBinding.FieldName = 'Custom_LF'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.Header = dmManufQuantities.cxStyle1
          Width = 38
        end
        object gvJobQuantitiesProduction_LF: TcxGridDBColumn
          Caption = 'Production LF'
          DataBinding.FieldName = 'Production_LF'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.Header = dmManufQuantities.cxStyle1
          Width = 48
        end
        object gvJobQuantitiesTotal_LF: TcxGridDBColumn
          DataBinding.FieldName = 'Total_LF'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Styles.Header = dmManufQuantities.cxStyle1
          Width = 50
        end
        object gvJobQuantitiesRaisedPanels: TcxGridDBColumn
          Caption = 'Raised Panels'
          DataBinding.FieldName = 'RaisedPanels'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.Header = dmManufQuantities.cxStyle1
          Width = 38
        end
        object gvJobQuantitiesSheetCount: TcxGridDBColumn
          Caption = 'Sheet Count'
          DataBinding.FieldName = 'SheetCount'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.Header = dmManufQuantities.cxStyle1
          Width = 37
        end
        object gvJobQuantitiesDrawerBoxes: TcxGridDBColumn
          Caption = 'Total Drawer Boxes'
          DataBinding.FieldName = 'DrawerBoxes'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.Header = dmManufQuantities.cxStyle1
          Width = 40
        end
        object gvJobQuantitiesFaceFrames: TcxGridDBColumn
          Caption = 'Face Frames'
          DataBinding.FieldName = 'FaceFrames'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.Header = dmManufQuantities.cxStyle1
          Width = 38
        end
        object gvJobQuantitiesBeadedOpenings: TcxGridDBColumn
          Caption = 'Beaded Openings'
          DataBinding.FieldName = 'BeadedOpenings'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.Header = dmManufQuantities.cxStyle1
          Width = 44
        end
        object gvJobQuantitiesFluting: TcxGridDBColumn
          DataBinding.FieldName = 'Fluting'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.Header = dmManufQuantities.cxStyle1
          Width = 38
        end
        object gvJobQuantitiesQuarterPanels: TcxGridDBColumn
          Caption = '1/4" Panels'
          DataBinding.FieldName = 'QuarterPanels'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.Header = dmManufQuantities.cxStyle1
          Width = 38
        end
        object gvJobQuantitiesShakerPanel: TcxGridDBColumn
          Caption = 'Shaker Panels'
          DataBinding.FieldName = 'ShakerPanel'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.Header = dmManufQuantities.cxStyle1
          Width = 38
        end
        object gvJobQuantitiesAppliedPanels: TcxGridDBColumn
          Caption = 'Applied Panels'
          DataBinding.FieldName = 'AppliedPanels'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Styles.Header = dmManufQuantities.cxStyle1
          Width = 45
        end
        object gvJobQuantitiesCorbels: TcxGridDBColumn
          DataBinding.FieldName = 'Corbels'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.Header = dmManufQuantities.cxStyle1
          Width = 36
        end
        object gvJobQuantitiesDoors: TcxGridDBColumn
          DataBinding.FieldName = 'Doors'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.Header = dmManufQuantities.cxStyle1
          Width = 35
        end
        object gvJobQuantitiesDrawerFaces: TcxGridDBColumn
          Caption = 'Drawer Faces'
          DataBinding.FieldName = 'DrawerFaces'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.Header = dmManufQuantities.cxStyle1
          Width = 37
        end
        object gvJobQuantitiesPullOutShelves: TcxGridDBColumn
          Caption = 'Pull-Out Shelves'
          DataBinding.FieldName = 'PullOutShelves'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.Header = dmManufQuantities.cxStyle1
          Width = 40
        end
        object gvJobQuantitiesShelves: TcxGridDBColumn
          DataBinding.FieldName = 'Shelves'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.Header = dmManufQuantities.cxStyle1
          Width = 38
        end
        object gvJobQuantitiesTotalCustomHrs: TcxGridDBColumn
          DataBinding.FieldName = 'TotalCustomHrs'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Styles.Header = dmManufQuantities.cxStyle1
          Width = 50
        end
        object gvJobQuantitiesMoldings: TcxGridDBColumn
          DataBinding.FieldName = 'Moldings'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 42
        end
        object gvJobQuantitiesDadoDrawerBoxes: TcxGridDBColumn
          Caption = 'Dado Drawer Boxes'
          DataBinding.FieldName = 'DadoDrawerBoxes'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.Header = dmManufQuantities.cxStyle1
          Width = 40
        end
        object gvJobQuantitiesDovetailDrawers: TcxGridDBColumn
          Caption = 'Dovetail Drawers'
          DataBinding.FieldName = 'DovetailDrawers'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.Header = dmManufQuantities.cxStyle1
          Width = 42
        end
        object gvJobQuantitiesNonDovetailDrawers: TcxGridDBColumn
          Caption = 'Non Dovetail Drawers'
          DataBinding.FieldName = 'NonDovetailDrawers'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Styles.Header = dmManufQuantities.cxStyle1
          Width = 50
        end
        object gvJobQuantitiesDoorAndDrawerFaces: TcxGridDBColumn
          DataBinding.FieldName = 'DoorAndDrawerFaces'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Styles.Header = dmManufQuantities.cxStyle1
          Width = 50
        end
        object gvJobQuantitiesDoorAndShelves: TcxGridDBColumn
          DataBinding.FieldName = 'DoorAndShelves'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Styles.Header = dmManufQuantities.cxStyle1
          Width = 50
        end
        object gvJobQuantitiesNum_of_Cabs: TcxGridDBColumn
          Caption = '# of Cabs'
          DataBinding.FieldName = 'Num_of_Cabs'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 33
        end
      end
      object cxGrid1Level1: TcxGridLevel
        GridView = gvJobQuantities
      end
    end
  end
  object JvCaptionPanel3: TJvCaptionPanel [4]
    Left = 0
    Top = 424
    Width = 1016
    Height = 213
    Align = alBottom
    Buttons = []
    Caption = 'Group Quantities'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    TabOrder = 4
    ExplicitTop = 516
    ExplicitWidth = 1060
    object cxGrid2: TcxGrid
      Left = 1
      Top = 20
      Width = 1008
      Height = 186
      Align = alClient
      TabOrder = 0
      ExplicitWidth = 980
      object gvGroupQuantities: TcxGridDBTableView
        OnKeyDown = gvGroupQuantitiesKeyDown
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
        OnCanFocusRecord = gvGroupQuantitiesCanFocusRecord
        OnEditKeyDown = gvGroupQuantitiesEditKeyDown
        DataController.DataSource = dmManufQuantities.dsManufGroupQuantities
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        Filtering.ColumnFilteredItemsList = True
        NewItemRow.Visible = True
        OptionsBehavior.GoToNextCellOnEnter = True
        OptionsBehavior.IncSearch = True
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        OptionsView.HeaderHeight = 35
        OptionsView.Indicator = True
        Styles.Header = dmManufQuantities.cxStyle1
        OnColumnHeaderClick = gvGroupQuantitiesColumnHeaderClick
        object gvGroupQuantitiesJobID: TcxGridDBColumn
          DataBinding.FieldName = 'JobID'
          Visible = False
          VisibleForCustomization = False
        end
        object gvGroupQuantitiesMfgPart: TcxGridDBColumn
          Caption = 'Mfg Part'
          DataBinding.FieldName = 'Manuf_Finish_ID'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'Manuf_Finish_ID'
          Properties.ListColumns = <
            item
              FieldName = 'Manuf_Part'
            end>
          Properties.ListSource = dmManufQuantities.dsMfgPartLookup
          HeaderAlignmentHorz = taCenter
          Width = 35
        end
        object gvGroupQuantitiesTaskGroup: TcxGridDBColumn
          Caption = 'Task Group'
          DataBinding.FieldName = 'Task_ID'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'LaborID'
          Properties.ListColumns = <
            item
              SortOrder = soAscending
              FieldName = 'Task_Group'
            end>
          Properties.ListSource = dmManufQuantities.dsTaskGroupLookup
          Properties.OnValidate = gvGroupQuantitiesTaskGroupPropertiesValidate
          HeaderAlignmentHorz = taCenter
          Width = 115
        end
        object gvGroupQuantitiesTaskType: TcxGridDBColumn
          Caption = 'Task Type'
          DataBinding.FieldName = 'Task_ID'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'LaborID'
          Properties.ListColumns = <
            item
              FieldName = 'Task_Type'
            end>
          Properties.ListOptions.AnsiSort = True
          Properties.ListSource = dmManufQuantities.dsTaskTypeLookup
          HeaderAlignmentHorz = taCenter
          Width = 170
        end
        object gvGroupQuantitiesTotalQty: TcxGridDBColumn
          DataBinding.FieldName = 'TotalQty'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
        end
        object gvGroupQuantitiesGroup_Comments: TcxGridDBColumn
          Caption = 'Comments'
          DataBinding.FieldName = 'Group_Comments'
          PropertiesClassName = 'TcxMemoProperties'
          HeaderAlignmentHorz = taCenter
          Width = 593
        end
      end
      object cxGrid2Level1: TcxGridLevel
        GridView = gvGroupQuantities
      end
    end
  end
  object JvCaptionPanel4: TJvCaptionPanel [5]
    Left = 480
    Top = 39
    Width = 536
    Height = 148
    Align = alCustom
    Buttons = []
    Caption = 'Job Summary'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    TabOrder = 5
    object cxLabel4: TcxLabel
      Left = 58
      Top = 33
      Caption = 'Total Job Footage'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edTotalLF: TcxDBTextEdit
      Left = 155
      Top = 32
      TabStop = False
      DataBinding.DataField = 'Total_LF'
      DataBinding.DataSource = dmManufQuantities.dsManufFinishQuantities
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      TabOrder = 1
      Width = 80
    end
    object cxLabel5: TcxLabel
      Left = 41
      Top = 59
      Caption = 'Non Dovetail Drawers'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edNonDovetail: TcxDBTextEdit
      Left = 155
      Top = 57
      TabStop = False
      DataBinding.DataField = 'NonDovetailDrawers'
      DataBinding.DataSource = dmManufQuantities.dsManufFinishQuantities
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      TabOrder = 3
      Width = 80
    end
    object cxLabel6: TcxLabel
      Left = 76
      Top = 85
      Caption = 'Applied Panels'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edAppliedPanels: TcxDBTextEdit
      Left = 155
      Top = 84
      TabStop = False
      DataBinding.DataField = 'AppliedPanels'
      DataBinding.DataSource = dmManufQuantities.dsManufFinishQuantities
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      TabOrder = 5
      Width = 80
    end
    object cxLabel1: TcxLabel
      Left = 20
      Top = 112
      Caption = 'Doors, Drawers && Pullouts'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edDDP: TcxDBTextEdit
      Left = 155
      Top = 111
      TabStop = False
      DataBinding.DataField = 'DoorAndDrawerFaces'
      DataBinding.DataSource = dmManufQuantities.dsManufFinishQuantities
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      TabOrder = 7
      Width = 80
    end
    object cxLabel2: TcxLabel
      Left = 329
      Top = 33
      Caption = 'Door && Shelves'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edDoorShelves: TcxDBTextEdit
      Left = 412
      Top = 32
      TabStop = False
      DataBinding.DataField = 'DoorAndShelves'
      DataBinding.DataSource = dmManufQuantities.dsManufFinishQuantities
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      TabOrder = 9
      Width = 80
    end
    object cxLabel3: TcxLabel
      Left = 317
      Top = 59
      Caption = 'Total Finish Hours'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
      Visible = False
    end
    object edFinishTotalHrs: TcxDBTextEdit
      Left = 412
      Top = 57
      TabStop = False
      DataBinding.DataSource = dmMfgQuantities.dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      TabOrder = 11
      Visible = False
      Width = 80
    end
    object cxLabel7: TcxLabel
      Left = 261
      Top = 85
      Caption = 'Total Special Hardware Hours'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
      Visible = False
    end
    object edSHTotalHrs: TcxDBTextEdit
      Left = 412
      Top = 84
      TabStop = False
      DataBinding.DataSource = dmMfgQuantities.dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      TabOrder = 13
      Visible = False
      Width = 80
    end
    object cxLabel8: TcxLabel
      Left = 278
      Top = 112
      Caption = 'Total Custom Items Hours'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
      Visible = False
    end
    object edCustomTotalHrs: TcxDBTextEdit
      Left = 412
      Top = 111
      TabStop = False
      DataBinding.DataSource = dmMfgQuantities.dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      TabOrder = 15
      Visible = False
      Width = 80
    end
  end
end

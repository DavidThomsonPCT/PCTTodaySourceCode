inherited frmEditTaskQty: TfrmEditTaskQty
  Left = 2710
  Top = 21
  Caption = 'Job Edit Form'
  ClientHeight = 915
  ClientWidth = 610
  ExplicitWidth = 628
  ExplicitHeight = 955
  PixelsPerInch = 96
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 896
    Width = 610
    ExplicitTop = 945
    ExplicitWidth = 589
  end
  object ToolBar1: TToolBar [1]
    Left = 0
    Top = 0
    Width = 610
    Height = 39
    ButtonHeight = 38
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
    object cxLabel1: TcxLabel
      Left = 8
      Top = 0
      Align = alClient
      AutoSize = False
      Caption = 'Job #'
      ParentColor = False
      ParentFont = False
      Style.Color = clBtnFace
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -13
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = [fsBold]
      Style.Shadow = False
      Style.TransparentBorder = True
      Style.IsFontAssigned = True
      Properties.Alignment.Horz = taRightJustify
      Properties.Alignment.Vert = taVCenter
      Height = 38
      Width = 55
      AnchorX = 63
      AnchorY = 19
    end
    object lblJobNum: TcxLabel
      Left = 63
      Top = 0
      AutoSize = False
      Caption = '1899'
      ParentColor = False
      ParentFont = False
      Style.Color = clBtnFace
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -13
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = []
      Style.Shadow = False
      Style.TransparentBorder = True
      Style.IsFontAssigned = True
      Properties.Alignment.Horz = taCenter
      Properties.Alignment.Vert = taVCenter
      Height = 38
      Width = 78
      AnchorX = 102
      AnchorY = 19
    end
    object ToolButton2: TToolButton
      Left = 141
      Top = 0
      Width = 8
      Caption = 'ToolButton2'
      ImageIndex = 0
      Style = tbsSeparator
    end
    object btnPost: TToolButton
      Left = 149
      Top = 0
      Caption = 'btnPost'
      Enabled = False
      ImageIndex = 11
      OnClick = btnPostClick
    end
    object btnCancel: TToolButton
      Left = 188
      Top = 0
      Caption = 'btnCancel'
      Enabled = False
      ImageIndex = 12
      OnClick = btnCancelClick
    end
    object ToolButton4: TToolButton
      Left = 227
      Top = 0
      Width = 8
      Caption = 'ToolButton4'
      ImageIndex = 1
      Style = tbsSeparator
    end
    object cxLabel2: TcxLabel
      Left = 235
      Top = 0
      AutoSize = False
      Caption = 'Closed by Mfg  '
      ParentColor = False
      ParentFont = False
      Style.Color = clBtnFace
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -11
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = []
      Style.Shadow = False
      Style.TransparentBorder = True
      Style.IsFontAssigned = True
      Properties.Alignment.Horz = taRightJustify
      Properties.Alignment.Vert = taVCenter
      Height = 38
      Width = 90
      AnchorX = 325
      AnchorY = 19
    end
    object cxDBDateEdit1: TcxDBDateEdit
      Left = 325
      Top = 0
      DataBinding.DataField = 'Closed_by_Mfg'
      DataBinding.DataSource = dmManufQuantities.dsJobInfo
      Properties.Alignment.Horz = taCenter
      Properties.OnEditValueChanged = cxDBDateEdit1PropertiesEditValueChanged
      TabOrder = 3
      Width = 80
    end
    object cxLabel3: TcxLabel
      Left = 405
      Top = 0
      AutoSize = False
      Caption = '% Complete of Job  '
      ParentColor = False
      ParentFont = False
      Style.Color = clBtnFace
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -11
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = []
      Style.Shadow = False
      Style.TransparentBorder = True
      Style.IsFontAssigned = True
      Properties.Alignment.Horz = taRightJustify
      Properties.Alignment.Vert = taVCenter
      Height = 38
      Width = 112
      AnchorX = 517
      AnchorY = 19
    end
    object cxDBCurrencyEdit1: TcxDBCurrencyEdit
      Left = 517
      Top = 0
      DataBinding.DataField = 'Percent_Complete_of_Job'
      DataBinding.DataSource = dmManufQuantities.dsJobInfo
      Properties.DisplayFormat = '0.00'
      Properties.OnEditValueChanged = cxDBDateEdit1PropertiesEditValueChanged
      TabOrder = 5
      Width = 58
    end
  end
  object pnltask: TJvCaptionPanel [2]
    Left = 0
    Top = 39
    Width = 610
    Height = 857
    Align = alClient
    Buttons = []
    Caption = 'Task Quantities'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    Locked = True
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    ExplicitHeight = 846
    object cxGrid1: TcxGrid
      Left = 1
      Top = 20
      Width = 602
      Height = 830
      Align = alClient
      TabOrder = 0
      ExplicitHeight = 503
      object gvTaskQty: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        OnEditing = gvTaskQtyEditing
        DataController.DataSource = dmManufQuantities.dsTaskQty
        DataController.KeyFieldNames = 'ManufID'
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Format = ',0.00;(,0.00)'
            Kind = skSum
            Position = spFooter
            Column = gvTaskQtyTotalBaselineHours
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0.00;(,0.00)'
            Kind = skSum
            Column = gvTaskQtyTotalBaselineHours
          end>
        DataController.Summary.SummaryGroups = <>
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsData.Deleting = False
        OptionsData.Inserting = False
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupFooters = gfAlwaysVisible
        OptionsView.HeaderAutoHeight = True
        OptionsView.Indicator = True
        object gvTaskQtyManufID: TcxGridDBColumn
          DataBinding.FieldName = 'ManufID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object gvTaskQtyManuf_Finish_ID: TcxGridDBColumn
          DataBinding.FieldName = 'Manuf_Finish_ID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object gvTaskQtyJobID: TcxGridDBColumn
          DataBinding.FieldName = 'JobID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object gvTaskQtyDepartment: TcxGridDBColumn
          DataBinding.FieldName = 'Department'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          GroupIndex = 0
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object gvTaskQtyTask_Group: TcxGridDBColumn
          Caption = 'Task Group'
          DataBinding.FieldName = 'Task_Group'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 200
        end
        object gvTaskQtyTask_Type: TcxGridDBColumn
          Caption = 'Task Type'
          DataBinding.FieldName = 'Task_Type'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object gvTaskQtyTotalQty: TcxGridDBColumn
          Caption = 'Total Qty'
          DataBinding.FieldName = 'TotalQty'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 60
        end
        object gvTaskQtyCompletedQty: TcxGridDBColumn
          Caption = 'Completed Qty'
          DataBinding.FieldName = 'CompletedQty'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 60
        end
        object gvTaskQtyPercentComplete: TcxGridDBColumn
          Caption = 'Percent Complete'
          DataBinding.FieldName = 'PercentComplete'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 60
        end
        object gvTaskQtyTotalBaselineHours: TcxGridDBColumn
          Caption = 'Total Baseline Hours'
          DataBinding.FieldName = 'TotalBaselineHours'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.00;(,0.00)'
          OnGetDisplayText = gvTaskQtyTotalBaselineHoursGetDisplayText
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object gvTaskQtyBaseline_UnitsPerHour: TcxGridDBColumn
          DataBinding.FieldName = 'Baseline_UnitsPerHour'
          Visible = False
        end
      end
      object cxGrid1Level1: TcxGridLevel
        GridView = gvTaskQty
      end
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 590
    Top = 216
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 622
    Top = 216
  end
  inherited tmrCheckUpdate: TTimer
    Left = 558
    Top = 216
  end
end

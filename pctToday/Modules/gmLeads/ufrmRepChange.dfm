inherited frmRepChange: TfrmRepChange
  Left = 1003
  Top = 365
  Caption = 'Assigned Salesperson'
  ClientHeight = 121
  ClientWidth = 436
  Color = clBtnFace
  ExplicitWidth = 454
  ExplicitHeight = 161
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel [0]
    Left = 8
    Top = 67
    Width = 104
    Height = 13
    Caption = 'Assigned Salesperson'
  end
  object Label2: TLabel [1]
    Left = 242
    Top = 67
    Width = 82
    Height = 13
    Caption = 'New Salesperson'
  end
  inherited pctSecureStatusBar: TStatusBar
    Top = 102
    Width = 436
    ExplicitTop = 103
    ExplicitWidth = 276
  end
  object ToolBar1: TToolBar [3]
    Left = 0
    Top = 0
    Width = 436
    Height = 39
    ButtonHeight = 39
    ButtonWidth = 39
    Caption = 'ToolBar1'
    Images = dmLeads.imgLstNavButtons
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
      ImageIndex = 19
      OnClick = btnPostClick
    end
    object btnCancel: TToolButton
      Left = 47
      Top = 0
      Caption = 'btnCancel'
      ImageIndex = 18
      OnClick = btnCancelClick
    end
    object ToolButton4: TToolButton
      Left = 86
      Top = 0
      Width = 8
      Caption = 'ToolButton4'
      ImageIndex = 1
      Style = tbsSeparator
    end
  end
  object edSalesInitial: TcxDBComboBox [4]
    Left = 118
    Top = 64
    BeepOnEnter = False
    DataBinding.DataField = 'Sales_Initial'
    DataBinding.DataSource = dmLeads.dsDateChange
    Enabled = False
    ParentFont = False
    ParentShowHint = False
    Properties.DropDownListStyle = lsEditFixedList
    Properties.Sorted = True
    ShowHint = True
    Style.Color = clWhite
    Style.StyleController = dmJobDataEntry.cxNormalEditStyle
    TabOrder = 2
    OnEnter = edSalesInitialEnter
    Width = 89
  end
  object edNewSalesInitial: TcxDBComboBox [5]
    Left = 330
    Top = 64
    BeepOnEnter = False
    DataBinding.DataField = 'New_Sales_Initial'
    DataBinding.DataSource = dmLeads.dsDateChange
    ParentFont = False
    ParentShowHint = False
    Properties.DropDownListStyle = lsEditFixedList
    Properties.Sorted = True
    ShowHint = True
    Style.Color = clWhite
    Style.StyleController = dmJobDataEntry.cxNormalEditStyle
    TabOrder = 3
    OnEnter = edNewSalesInitialEnter
    Width = 89
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 188
    Top = 6
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 220
    Top = 6
  end
  inherited tmrCheckUpdate: TTimer
    Left = 156
    Top = 6
  end
end

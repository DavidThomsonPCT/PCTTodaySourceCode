object frmCounterTopBid: TfrmCounterTopBid
  Left = 0
  Top = 0
  BorderStyle = bsToolWindow
  Caption = 'Solid Surface Bid'
  ClientHeight = 255
  ClientWidth = 336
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
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 336
    Height = 41
    Align = alTop
    TabOrder = 0
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 94
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 39
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmLeads.imgLstNavButtons
      TabOrder = 0
      object btnPost: TToolButton
        Left = 0
        Top = 0
        Action = acSave
      end
      object ToolButton1: TToolButton
        Left = 39
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        Style = tbsSeparator
      end
      object btnCancel: TToolButton
        Left = 47
        Top = 0
        Action = acCancel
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
  end
  object pnlCounterTop: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 336
    Height = 214
    Align = alClient
    Buttons = []
    Caption = 'Solid Surface Bid'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    Locked = True
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object Label19: TLabel
      Left = 20
      Top = 29
      Width = 77
      Height = 13
      Alignment = taRightJustify
      Caption = 'Solid Surface Bid'
    end
    object Label20: TLabel
      Left = 48
      Top = 88
      Width = 50
      Height = 13
      Alignment = taRightJustify
      Caption = 'Comments'
      WordWrap = True
    end
    object Label21: TLabel
      Left = 21
      Top = 53
      Width = 77
      Height = 26
      Alignment = taRightJustify
      Caption = 'Reason for No Counter Top Bid'
      WordWrap = True
    end
    object cbRequestCounterTopBid: TcxDBImageComboBox
      Left = 104
      Top = 25
      DataBinding.DataField = 'RequestCounterTopBid'
      DataBinding.DataSource = dsCounterTop
      Properties.Alignment.Horz = taCenter
      Properties.Items = <
        item
          ImageIndex = 0
        end
        item
          Description = 'Yes'
          ImageIndex = 0
          Value = True
        end
        item
          Description = 'No'
          Value = False
        end>
      Properties.OnCloseUp = cbRequestCounterTopBidPropertiesCloseUp
      Style.BorderColor = 11777023
      Style.Color = 11777023
      Style.LookAndFeel.NativeStyle = False
      Style.ButtonStyle = btsDefault
      Style.ButtonTransparency = ebtAlways
      StyleDisabled.Color = clWindowText
      StyleDisabled.LookAndFeel.NativeStyle = False
      StyleFocused.LookAndFeel.NativeStyle = False
      StyleHot.LookAndFeel.NativeStyle = False
      TabOrder = 0
      OnExit = cbRequestCounterTopBidPropertiesCloseUp
      Width = 57
    end
    object mReasonForNoCounterTopBidComments: TcxDBMemo
      Left = 104
      Top = 85
      DataBinding.DataField = 'ReasonForNoCounterTopBid'
      DataBinding.DataSource = dsCounterTop
      TabOrder = 1
      Height = 108
      Width = 202
    end
    object cbReasonForNoCounterTopBid: TcxDBLookupComboBox
      Left = 104
      Top = 53
      DataBinding.DataField = 'NoCounterTopBidReasonID'
      DataBinding.DataSource = dsCounterTop
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'NoCounterTopBidReason'
        end>
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsReason
      Style.BorderColor = 11777023
      Style.Color = 11777023
      StyleDisabled.BorderColor = 11777023
      StyleDisabled.Color = 11777023
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 201
    end
  end
  object alDB: TActionList
    Images = dmLeads.imgLstNavButtons
    OnUpdate = alDBUpdate
    Left = 244
    Top = 84
    object acSave: TAction
      Category = 'DBAction'
      Caption = '&Save'
      Hint = 'Save all changes made'
      ImageIndex = 19
      ShortCut = 16467
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Category = 'DBAction'
      Caption = '&Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 18
      ShortCut = 16474
      OnExecute = acCancelExecute
    end
  end
  object datCounterTop: TADODataSet
    Connection = dmLeads.ConnMPCS
    CursorType = ctStatic
    CommandText = 
      'SELECT'#9#13#10#9'ID'#13#10#9',RequestCounterTopBid'#13#10#9',ReasonForNoCounterTopBid' +
      #13#10#9',NoCounterTopBidReasonID'#13#10'FROM PCJObData'#13#10'WHERE ID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 19
        Size = 19
        Value = Null
      end>
    Left = 48
    Top = 160
  end
  object dsCounterTop: TDataSource
    DataSet = datCounterTop
    Left = 48
    Top = 208
  end
  object qryReason: TADODataSet
    Connection = dmLeads.ConnMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9'ID'#13#10#9',NoCounterTopBidReason'#13#10'FROM NoCounterTopBidReaso' +
      'ns'#13#10'ORDER BY NoCounterTopBidReason'
    Parameters = <>
    Left = 240
    Top = 136
  end
  object dsReason: TDataSource
    DataSet = qryReason
    Left = 240
    Top = 184
  end
end

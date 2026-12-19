object frmSelectProductLineBidsM: TfrmSelectProductLineBidsM
  Left = 0
  Top = 0
  Caption = 'Select Product Line to Bids'
  ClientHeight = 468
  ClientWidth = 731
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poMainFormCenter
  OnClose = FormClose
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object pnlAppliance: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 731
    Height = 85
    Align = alTop
    Buttons = []
    Caption = 'Appliance Bid'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    Locked = True
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object Label19: TLabel
      Left = 40
      Top = 29
      Width = 57
      Height = 13
      Alignment = taRightJustify
      Caption = 'Request Bid'
    end
    object Label20: TLabel
      Left = 304
      Top = 32
      Width = 50
      Height = 13
      Alignment = taRightJustify
      Caption = 'Comments'
      WordWrap = True
    end
    object Label21: TLabel
      Left = 12
      Top = 56
      Width = 86
      Height = 13
      Alignment = taRightJustify
      Caption = 'Reason for No Bid'
      WordWrap = True
    end
    object Label3: TLabel
      Left = 581
      Top = 24
      Width = 68
      Height = 26
      Alignment = taRightJustify
      Caption = 'App Assigned Sales Rep'
      WordWrap = True
    end
    object cbRequestAppBid: TcxDBImageComboBox
      Left = 104
      Top = 25
      DataBinding.DataField = 'RequestApplianceBid'
      DataBinding.DataSource = dsAppliance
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
      Properties.OnChange = cbRequestApplianceBidPropertiesChange
      Style.BorderColor = clWindowFrame
      Style.Color = clWindow
      Style.LookAndFeel.NativeStyle = False
      Style.ButtonStyle = btsDefault
      Style.ButtonTransparency = ebtAlways
      StyleDisabled.Color = clWindowText
      StyleDisabled.LookAndFeel.NativeStyle = False
      StyleFocused.LookAndFeel.NativeStyle = False
      StyleHot.LookAndFeel.NativeStyle = False
      TabOrder = 0
      Width = 57
    end
    object mReasonForNoApplianceBid: TcxDBMemo
      Left = 360
      Top = 29
      DataBinding.DataField = 'ReasonForNoApplianceBid'
      DataBinding.DataSource = dsAppliance
      TabOrder = 1
      Height = 45
      Width = 202
    end
    object cbNoAppBidReasonID: TcxDBLookupComboBox
      Left = 104
      Top = 53
      DataBinding.DataField = 'NoApplianceBidReasonID'
      DataBinding.DataSource = dsAppliance
      Properties.Alignment.Horz = taCenter
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'NoApplianceBidReason'
        end>
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsNoAppBidReasons
      Style.BorderColor = clWindowFrame
      Style.Color = clWindow
      StyleDisabled.BorderColor = clBtnShadow
      StyleDisabled.Color = clWindow
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 201
    end
    object cbSalesRepApp: TcxDBLookupComboBox
      Left = 655
      Top = 29
      DataBinding.DataField = 'SalesRep'
      DataBinding.DataSource = dsAppliance
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.KeyFieldNames = 'SalesRep'
      Properties.ListColumns = <
        item
          FieldName = 'SalesRep'
        end>
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsAppSalesReps
      TabOrder = 3
      Width = 60
    end
  end
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 731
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
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = ButtonImageList
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      object Separator1: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'Separator1'
        Style = tbsSeparator
      end
      object btnSave: TToolButton
        Left = 8
        Top = 0
        Action = acSave
      end
      object btnCancel: TToolButton
        Left = 47
        Top = 0
        Action = acCancel
      end
      object ToolButton1: TToolButton
        Left = 86
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 2
        Style = tbsSeparator
      end
    end
  end
  object pnlSolidSurface: TJvCaptionPanel
    Left = 0
    Top = 126
    Width = 731
    Height = 85
    Align = alTop
    Buttons = []
    Caption = 'Solid Surface Bid'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    Locked = True
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    object Label4: TLabel
      Left = 40
      Top = 29
      Width = 57
      Height = 13
      Alignment = taRightJustify
      Caption = 'Request Bid'
    end
    object Label5: TLabel
      Left = 304
      Top = 32
      Width = 50
      Height = 13
      Alignment = taRightJustify
      Caption = 'Comments'
      WordWrap = True
    end
    object Label6: TLabel
      Left = 12
      Top = 56
      Width = 86
      Height = 13
      Alignment = taRightJustify
      Caption = 'Reason for No Bid'
      WordWrap = True
    end
    object Label1: TLabel
      Left = 568
      Top = 24
      Width = 81
      Height = 52
      Alignment = taRightJustify
      Caption = 'SS Assigned Sales Rep'
      WordWrap = True
    end
    object cbRequestSSBid: TcxDBImageComboBox
      Left = 104
      Top = 25
      DataBinding.DataField = 'RequestCounterTopBid'
      DataBinding.DataSource = dsCounterTop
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
      Properties.OnChange = edtRequestSSBidPropertiesChange
      Style.BorderColor = clWindowFrame
      Style.Color = clWindow
      Style.LookAndFeel.NativeStyle = False
      Style.ButtonStyle = btsDefault
      Style.ButtonTransparency = ebtAlways
      StyleDisabled.Color = clWindowText
      StyleDisabled.LookAndFeel.NativeStyle = False
      StyleFocused.LookAndFeel.NativeStyle = False
      StyleHot.LookAndFeel.NativeStyle = False
      TabOrder = 0
      Width = 57
    end
    object mReasonForNoCounterTopBid: TcxDBMemo
      Left = 360
      Top = 29
      DataBinding.DataField = 'ReasonForNoCounterTopBid'
      DataBinding.DataSource = dsCounterTop
      TabOrder = 1
      Height = 45
      Width = 202
    end
    object cbNoSSBidReasonID: TcxDBLookupComboBox
      Left = 104
      Top = 52
      DataBinding.DataField = 'NoCounterTopBidReasonID'
      DataBinding.DataSource = dsCounterTop
      Properties.Alignment.Horz = taCenter
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'NoCounterTopBidReason'
        end>
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsNoSSBidReasons
      Style.BorderColor = clWindowFrame
      Style.Color = clWindow
      StyleDisabled.BorderColor = clBtnShadow
      StyleDisabled.Color = clWindow
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 201
    end
    object cbSalesRepSS: TcxDBLookupComboBox
      Left = 655
      Top = 29
      DataBinding.DataField = 'SalesRep'
      DataBinding.DataSource = dsCounterTop
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.KeyFieldNames = 'SalesRep'
      Properties.ListColumns = <
        item
          FieldName = 'SalesRep'
        end>
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsSSSalesReps
      TabOrder = 3
      Width = 60
    end
  end
  object pnlDesignService: TJvCaptionPanel
    Left = 0
    Top = 297
    Width = 731
    Height = 85
    Align = alTop
    Buttons = []
    Caption = 'Design Service Bid'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    Locked = True
    OutlookLook = True
    Resizable = False
    TabOrder = 4
    ExplicitTop = 211
    object Label8: TLabel
      Left = 40
      Top = 29
      Width = 57
      Height = 13
      Alignment = taRightJustify
      Caption = 'Request Bid'
    end
    object Label9: TLabel
      Left = 304
      Top = 32
      Width = 50
      Height = 13
      Alignment = taRightJustify
      Caption = 'Comments'
      WordWrap = True
    end
    object Label10: TLabel
      Left = 12
      Top = 56
      Width = 86
      Height = 13
      Alignment = taRightJustify
      Caption = 'Reason for No Bid'
      WordWrap = True
    end
    object Label2: TLabel
      Left = 568
      Top = 24
      Width = 81
      Height = 39
      Alignment = taRightJustify
      Caption = 'DS Assigned Sales Rep'
      WordWrap = True
    end
    object cbRequestDSBid: TcxDBImageComboBox
      Left = 104
      Top = 25
      DataBinding.DataField = 'RequestDesignBid'
      DataBinding.DataSource = dsDesign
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
      Properties.OnChange = edtRequestDSBidPropertiesChange
      Style.BorderColor = clWindowFrame
      Style.Color = clWindow
      Style.LookAndFeel.NativeStyle = False
      Style.ButtonStyle = btsDefault
      Style.ButtonTransparency = ebtAlways
      StyleDisabled.Color = clWindowText
      StyleDisabled.LookAndFeel.NativeStyle = False
      StyleFocused.LookAndFeel.NativeStyle = False
      StyleHot.LookAndFeel.NativeStyle = False
      TabOrder = 0
      Width = 57
    end
    object mReasonForNoDesignBid: TcxDBMemo
      Left = 360
      Top = 31
      DataBinding.DataField = 'ReasonForNoDesignBid'
      DataBinding.DataSource = dsDesign
      TabOrder = 1
      Height = 45
      Width = 202
    end
    object cbNoDSBidReasonID: TcxDBLookupComboBox
      Left = 104
      Top = 53
      DataBinding.DataField = 'NoDesignBidReasonID'
      DataBinding.DataSource = dsDesign
      Properties.Alignment.Horz = taCenter
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'NoDesignBidReason'
        end>
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsNoDSBidReasons
      Style.BorderColor = clWindowFrame
      Style.Color = clWindow
      StyleDisabled.BorderColor = clBtnShadow
      StyleDisabled.Color = clWindow
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 201
    end
    object cbSalesRepDS: TcxDBLookupComboBox
      Left = 655
      Top = 29
      DataBinding.DataField = 'SalesRep'
      DataBinding.DataSource = dsDesign
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.KeyFieldNames = 'SalesRep'
      Properties.ListColumns = <
        item
          FieldName = 'SalesRep'
        end>
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsDSSalesReps
      TabOrder = 3
      Width = 60
    end
  end
  object pnlWindowCovering: TJvCaptionPanel
    Left = 0
    Top = 382
    Width = 731
    Height = 86
    Align = alClient
    Buttons = []
    Caption = 'Window Covering Bid'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    Locked = True
    OutlookLook = True
    Resizable = False
    TabOrder = 5
    ExplicitTop = 296
    ExplicitHeight = 85
    object Label12: TLabel
      Left = 40
      Top = 29
      Width = 57
      Height = 13
      Alignment = taRightJustify
      Caption = 'Request Bid'
    end
    object Label13: TLabel
      Left = 304
      Top = 32
      Width = 50
      Height = 13
      Alignment = taRightJustify
      Caption = 'Comments'
      WordWrap = True
    end
    object Label14: TLabel
      Left = 12
      Top = 56
      Width = 86
      Height = 13
      Alignment = taRightJustify
      Caption = 'Reason for No Bid'
      WordWrap = True
    end
    object Label7: TLabel
      Left = 568
      Top = 24
      Width = 81
      Height = 39
      Alignment = taRightJustify
      Caption = 'WC Assigned Sales Rep'
      WordWrap = True
    end
    object cbRequestWCBid: TcxDBImageComboBox
      Left = 104
      Top = 25
      DataBinding.DataField = 'RequestWindowBid'
      DataBinding.DataSource = dsWindow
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
      Properties.OnChange = edtRequestWCBidPropertiesChange
      Style.BorderColor = clWindowFrame
      Style.Color = clWindow
      Style.LookAndFeel.NativeStyle = False
      Style.ButtonStyle = btsDefault
      Style.ButtonTransparency = ebtAlways
      StyleDisabled.Color = clWindowText
      StyleDisabled.LookAndFeel.NativeStyle = False
      StyleFocused.LookAndFeel.NativeStyle = False
      StyleHot.LookAndFeel.NativeStyle = False
      TabOrder = 0
      Width = 57
    end
    object mReasonForNoWindowBid: TcxDBMemo
      Left = 360
      Top = 29
      DataBinding.DataField = 'ReasonForNoWindowBid'
      DataBinding.DataSource = dsWindow
      TabOrder = 1
      Height = 45
      Width = 202
    end
    object cbNoWCBidReasonID: TcxDBLookupComboBox
      Left = 104
      Top = 53
      DataBinding.DataField = 'NoWindowBidReasonID'
      DataBinding.DataSource = dsWindow
      Properties.Alignment.Horz = taCenter
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'NoWindowBidReason'
        end>
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsNoWCBidReasons
      Style.BorderColor = clWindowFrame
      Style.Color = clWindow
      StyleDisabled.BorderColor = clBtnShadow
      StyleDisabled.Color = clWindow
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 201
    end
    object cbSalesRepWC: TcxDBLookupComboBox
      Left = 655
      Top = 29
      DataBinding.DataField = 'SalesRep'
      DataBinding.DataSource = dsWindow
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.KeyFieldNames = 'SalesRep'
      Properties.ListColumns = <
        item
          FieldName = 'SalesRep'
        end>
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsWCSalesReps
      TabOrder = 3
      Width = 60
    end
  end
  object pnlFlooring: TJvCaptionPanel
    Left = 0
    Top = 211
    Width = 731
    Height = 86
    Align = alTop
    Buttons = []
    Caption = 'Flooring Bid'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    Locked = True
    OutlookLook = True
    Resizable = False
    TabOrder = 3
    object Label16: TLabel
      Left = 40
      Top = 29
      Width = 57
      Height = 13
      Alignment = taRightJustify
      Caption = 'Request Bid'
    end
    object Label17: TLabel
      Left = 304
      Top = 32
      Width = 50
      Height = 13
      Alignment = taRightJustify
      Caption = 'Comments'
      WordWrap = True
    end
    object Label18: TLabel
      Left = 12
      Top = 56
      Width = 86
      Height = 13
      Alignment = taRightJustify
      Caption = 'Reason for No Bid'
      WordWrap = True
    end
    object Label23: TLabel
      Left = 170
      Top = 95
      Width = 16
      Height = 13
      Caption = 'Tile'
      Visible = False
    end
    object Label24: TLabel
      Left = 284
      Top = 95
      Width = 33
      Height = 13
      Caption = 'Carpet'
      Visible = False
    end
    object Label25: TLabel
      Left = 406
      Top = 95
      Width = 28
      Height = 13
      Caption = 'Wood'
      Visible = False
    end
    object Label11: TLabel
      Left = 581
      Top = 24
      Width = 68
      Height = 39
      Alignment = taRightJustify
      Caption = 'FL Assigned Sales Rep'
      WordWrap = True
    end
    object cbRequestFLBid: TcxDBImageComboBox
      Left = 103
      Top = 29
      DataBinding.DataField = 'RequestFloorBid'
      DataBinding.DataSource = dsFloor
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
      Properties.OnChange = cbRequestFloorBidPropertiesChange
      Style.BorderColor = clWindowFrame
      Style.Color = clWindow
      Style.LookAndFeel.NativeStyle = False
      Style.ButtonStyle = btsDefault
      Style.ButtonTransparency = ebtAlways
      StyleDisabled.Color = clWindowText
      StyleDisabled.LookAndFeel.NativeStyle = False
      StyleFocused.LookAndFeel.NativeStyle = False
      StyleHot.LookAndFeel.NativeStyle = False
      TabOrder = 0
      Width = 57
    end
    object mReasonForNoFloorBid: TcxDBMemo
      Left = 360
      Top = 29
      DataBinding.DataField = 'ReasonForNoFloorBid'
      DataBinding.DataSource = dsFloor
      TabOrder = 1
      Height = 45
      Width = 202
    end
    object cbNoFLBidReasonID: TcxDBLookupComboBox
      Left = 104
      Top = 53
      DataBinding.DataField = 'NoFloorBidReasonID'
      DataBinding.DataSource = dsFloor
      Properties.Alignment.Horz = taCenter
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'NoFloorBidReason'
        end>
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsNoFLBidReasons
      Style.BorderColor = clWindowFrame
      Style.Color = clWindow
      StyleDisabled.BorderColor = clBtnShadow
      StyleDisabled.Color = clWindow
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 201
    end
    object cbSalesRepFL: TcxDBLookupComboBox
      Left = 655
      Top = 29
      DataBinding.DataField = 'SalesRep'
      DataBinding.DataSource = dsFloor
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.KeyFieldNames = 'SalesRep'
      Properties.ListColumns = <
        item
          FieldName = 'SalesRep'
        end>
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsFLSalesReps
      TabOrder = 3
      Width = 60
    end
    object cbRequestTileBid: TcxDBImageComboBox
      Left = 192
      Top = 91
      DataBinding.DataField = 'RequestTileBid'
      DataBinding.DataSource = dsFloor
      Enabled = False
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
      Properties.OnChange = edtRequestWCBidPropertiesChange
      Style.BorderColor = clWindowFrame
      Style.Color = clWindow
      Style.LookAndFeel.NativeStyle = False
      Style.ButtonStyle = btsDefault
      Style.ButtonTransparency = ebtAlways
      StyleDisabled.Color = clBtnFace
      StyleDisabled.LookAndFeel.NativeStyle = False
      StyleDisabled.TextColor = clWindowText
      StyleFocused.LookAndFeel.NativeStyle = False
      StyleHot.LookAndFeel.NativeStyle = False
      TabOrder = 4
      Visible = False
      Width = 57
    end
    object cbRequestCarpetBid: TcxDBImageComboBox
      Left = 323
      Top = 91
      DataBinding.DataField = 'RequestCarpetBid'
      DataBinding.DataSource = dsFloor
      Enabled = False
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
      Properties.OnChange = edtRequestWCBidPropertiesChange
      Style.BorderColor = clWindowFrame
      Style.Color = clWindow
      Style.LookAndFeel.NativeStyle = False
      Style.ButtonStyle = btsDefault
      Style.ButtonTransparency = ebtAlways
      StyleDisabled.Color = clBtnFace
      StyleDisabled.LookAndFeel.NativeStyle = False
      StyleDisabled.TextColor = clWindowText
      StyleFocused.LookAndFeel.NativeStyle = False
      StyleHot.LookAndFeel.NativeStyle = False
      TabOrder = 5
      Visible = False
      Width = 57
    end
    object cbRequestWoodBid: TcxDBImageComboBox
      Left = 440
      Top = 91
      DataBinding.DataField = 'RequestWoodBid'
      DataBinding.DataSource = dsFloor
      Enabled = False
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
      Properties.OnChange = edtRequestWCBidPropertiesChange
      Style.BorderColor = clWindowFrame
      Style.Color = clWindow
      Style.LookAndFeel.NativeStyle = False
      Style.ButtonStyle = btsDefault
      Style.ButtonTransparency = ebtAlways
      StyleDisabled.Color = clBtnFace
      StyleDisabled.LookAndFeel.NativeStyle = False
      StyleDisabled.TextColor = clWindowText
      StyleFocused.LookAndFeel.NativeStyle = False
      StyleHot.LookAndFeel.NativeStyle = False
      TabOrder = 6
      Visible = False
      Width = 57
    end
  end
  object qryAppSalesReps: TADODataSet
    Connection = dmPctToday.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT * '#13#10'FROM SalesReps'#13#10'WHERE IsApp = 1'
    Parameters = <>
    Left = 472
    Top = 65
  end
  object dsAppSalesReps: TDataSource
    DataSet = qryAppSalesReps
    Left = 544
    Top = 65
  end
  object dsAppliance: TDataSource
    DataSet = mAppliance
    Left = 232
    Top = 65
  end
  object qryNoSSBidReasons: TADODataSet
    Connection = dmPctToday.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT *'#13#10'FROM NoCounterTopBidReasons'#13#10'ORDER BY NoCounterTopBidR' +
      'eason'
    Parameters = <>
    Left = 336
    Top = 149
  end
  object dsNoSSBidReasons: TDataSource
    DataSet = qryNoSSBidReasons
    Left = 400
    Top = 149
  end
  object qryNoAppBidReasons: TADODataSet
    Connection = dmPctToday.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT *'#13#10'FROM NoApplianceBidReasons'#13#10'ORDER BY NoApplianceBidRea' +
      'son'
    Parameters = <>
    Left = 336
    Top = 65
  end
  object dsNoAppBidReasons: TDataSource
    DataSet = qryNoAppBidReasons
    Left = 400
    Top = 65
  end
  object alDB: TActionList
    Images = ButtonImageList
    OnUpdate = alDBUpdate
    Left = 304
    object acSave: TAction
      Category = 'DBAction'
      Caption = '&Save'
      Hint = 'Save all changes made'
      ImageIndex = 0
      ShortCut = 16467
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Category = 'DBAction'
      Caption = '&Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 1
      ShortCut = 16474
      OnExecute = acCancelExecute
    end
  end
  object ButtonImageList: TImageList
    Height = 32
    Width = 32
    Left = 424
    Bitmap = {
      494C010103000C01040020002000FFFFFFFFFF10FFFFFFFFFFFFFFFF424D3600
      0000000000003600000028000000800000002000000001002000000000000040
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000008585
      850071717100767676007C7C7C00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000007B
      0000007B00000073000000730000007300000073000000730000007300000073
      0000007300000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00007B7BCE001010AD001010AD005A5AC6000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000009494DE009494D600000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000585858007979
      7900A5A5A5009F9F9F00787878008A8A8A000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000007B
      00004AD67B0031C65A0031C65A0031C65A0031C65A0031BD5A0031BD5A0029B5
      5200007300000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000008484
      DE000010BD001042EF001039D6000821BD000000AD005A5ACE00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00008484DE000008AD000010AD001010A5008C8CD60000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000BFBFBF007E7E7E00B0B0
      B000C6C6C600BFBFBF007E7E7E00808080000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000007B
      00006BE78C0039D66B0039CE6B0039CE6B0039CE630039CE630031CE630031C6
      5A00007300000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000808
      B500184AFF00184AFF001842F7001042EF001039D6000818B5001818B5000000
      0000000000000000000000000000000000000000000000000000000000007B7B
      D6000008B5000839F7000839E7000029C6000010AD000000A5004242B5000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000080808000A5A5
      A500C7C7C700CCCCCC00A5A5A5007E7E7E008787870000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000007B
      00006BEF940042D6730039D66B0039D66B0039D66B0039D66B0039CE630031C6
      5A00007300000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000009494DE000821
      CE001852FF00184AFF00184AFF00184AFF001842F7001042E7000829BD000000
      AD009494E70000000000000000000000000000000000000000007373D6000008
      B5000842F7000839F7000839EF000839EF000831E7000831D6000010A5004A4A
      B500000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000A0A0A00091919100878787007D7D7D006F6F
      6F00CCCCCC00CECECE00CCCCCC00858585007D7D7D0054545400000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000007B
      000073EF940042DE730039D66B0039D66B0039D66B0039D66B0039CE6B0031C6
      6300007300000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000003939BD00214A
      F700295AFF002152FF00184AFF00184AFF00184AFF00184AF7001842EF001039
      CE000008AD006B6BD6000000000000000000000000007373D6000008B5001042
      F7001042F7000842F7000839F7000839F7000839EF000831EF000831D6000008
      A5007373CE000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000A3A3A30097979700BFBFBF007E7E7E0078787800B8B8
      B800D5D5D500D5D5D500DBDBDB00ADADAD007D7D7D007D7D7D00808080008A8A
      8A00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000007B
      000073EF9C004ADE730039D66B0039D66B0039D66B0039D66B0039D66B0031C6
      6300007300000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000009494E7000808
      B5002142EF00295AFF002152FF002152FF001852FF001852FF00184AFF00184A
      F7001042D6000010AD005252C600000000006B6BD6000008BD001042FF001042
      F7001042F7001042F7000839F7000839F7000839F7000839EF000831EF000829
      CE0000009C000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000AAAAAA0091919100D5D5D500D5D5D500A8A8A800C5C5C500D5D5
      D500D5D5D500D5D5D500DADADA00DADADA0085858500808080009D9D9D007D7D
      7D008A8A8A000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000007B
      00007BEF9C004ADE7B0042D6730042D6730039D66B0039D66B0039D66B0031C6
      6300007300000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000009494
      DE001021CE002963FF00215AFF002152FF002152FF002152FF002152FF00184A
      FF00184AF7001042DE000810AD002121AD000010BD00184AFF001042FF001042
      FF001042FF001042F7001042F7000839F7000839F7000839F7000839EF000831
      E7000018B5008484CE0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000099999900BDBDBD00D5D5D500D5D5D500D4D4D400D5D5
      D500DBDBDB00DADADA00DADADA00E5E5E500B3B3B300A0A0A000ADADAD008585
      8500787878007B7B7B0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000007B
      000084F7A50052E77B0042DE730042DE730042D6730042D6730039D66B0031C6
      6300007300000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000006B6B
      D6001839E7002963FF00295AFF00295AFF00215AFF002152FF002152FF002152
      FF002152FF00184AF7001842E7000821CE00184AFF00184AFF00184AFF001042
      FF001042FF001042FF001042F7001042F7000839F7000839F7000839F7000839
      F7000018BD005A5AC60000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000AAAAAA0096969600E0E0E000DBDBDB00DBDBDB00DBDB
      DB00DADADA00E1E1E100E0E0E000E5E5E500C1C1C100AFAFAF00C6C6C600AFAF
      AF00808080007676760000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000007B
      00006BEF940052E7840042DE730042DE730042DE730042D6730039D66B0039CE
      6300007300000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000004A4A
      D600315AF700396BFF003163FF00295AFF00295AFF00295AFF00295AFF00295A
      FF002152FF002152FF00184AF700184AF700184AFF00184AFF00184AFF00184A
      FF001042FF001042FF001042FF001042F7001042F7001042F7000839F7000008
      B5004A4AC6000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000099999900C2C2C200E0E0E000E1E1E100E0E0
      E000E0E0E000E7E7E700E1E1E100B5B5B500B8B8B800CDCDCD00DBDBDB00F3F3
      F300AAAAAA007878780000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000008C00000084
      000000840000008400000084000000840000008400000084000000840000007B
      00004AE77B004ADE7B0042DE730042DE730042DE730042DE730039D66B0039CE
      6300007300000073000000730000007300000073000000730000007300000073
      0000006B0000006B000000000000000000000000000000000000000000007373
      E7000810C6003963F7004273FF003163FF003163FF00295AFF00295AFF00295A
      FF00295AFF00215AFF002152FF002152FF001852FF00184AFF00184AFF00184A
      FF00184AFF001042FF001042FF001042F7001042FF000839EF000000AD008C8C
      DE00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000ADADAD0095959500E7E7E700E6E6E600E5E5
      E500ECECEC00D0D0D000B0B0B000C7C7C700D5D5D500E0E0E000F9F9F900FBFB
      FB00BEBEBE007979790000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000008C000094FF
      B5005AE7840042DE73004ADE730042DE730042DE730042DE730042DE730042DE
      730042DE7B0042DE7B0042DE730042DE730042DE730042DE730042D6730039D6
      6B0039CE6B0039CE630039CE630039CE630039CE630031C6630031C6630031C6
      630029B55200006B000000000000000000000000000000000000000000000000
      0000000000001818BD002139DE00427BFF00396BFF003163FF003163FF00295A
      FF00295AFF00295AFF00295AFF002152FF002152FF001852FF00184AFF00184A
      FF00184AFF00184AFF00104AFF00104AFF000831E7001010AD00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00008E8E8E00C0C0C000CCCCCC00000000000000000000000000000000000000
      00000000000000000000000000000000000098989800C8C8C800EDEDED00EDED
      ED00BDBDBD00BFBFBF00CECECE00E1E1E100F2F2F200FBFBFB00E4E4E4008787
      8700878787008383830000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000008C000094FF
      B5007BEF9C005AE7840052E7840052E7840052E7840052E7840052E77B004AE7
      7B0052E77B004AE77B004ADE7B0042DE730042DE730042DE730042DE730042DE
      730042D66B0039D66B0039D66B0039D66B0039D66B0039D66B0039CE6B0031CE
      630029BD5200006B000000000000000000000000000000000000000000000000
      000000000000000000006363D6000808BD00396BF7004273FF00396BFF003163
      FF002963FF00295AFF00295AFF00295AFF00215AFF002152FF002152FF00184A
      FF00184AFF00184AFF00184AFF000829D6002121B50000000000000000000000
      000000000000000000000000000000000000000000000000000000000000CECE
      CE00B7B7B700BCBCBC00BCBCBC00B2B2B200BABABA00CFCFCF00000000000000
      0000000000000000000000000000B9B9B900959595009E9E9E00DEDEDE00B7B7
      B700C7C7C700DBDBDB00E6E6E600FAFAFA00FBFBFB00ACACAC008A8A8A009A9A
      9A00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000008C000094FF
      B5007BF79C0063EF8C005AEF8C005AEF8C005AEF840052E7840052E7840052E7
      840052E7840052E77B004AE77B004ADE7B0042DE7B0042DE730042DE730042DE
      730042DE730042D6730042D6730042D6730039D66B0039D66B0039D66B0031CE
      630029BD52000073000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000001818BD002139DE004A7BFF00396B
      FF003163FF003163FF00295AFF00295AFF00295AFF002152FF002152FF001852
      FF00184AFF00184AFF000829D6002929B5000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000C0C0C000B5B5
      B500B8B8B800BFBFBF00DBDBDB00E6E6E600BABABA00A3A3A300C2C2C2000000
      000000000000ABABAB00AFAFAF009C9C9C00A7A7A700B8B8B800C5C5C500D5D5
      D500E1E1E100F9F9F900FBFBFB00C6C6C60087878700A3A3A300000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000008C00009CFF
      B50084F7A50063EF8C0063EF8C0063EF8C005AEF8C005AEF8C005AEF840052E7
      840052E7840052E7840052E77B0052E77B004ADE7B0042DE7B0042DE730042DE
      730042DE730042DE730042D6730039D66B0039D66B0039D66B0039D66B0039CE
      630031BD52000073000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000005252CE001018C6004273
      FF00396BFF003163FF003163FF00295AFF00295AFF00295AFF00215AFF002152
      FF00184AFF001029D6002121B500000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000AEAEAE00BCBC
      BC00BDBDBD00B6B6B600A7A7A700C5C5C500E0E0E000CACACA00A4A4A400B4B4
      B400BABABA00A5A5A500A0A0A000B4B4B400BFBFBF00CFCFCF00DBDBDB00EEEE
      EE00FAFAFA00ECECEC009C9C9C0093939300BCBCBC0000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000008C00009CFF
      B50084F7A5006BEF940063EF8C0063EF8C0063EF8C0063EF8C005AEF8C005AEF
      8C0052E7840052E7840052E7840052E77B0052E77B004ADE7B0042DE730042DE
      730042DE730042DE730042DE730042D6730039D66B0039D66B0039D66B0039CE
      6B0031BD52000073000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000000810BD004273
      FF00396BFF003163FF003163FF003163FF00295AFF00295AFF00295AFF002152
      FF00184AF7001039D6000000AD00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000B5B5B500DADA
      DA00DBDBDB00DBDBDB00CCCCCC00A7A7A700C0C0C000E0E0E000C2C2C200A0A0
      A000A0A0A000ADADAD00BCBCBC00CECECE00DBDBDB00E6E6E600FAFAFA00FBFB
      FB00BBBBBB009B9B9B00B2B2B200000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000008C00009CFF
      B5008CF7A50073F794006BF794006BEF94006BEF940063EF940063EF8C0063EF
      8C005AEF8C005AEF840052E7840052E7840052E77B004AE77B004ADE7B0042DE
      730042DE730042DE730042DE730042D6730042D6730039D66B0039D66B0039CE
      6B0031BD5A000073000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000004242CE003152EF004273
      FF00396BFF00396BFF003163FF003163FF003163FF00295AFF00295AFF00295A
      FF002152FF00184AEF001029BD001818B5000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000BDBDBD00E0E0
      E000E6E6E600EDEDED00EEEEEE00DBDBDB00A6A6A600C8C8C800E0E0E000B5B5
      B500B7B7B700C8C8C800D5D5D500E1E1E100F4F4F400FBFBFB00D7D7D7009E9E
      9E00B1B1B1000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000008C00009CFF
      B5008CF7AD008CF7A5008CF7A50084F7A50084F7A50084F7A50084F7A50084F7
      A5007BF79C0063EF8C005AEF840052E7840052E7840052E77B004AE77B004ADE
      7B0052E77B005AE784005AE7840052DE7B004ADE7B004ADE7B0042DE730039D6
      6B0031BD5A000073000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000808C6004A7BFF004273
      FF00396BFF00396BFF00396BFF003163FF003163FF003163FF00295AFF00295A
      FF00215AFF001852FF00184AE7000818B5005252CE0000000000000000000000
      0000000000000000000000000000000000000000000000000000BCBCBC00E0E0
      E000E0E0E000E6E6E600E6E6E600FAFAFA00DADADA00A8A8A800CCCCCC00BDBD
      BD00CFCFCF00DADADA00EEEEEE00FBFBFB00FAFAFA00B4B4B400AAAAAA00C4C4
      C400000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000008C0000ADFF
      C6009CFFB5009CFFB5009CFFB5009CFFB5009CFFB5009CFFB5009CFFB5009CFF
      B50094F7AD007BF79C005AEF8C0052E7840052E7840052E784004AE77B0042DE
      7B004AE784007BF79C0084F7A50084EFA5007BEF9C0073EF9C0073EF94006BEF
      94004ADE7B000073000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000005A5ADE00314AE7004A7BFF004273
      FF004273FF003973FF00396BFF00396BFF00396BFF00396BFF003163FF00295A
      FF00295AFF002152FF00184AF7001842DE000008AD009C9CE700000000000000
      0000000000000000000000000000000000000000000000000000BDBDBD00E7E7
      E700E0E0E000CACACA006363630000000000F9F9F900BCBCBC00C6C6C600DADA
      DA00E5E5E500FAFAFA00FBFBFB00D0D0D000ACACAC00C0C0C000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000008C0000008C
      0000008C0000008C0000008C0000008C0000008C0000008C0000008400000084
      00009CFFB5007BF79C0063EF8C005AEF8C0052E7840052E784004ADE7B0042DE
      7300007B0000007B0000007B0000007B0000007B0000007B0000007300000073
      0000007300000073000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000808BD005284FF004A7BFF004273
      FF004273FF004273FF00396BFF00396BFF00294AEF004273FF00396BFF003163
      FF00295AFF00295AFF002152FF00184AF7001031CE000808B500000000000000
      0000000000000000000000000000000000000000000000000000B7B7B700E6E6
      E600E0E0E000BBBBBB00B4B4B40000000000F3F3F300ECECEC00DFDFDF00FAFA
      FA00FBFBFB00E5E5E500AFAFAF00BABABA008585850000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000084
      00009CFFB50084F7A50063EF8C005AEF8C005AEF840052E784004AE77B0042D6
      6B00007B00000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000008C8CE7002139DE005284FF004A7BFF004A7B
      FF004273FF004273FF00396BFF002952F7000808B5000810C6004273FF00396B
      FF00295AFF00295AFF002152FF00184AFF00184AEF000821B5003939C6000000
      0000000000000000000000000000000000000000000000000000BDBDBD00E1E1
      E100E0E0E000BCBCBC00E6E6E6000000000000000000F8F8F800D3D3D300CACA
      CA00DFDFDF00B0B0B000BBBBBB00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000084
      00009CFFB50084F7A50063EF8C0063EF8C005AEF8C0052E784004AE77B0042D6
      6B00007B00000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000002929CE00527BF7005284FF004A7BFF004A7B
      FF004A7BFF004273FF00396BFF000008BD00000000008484E7000810C6004273
      FF003163FF00295AFF002152FF002152FF00184AF7001842DE000008AD008C8C
      DE00000000000000000000000000000000000000000000000000C9C9C900D6D6
      D600E7E7E700BABABA00E0E0E0000000000000000000F3F3F300ECECEC00B5B5
      B500E1E1E100CCCCCC00C7C7C700000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000008C
      00009CFFB50084F7A50063EF940063EF8C005AEF8C005AEF840052E77B0042D6
      7300007B00000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000810CE006394FF005284FF00527BFF004A7B
      FF004A7BFF004273FF001029D6007B7BDE0000000000000000008484E7000818
      C6004273FF003163FF00295AFF002152FF00184AFF00184AF7001039CE000808
      B50000000000000000000000000000000000000000000000000000000000D5D5
      D500EDEDED00C1C1C100C2C2C200F8F8F8000000000000000000F8F8F800D2D2
      D200D3D3D300DBDBDB00C8C8C800000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000008C
      00009CFFB50084F7A5006BEF940063EF8C0063EF8C005AEF8C004AE77B0042D6
      6B00008400000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000007B7BE700314AE7006394FF005284FF005284FF00527B
      FF004A7BFF00315AF7002929C600000000000000000000000000000000007373
      DE001021CE003973FF002963FF002152FF002152FF00184AFF001842EF000821
      BD003939C600000000000000000000000000000000000000000000000000E6E6
      E600E0E0E000D6D6D600C0C0C000D9D9D900F8F8F80000000000FAFAFA00E6E6
      E600CACACA00E6E6E600C7C7C700000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000008C
      00009CFFB50084F7A5006BF7940063EF8C0063EF8C005AEF8C004AE77B0042D6
      6B00008400000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000002929D6006B94FF006394FF005A8CFF005284FF00527B
      FF004A7BFF000008C60000000000000000000000000000000000000000000000
      00005A5AD6001829D600396BFF00295AFF002152FF00184AFF00184AF7001042
      DE000008B5008C8CDE0000000000000000000000000000000000000000000000
      0000DBDBDB00EDEDED00C0C0C000C1C1C100D8D8D800DBDBDB00E0E0E000E6E6
      E600D1D1D100E6E6E600BCBCBC00BABABA000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000008C
      00009CFFB5008CF7A50073F794006BEF940063EF940063EF8C0052E7840042D6
      7300008400000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000005252DE003952E7007BADFF006394FF005A8CFF005284
      FF002142E7005252DE0000000000000000000000000000000000000000000000
      0000000000003939CE001839DE00316BFF002152FF001852FF00184AFF00184A
      FF001039E7001010B50000000000000000000000000000000000000000000000
      0000DADADA00DADADA00E5E5E500C1C1C100C1C1C100C0C0C000D8D8D800E7E7
      E700E1E1E100E7E7E700C9C9C900000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000008C
      00009CFFB5008CF7AD008CF7A5008CF7A50084F7A50084F7A5007BEF9C0052DE
      7B00008400000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000004242D6002129D6005A7BF700739CFF005284
      FF000808C6000000000000000000000000000000000000000000000000000000
      000000000000000000002929C6002142EF002963FF002152FF00184AFF000821
      DE000808BD006B6BDE0000000000000000000000000000000000000000000000
      000000000000E6E6E600E5E5E500EEEEEE00CFCFCF00D2D2D200EEEEEE00ECEC
      EC00EEEEEE00DFDFDF00CECECE00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000008C
      0000ADFFC6009CFFB5009CFFB5009CFFB5009CFFB50094FFB50094FFB50094FF
      AD00008400000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000A5A5EF004A4ADE000810CE001821
      D6008484E7000000000000000000000000000000000000000000000000000000
      00000000000000000000000000001818C6001839E7000810CE002121BD008484
      DE00000000000000000000000000000000000000000000000000000000000000
      00000000000000000000E5E5E500EDEDED00FAFAFA00F3F3F300EDEDED00ECEC
      EC00EDEDED00D3D3D300D4D4D400000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000008C
      0000008C0000008C0000008C0000008C0000008C000000840000008400000084
      0000008400000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000007B7B
      DE00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000003131C600ADADE700000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000E6E6E600E1E1E100FAFAFA00F9F9F900FBFB
      FB00EDEDED00C6C6C600E0E0E000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000DBDBDB00C8C8C800D3D3D300D3D3
      D300C0C0C000D4D4D40000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000424D3E000000000000003E000000
      2800000080000000200000000100010000000000000200000000000000000000
      000000000000000000000000FFFFFF00FFFFFFFFFFFFFFFFFFFFFFFF00000000
      FFFFFFFFFFFFFFFFFFFFE1FF00000000FFE007FFF0FFF9FFFFFFC0FF00000000
      FFE007FFE03FF07FFFFF80FF00000000FFE007FFE01FE01FFFFFC07F00000000
      FFE007FFC007C00FFFFE003F00000000FFE007FFC0038007FFFC000F00000000
      FFE007FFC0010007FFF8000700000000FFE007FFE0000003FFFC000300000000
      FFE007FFE0000003FFFC000300000000FFE007FFE0000007FFFE000300000000
      C0000003E000000FFFFE000300000000C0000003F800003FF1FF000300000000
      C0000003FC00007FE03E000F00000000C0000003FF0000FFC018003F00000000
      C0000003FF8001FFC000007F00000000C0000003FFC001FFC00001FF00000000
      C0000003FF8000FFC00007FF00000000C0000003FF80007FC0000FFF00000000
      C0000003FF00003FC1003FFF00000000C0000003FF00003FC1007FFF00000000
      FFE007FFFE00001FC181FFFF00000000FFE007FFFE00800FC181FFFF00000000
      FFE007FFFE00C00FE0C1FFFF00000000FFE007FFFC01E007E041FFFF00000000
      FFE007FFFC03F003F000FFFF00000000FFE007FFFC03F803F001FFFF00000000
      FFE007FFFE07FC03F801FFFF00000000FFE007FFFF07FE0FFC01FFFF00000000
      FFE007FFFFEFFF3FFE01FFFF00000000FFFFFFFFFFFFFFFFFF03FFFF00000000
      FFFFFFFFFFFFFFFFFFFFFFFF0000000000000000000000000000000000000000
      000000000000}
  end
  object srProductLines: TcxStyleRepository
    Left = 367
    PixelsPerInch = 96
    object styDesignService: TcxStyle
      AssignedValues = [svColor]
      Color = 12106214
    end
    object styCabinets: TcxStyle
      AssignedValues = [svColor]
      Color = clSkyBlue
    end
    object stySolidSurface: TcxStyle
      AssignedValues = [svColor]
      Color = clYellow
    end
    object styTile: TcxStyle
      AssignedValues = [svColor]
      Color = 536920319
    end
    object styWood: TcxStyle
      AssignedValues = [svColor]
      Color = 551207116
    end
    object styCarpet: TcxStyle
      AssignedValues = [svColor]
      Color = 542411668
    end
    object styAppliances: TcxStyle
      AssignedValues = [svColor]
      Color = clMoneyGreen
    end
    object styWindow: TcxStyle
      AssignedValues = [svColor]
      Color = 546815685
    end
    object styFlooring: TcxStyle
      AssignedValues = [svColor]
      Color = 536920319
    end
  end
  object dsCounterTop: TDataSource
    DataSet = mCounterTop
    Left = 232
    Top = 149
  end
  object qrySSSalesReps: TADODataSet
    Connection = dmPctToday.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT * '#13#10'FROM SalesReps'#13#10'WHERE IsSS = 1'
    Parameters = <>
    Left = 472
    Top = 149
  end
  object dsSSSalesReps: TDataSource
    DataSet = qrySSSalesReps
    Left = 544
    Top = 149
  end
  object qryNoDSBidReasons: TADODataSet
    Connection = dmPctToday.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT *'#13#10'FROM NoDesignBidReasons'#13#10'ORDER BY NoDesignBidReason'
    Parameters = <>
    Left = 320
    Top = 308
  end
  object qryDSSalesReps: TADODataSet
    Connection = dmPctToday.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT * '#13#10'FROM SalesReps'#13#10'WHERE IsDS = 1'
    Parameters = <>
    Left = 448
    Top = 308
  end
  object dsDesign: TDataSource
    DataSet = mDesign
    Left = 216
    Top = 308
  end
  object dsNoDSBidReasons: TDataSource
    DataSet = qryNoDSBidReasons
    Left = 384
    Top = 308
  end
  object dsDSSalesReps: TDataSource
    DataSet = qryDSSalesReps
    Left = 528
    Top = 308
  end
  object dsWindow: TDataSource
    DataSet = mWindow
    Left = 224
    Top = 400
  end
  object qryNoWCBidReasons: TADODataSet
    Connection = dmPctToday.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT *'#13#10'FROM NoWindowBidReasons'#13#10'ORDER BY NoWindowBidReason'
    Parameters = <>
    Left = 328
    Top = 400
  end
  object dsNoWCBidReasons: TDataSource
    DataSet = qryNoWCBidReasons
    Left = 392
    Top = 400
  end
  object qryWCSalesReps: TADODataSet
    Connection = dmPctToday.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT * '#13#10'FROM SalesReps'#13#10'WHERE IsFL = 1'
    Parameters = <>
    Left = 464
    Top = 400
  end
  object dsWCSalesReps: TDataSource
    DataSet = qryWCSalesReps
    Left = 536
    Top = 400
  end
  object qryNoFLBidReasons: TADODataSet
    Connection = dmPctToday.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT *'#13#10'FROM NoFloorBidReasons'#13#10'ORDER BY NoFloorBidReason'
    Parameters = <>
    Left = 336
    Top = 218
  end
  object qryFLSalesReps: TADODataSet
    Connection = dmPctToday.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT * '#13#10'FROM SalesReps'#13#10'WHERE IsFL = 1'
    Parameters = <>
    Left = 472
    Top = 218
  end
  object dsNoFLBidReasons: TDataSource
    DataSet = qryNoFLBidReasons
    Left = 400
    Top = 218
  end
  object dsFLSalesReps: TDataSource
    DataSet = qryFLSalesReps
    Left = 544
    Top = 218
  end
  object mFloor: TdxMemData
    Indexes = <>
    SortOptions = []
    BeforePost = mFloorBeforePost
    Left = 176
    Top = 218
    object mFloorRequestFloorBid: TBooleanField
      DisplayWidth = 6
      FieldName = 'RequestFloorBid'
    end
    object mFloorNoFloorBidReasonID: TIntegerField
      DisplayWidth = 5
      FieldName = 'NoFloorBidReasonID'
    end
    object mFloorReasonForNoFloorBid: TStringField
      DisplayWidth = 250
      FieldName = 'ReasonForNoFloorBid'
      Size = 250
    end
    object mFloorSalesRep: TStringField
      FieldName = 'SalesRep'
    end
    object mFloorRequestTileBid: TBooleanField
      FieldName = 'RequestTileBid'
    end
    object mFloorRequestCarpetBid: TBooleanField
      FieldName = 'RequestCarpetBid'
    end
    object mFloorRequestWoodBid: TBooleanField
      FieldName = 'RequestWoodBid'
    end
  end
  object dsFloor: TDataSource
    DataSet = mFloor
    Left = 232
    Top = 218
  end
  object mAppliance: TdxMemData
    Indexes = <>
    SortOptions = []
    BeforePost = mApplianceBeforePost
    Left = 176
    Top = 65
    object mApplianceRequestApplianceBid: TBooleanField
      DisplayWidth = 6
      FieldName = 'RequestApplianceBid'
    end
    object mApplianceNoApplianceBidReasonID: TIntegerField
      DisplayWidth = 5
      FieldName = 'NoApplianceBidReasonID'
    end
    object mApplianceReasonForNoApplianceBid: TStringField
      DisplayWidth = 250
      FieldName = 'ReasonForNoApplianceBid'
      Size = 250
    end
    object mApplianceSalesRep: TStringField
      FieldName = 'SalesRep'
      Size = 30
    end
  end
  object mCounterTop: TdxMemData
    Indexes = <>
    SortOptions = []
    BeforePost = mCounterTopBeforePost
    Left = 176
    Top = 149
    object mCounterTopRequestCounterTopBid: TBooleanField
      DisplayWidth = 6
      FieldName = 'RequestCounterTopBid'
    end
    object mCounterTopNoCounterTopBidReasonID: TIntegerField
      DisplayWidth = 5
      FieldName = 'NoCounterTopBidReasonID'
    end
    object mCounterTopReasonForNoCounterTopBid: TStringField
      DisplayWidth = 250
      FieldName = 'ReasonForNoCounterTopBid'
      Size = 250
    end
    object mCounterTopSalesRep: TStringField
      FieldName = 'SalesRep'
      Size = 30
    end
  end
  object mDesign: TdxMemData
    Indexes = <>
    SortOptions = []
    BeforePost = mDesignBeforePost
    Left = 160
    Top = 308
    object mDesignRequestDesignBid: TBooleanField
      DisplayWidth = 6
      FieldName = 'RequestDesignBid'
    end
    object mDesignNoDesignBidReasonID: TIntegerField
      DisplayWidth = 5
      FieldName = 'NoDesignBidReasonID'
    end
    object mDesignReasonForNoDesignBid: TStringField
      DisplayWidth = 250
      FieldName = 'ReasonForNoDesignBid'
      Size = 250
    end
    object mDesignSalesRep: TStringField
      FieldName = 'SalesRep'
      Size = 30
    end
  end
  object mWindow: TdxMemData
    Indexes = <>
    SortOptions = []
    BeforePost = mWindowBeforePost
    Left = 160
    Top = 400
    object mWindowRequestWindowBid: TBooleanField
      DisplayWidth = 6
      FieldName = 'RequestWindowBid'
    end
    object mWindowNoWindowBidReasonID: TIntegerField
      DisplayWidth = 5
      FieldName = 'NoWindowBidReasonID'
    end
    object mWindowReasonForNoWindowBid: TStringField
      DisplayWidth = 250
      FieldName = 'ReasonForNoWindowBid'
      Size = 250
    end
    object mWindowSalesRep: TStringField
      FieldName = 'SalesRep'
      Size = 30
    end
  end
  object cmdAppliance: TADOCommand
    CommandText = 
      'DECLARE @JOBID INT = :JobID'#13#10'DECLARE @REQUESTAPPLIANCEBID BIT = ' +
      ':RequestApplianceBid'#13#10'DECLARE @NOAPPLIANCEBIDREASONID INT = :NoA' +
      'pplianceBidReasonID'#13#10'DECLARE @REASONFORNOAPPLIANCEBID VARCHAR(25' +
      '0) = :ReasonForNoApplianceBid'#13#10'DECLARE @SALESREP VARCHAR(30) = :' +
      'SalesRep'#13#10'DECLARE @USERID VARCHAR(30) = :UserID'#13#10#13#10'DECLARE @HASA' +
      'PPLIANCE BIT'#13#10#13#10'UPDATE PCJobData '#13#10#9'SET RequestApplianceBid = @R' +
      'EQUESTAPPLIANCEBID'#13#10#9#9',NoApplianceBidReasonID = @NOAPPLIANCEBIDR' +
      'EASONID'#13#10#9#9',ReasonForNoApplianceBid = @REASONFORNOAPPLIANCEBID'#9#9 +
      #9#13#10'WHERE ID = @JOBID'#13#10#13#10'IF @REQUESTAPPLIANCEBID = 1'#13#10'BEGIN'#13#10#9'SET' +
      ' @HASAPPLIANCE = ISNULL((SELECT 1 FROM Appliance_Jobs WHERE JobI' +
      'D = @JOBID),0)'#13#10#13#10#9'IF @HASAPPLIANCE = 0'#13#10#9'BEGIN'#13#10#9#9'INSERT INTO A' +
      'ppliance_Jobs (JobID, LoggedIn_By, LoggedIn_Date, SalesRep)'#13#10#9#9'V' +
      'ALUES (@JOBID, @USERID, GETDATE(), @SALESREP)'#13#10#9'END'#13#10'END'
    Connection = dmPctToday.dbMPCS
    Parameters = <
      item
        Name = 'JobID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end
      item
        Name = 'RequestApplianceBid'
        DataType = ftBoolean
        Size = -1
        Value = Null
      end
      item
        Name = 'NoApplianceBidReasonID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end
      item
        Name = 'ReasonForNoApplianceBid'
        DataType = ftString
        Size = 250
        Value = Null
      end
      item
        Name = 'SalesRep'
        DataType = ftString
        Size = 30
        Value = Null
      end
      item
        Name = 'UserID'
        DataType = ftString
        Size = 30
        Value = Null
      end>
    Left = 280
    Top = 65
  end
  object cmdCounterTop: TADOCommand
    CommandText = 
      'DECLARE @JOBID INT = :JobID'#13#10'DECLARE @REQUESTCOUNTERTOPBID BIT =' +
      ' :RequestCounterTopBid'#13#10'DECLARE @NOCOUNTERTOPBIDREASONID INT = :' +
      'NoCounterTopBidReasonID'#13#10'DECLARE @REASONFORNOCOUNTERTOPBID VARCH' +
      'AR(250) = :ReasonForNoCounterTopBid'#13#10'DECLARE @SALESREP VARCHAR(3' +
      '0) = :SalesRep'#13#10'DECLARE @USERID VARCHAR(30) = :UserID'#13#10#13#10'DECLARE' +
      ' @HASCOUNTERTOP BIT'#13#10#13#10'UPDATE PCJobData '#13#10#9'SET RequestCounterTop' +
      'Bid = @REQUESTCOUNTERTOPBID'#13#10#9#9',NoCounterTopBidReasonID = @NOCOU' +
      'NTERTOPBIDREASONID'#13#10#9#9',ReasonForNoCounterTopBid = @REASONFORNOCO' +
      'UNTERTOPBID'#9#9#9#13#10'WHERE ID = @JOBID'#13#10#13#10'IF @REQUESTCOUNTERTOPBID = ' +
      '1'#13#10'BEGIN'#13#10#9'SET @HASCOUNTERTOP = ISNULL((SELECT 1 FROM CounterTop' +
      '_Jobs WHERE JobID = @JOBID),0)'#13#10#13#10#9'IF @HASCOUNTERTOP = 0'#13#10#9'BEGIN' +
      #13#10#9#9'INSERT INTO CounterTop_Jobs (JobID, LoggedIn_By, LoggedIn_Da' +
      'te, SalesRep)'#13#10#9#9'VALUES (@JOBID, @USERID, GETDATE(), @SALESREP)'#13 +
      #10#9'END'#13#10'END'
    Connection = dmPctToday.dbMPCS
    Parameters = <
      item
        Name = 'JobID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end
      item
        Name = 'RequestCounterTopBid'
        DataType = ftBoolean
        Size = -1
        Value = Null
      end
      item
        Name = 'NoCounterTopBidReasonID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end
      item
        Name = 'ReasonForNoCounterTopBid'
        DataType = ftString
        Size = 250
        Value = Null
      end
      item
        Name = 'SalesRep'
        DataType = ftString
        Size = 30
        Value = Null
      end
      item
        Name = 'UserID'
        DataType = ftString
        Size = 30
        Value = Null
      end>
    Left = 280
    Top = 149
  end
  object cmdDesign: TADOCommand
    CommandText = 
      'DECLARE @JOBID INT = :JobID'#13#10'DECLARE @REQUESTDESIGNBID BIT = :Re' +
      'questDesignBid'#13#10'DECLARE @NODESIGNBIDREASONID INT = :NoDesignBidR' +
      'easonID'#13#10'DECLARE @REASONFORNODESIGNBID VARCHAR(250) = :ReasonFor' +
      'NoDesignBid'#13#10'DECLARE @SALESREP VARCHAR(30) = :SalesRep'#13#10'DECLARE ' +
      '@USERID VARCHAR(30) = :UserID'#13#10#13#10'DECLARE @HASDESIGN BIT'#13#10#13#10'UPDAT' +
      'E PCJobData '#13#10#9'SET RequestDesignBid = @REQUESTDESIGNBID'#13#10#9#9',NoDe' +
      'signBidReasonID = @NODESIGNBIDREASONID'#13#10#9#9',ReasonForNoDesignBid ' +
      '= @REASONFORNODESIGNBID'#9#9#9#13#10'WHERE ID = @JOBID'#13#10#13#10'IF @REQUESTDESI' +
      'GNBID = 1'#13#10'BEGIN'#13#10#9'SET @HASDESIGN = ISNULL((SELECT 1 FROM Design' +
      '_Jobs WHERE JobID = @JOBID),0)'#13#10#13#10#9'IF @HASDESIGN = 0'#13#10#9'BEGIN'#13#10#9#9 +
      'INSERT INTO Design_Jobs (JobID, LoggedIn_By, LoggedIn_Date, Sale' +
      'sRep)'#13#10#9#9'VALUES (@JOBID, @USERID, GETDATE(), @SALESREP)'#13#10#9'END'#13#10'E' +
      'ND'
    Connection = dmPctToday.dbMPCS
    Parameters = <
      item
        Name = 'JobID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end
      item
        Name = 'RequestDesignBid'
        DataType = ftBoolean
        Size = -1
        Value = Null
      end
      item
        Name = 'NoDesignBidReasonID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end
      item
        Name = 'ReasonForNoDesignBid'
        DataType = ftString
        Size = 250
        Value = Null
      end
      item
        Name = 'SalesRep'
        DataType = ftString
        Size = 30
        Value = Null
      end
      item
        Name = 'UserID'
        DataType = ftString
        Size = 30
        Value = Null
      end>
    Left = 264
    Top = 308
  end
  object cmdWindow: TADOCommand
    CommandText = 
      'DECLARE @JOBID INT = :JobID'#13#10'DECLARE @REQUESTWINDOWBID BIT = :Re' +
      'questWindowBid'#13#10'DECLARE @NOWINDOWBIDREASONID INT = :NoWindowBidR' +
      'easonID'#13#10'DECLARE @REASONFORNOWINDOWBID VARCHAR(250) = :ReasonFor' +
      'NoWindowBid'#13#10'DECLARE @SALESREP VARCHAR(30) = :SalesRep'#13#10'DECLARE ' +
      '@USERID VARCHAR(30) = :UserID'#13#10#13#10'DECLARE @HASWINDOW BIT'#13#10#13#10'UPDAT' +
      'E PCJobData '#13#10#9'SET RequestWindowBid = @REQUESTWINDOWBID'#13#10#9#9',NoWi' +
      'ndowBidReasonID = @NOWINDOWBIDREASONID'#13#10#9#9',ReasonForNoWindowBid ' +
      '= @REASONFORNOWINDOWBID'#9#9#9#13#10'WHERE ID = @JOBID'#13#10#13#10'IF @REQUESTWIND' +
      'OWBID = 1'#13#10'BEGIN'#13#10#9'SET @HASWINDOW = ISNULL((SELECT 1 FROM Window' +
      '_Jobs WHERE JobID = @JOBID),0)'#13#10#13#10#9'IF @HASWINDOW = 0'#13#10#9'BEGIN'#13#10#9#9 +
      'INSERT INTO Window_Jobs (JobID, LoggedIn_By, LoggedIn_Date, Sale' +
      'sRep)'#13#10#9#9'VALUES (@JOBID, @USERID, GETDATE(), @SALESREP)'#13#10#9'END'#13#10'E' +
      'ND'
    Connection = dmPctToday.dbMPCS
    Parameters = <
      item
        Name = 'JobID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end
      item
        Name = 'RequestWindowBid'
        DataType = ftBoolean
        Size = -1
        Value = Null
      end
      item
        Name = 'NoWindowBidReasonID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end
      item
        Name = 'ReasonForNoWindowBid'
        DataType = ftString
        Size = 250
        Value = Null
      end
      item
        Name = 'SalesRep'
        DataType = ftString
        Size = 30
        Value = Null
      end
      item
        Name = 'UserID'
        DataType = ftString
        Size = 30
        Value = Null
      end>
    Left = 272
    Top = 400
  end
  object cmdFloor: TADOCommand
    CommandText = 
      'DECLARE @JOBID INT = :JobID'#13#10'DECLARE @REQUESTFLOORBID BIT = :Req' +
      'uestFloorBid'#13#10'DECLARE @NOFLOORBIDREASONID INT = :NoFloorBidReaso' +
      'nID'#13#10'DECLARE @REASONFORNOFLOORBID VARCHAR(250) = :ReasonForNoFlo' +
      'orBid'#13#10#13#10#13#10'DECLARE @REQUESTTILEBID BIT = :RequestTileBid'#13#10'DECLAR' +
      'E @REQUESTCARPETBID BIT = :RequestCarpetBid'#13#10'DECLARE @REQUESTWOO' +
      'DBID BIT = :RequestWoodBid'#13#10#13#10'DECLARE @TLSALESREP VARCHAR(30) = ' +
      ':TLSalesRep'#13#10'DECLARE @CRSALESREP VARCHAR(30) = :CRSalesRep'#13#10'DECL' +
      'ARE @WCSALESREP VARCHAR(30) = :WCSalesRep'#13#10'DECLARE @USERID VARCH' +
      'AR(30) = :UserID'#13#10#13#10'DECLARE @HASTILE BIT'#13#10'DECLARE @HASCARPET BIT' +
      #13#10'DECLARE @HASWOOD BIT'#13#10#13#10'UPDATE PCJobData '#13#10#9'SET RequestFloorBi' +
      'd = @REQUESTFLOORBID'#13#10#9#9',NoFloorBidReasonID = @NOFLOORBIDREASONI' +
      'D'#13#10#9#9',ReasonForNoFloorBid = @REASONFORNOFLOORBID'#9#9#9#13#10'WHERE ID = ' +
      '@JOBID'#13#10#13#10'IF @REQUESTFLOORBID = 1'#13#10'BEGIN'#13#10#9'IF @REQUESTCARPETBID ' +
      '= 1'#13#10#9'BEGIN'#13#10#9#9'SET @HASTILE = ISNULL((SELECT 1 FROM Tile_Jobs WH' +
      'ERE JobID = @JOBID),0)'#13#10#13#10#9#9'IF @HASTILE = 0'#13#10#9#9'BEGIN'#13#10#9#9#9'INSERT ' +
      'INTO Tile_Jobs (JobID, LoggedIn_By, LoggedIn_Date, SalesRep)'#13#10#9#9 +
      #9'VALUES (@JOBID, @USERID, GETDATE(), @TLSALESREP)'#13#10#9#9'END'#13#10#9'END'#13#10 +
      #13#10#9'IF @REQUESTCARPETBID = 1'#13#10#9'BEGIN'#13#10#9#9'SET @HASCARPET = ISNULL((' +
      'SELECT 1 FROM Carpet_Jobs WHERE JobID = @JOBID),0)'#13#10#13#10#9#9'IF @HASC' +
      'ARPET = 0'#13#10#9#9'BEGIN'#13#10#9#9#9'INSERT INTO Carpet_Jobs (JobID, LoggedIn_' +
      'By, LoggedIn_Date, SalesRep)'#13#10#9#9#9'VALUES (@JOBID, @USERID, GETDAT' +
      'E(), @TLSALESREP)'#13#10#9#9'END'#13#10#9'END'#13#10#13#10#9'IF @REQUESTWOODBID = 1'#13#10#9'BEGI' +
      'N'#13#10#9#9'SET @HASWOOD = ISNULL((SELECT 1 FROM Wood_Jobs WHERE JobID ' +
      '= @JOBID),0)'#13#10#13#10#9#9'IF @HASWOOD = 0'#13#10#9#9'BEGIN'#13#10#9#9#9'INSERT INTO Wood_' +
      'Jobs (JobID, LoggedIn_By, LoggedIn_Date, SalesRep)'#13#10#9#9#9'VALUES (@' +
      'JOBID, @USERID, GETDATE(), @TLSALESREP)'#13#10#9#9'END'#13#10#9'END'#13#10'END'
    Connection = dmPctToday.dbMPCS
    Parameters = <
      item
        Name = 'JobID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end
      item
        Name = 'RequestFloorBid'
        DataType = ftBoolean
        Size = -1
        Value = Null
      end
      item
        Name = 'NoFloorBidReasonID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end
      item
        Name = 'ReasonForNoFloorBid'
        DataType = ftString
        Size = 250
        Value = Null
      end
      item
        Name = 'RequestTileBid'
        DataType = ftBoolean
        Size = -1
        Value = Null
      end
      item
        Name = 'RequestCarpetBid'
        DataType = ftBoolean
        Size = -1
        Value = Null
      end
      item
        Name = 'RequestWoodBid'
        DataType = ftBoolean
        Size = -1
        Value = Null
      end
      item
        Name = 'TLSalesRep'
        DataType = ftString
        Size = 30
        Value = Null
      end
      item
        Name = 'CRSalesRep'
        DataType = ftString
        Size = 30
        Value = Null
      end
      item
        Name = 'WCSalesRep'
        DataType = ftString
        Size = 30
        Value = Null
      end
      item
        Name = 'UserID'
        DataType = ftString
        Size = 30
        Value = Null
      end>
    Left = 280
    Top = 218
  end
end

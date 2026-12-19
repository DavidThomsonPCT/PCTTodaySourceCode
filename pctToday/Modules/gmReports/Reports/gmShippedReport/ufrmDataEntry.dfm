inherited frmDataEntry: TfrmDataEntry
  Left = 2642
  Top = 325
  Caption = 'Data Entry'
  ClientHeight = 468
  ClientWidth = 887
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 449
    Width = 887
  end
  object ToolBar1: TToolBar [1]
    Left = 0
    Top = 0
    Width = 887
    Height = 47
    ButtonHeight = 40
    ButtonWidth = 39
    Caption = 'ToolBar1'
    Images = dmShippedReport.imgLstButtonGlyphs
    TabOrder = 1
    object ToolButton2: TToolButton
      Left = 0
      Top = 0
      Width = 8
      Caption = 'ToolButton2'
      ImageIndex = 15
      Style = tbsSeparator
    end
    object btnPost: TToolButton
      Left = 8
      Top = 0
      Caption = 'btnPost'
      Enabled = False
      ImageIndex = 11
      ParentShowHint = False
      ShowHint = True
      OnClick = btnPostClick
    end
    object btnCancel: TToolButton
      Left = 47
      Top = 0
      Caption = 'btnCancel'
      Enabled = False
      ImageIndex = 10
      ParentShowHint = False
      ShowHint = True
      OnClick = btnCancelClick
    end
    object ToolButton1: TToolButton
      Left = 86
      Top = 0
      Width = 8
      Caption = 'ToolButton1'
      ImageIndex = 13
      Style = tbsSeparator
    end
    object ToolButton3: TToolButton
      Left = 94
      Top = 0
      Caption = 'ToolButton3'
      ImageIndex = 14
      OnClick = ToolButton3Click
    end
    object ToolButton4: TToolButton
      Left = 133
      Top = 0
      Width = 8
      Caption = 'ToolButton4'
      ImageIndex = 14
      Style = tbsSeparator
    end
  end
  object Panel1: TPanel [2]
    Left = 0
    Top = 47
    Width = 887
    Height = 402
    Align = alClient
    TabOrder = 2
    object JvCaptionPanel3: TJvCaptionPanel
      Left = 1
      Top = 165
      Width = 885
      Height = 233
      Align = alTop
      Buttons = []
      Caption = 'Install Complete'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clWhite
      CaptionFont.Height = -11
      CaptionFont.Name = 'Tahoma'
      CaptionFont.Style = [fsBold]
      Locked = True
      OutlookLook = True
      Resizable = False
      TabOrder = 0
      Visible = False
      ExplicitTop = 163
      object Label1: TLabel
        Left = 326
        Top = 194
        Width = 63
        Height = 13
        Caption = 'Logged In By'
      end
      object Label2: TLabel
        Left = 511
        Top = 194
        Width = 74
        Height = 13
        Caption = 'Logged In Date'
      end
      object cxLabel2: TcxLabel
        Left = -36
        Top = 20
        AutoSize = False
        Caption = 'Install 100%'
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
        Properties.WordWrap = True
        TabOrder = 0
        Height = 28
        Width = 140
        AnchorX = 104
        AnchorY = 34
      end
      object edCabInstComplete: TcxDBComboBox
        Left = 110
        Top = 24
        DataBinding.DataField = 'CabInstall_Complete'
        DataBinding.DataSource = dmShippedReport.dsInstall
        Properties.Items.Strings = (
          'Yes'
          'No')
        Properties.OnCloseUp = edCabInstCompletePropertiesCloseUp
        TabOrder = 1
        Width = 100
      end
      object cxLabel7: TcxLabel
        Left = 12
        Top = 52
        Caption = '# of Missing Items'
        ParentColor = False
        Style.Color = clBtnFace
        TabOrder = 2
        Transparent = True
      end
      object edMissingItemsCabInst: TcxDBTextEdit
        Left = 110
        Top = 51
        DataBinding.DataField = 'CabInstall_Missing_Items'
        DataBinding.DataSource = dmShippedReport.dsInstall
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Style.BorderColor = clWindowFrame
        Style.BorderStyle = ebsUltraFlat
        Style.Color = clWindow
        Style.Edges = [bLeft, bTop, bRight, bBottom]
        Style.TextColor = clWindowText
        Style.TransparentBorder = True
        TabOrder = 3
        Width = 50
      end
      object cxLabel8: TcxLabel
        Left = 20
        Top = 76
        Caption = 'Missing Items Description'
        ParentColor = False
        Style.Color = clBtnFace
        Properties.Alignment.Horz = taRightJustify
        Properties.WordWrap = True
        TabOrder = 4
        Transparent = True
        Width = 71
        AnchorX = 91
      end
      object edMissingCommentsCabInst: TcxDBMemo
        Left = 110
        Top = 78
        DataBinding.DataField = 'CabInstall_Missing_Comments'
        DataBinding.DataSource = dmShippedReport.dsInstall
        Enabled = False
        Properties.ScrollBars = ssVertical
        TabOrder = 5
        Height = 64
        Width = 193
      end
      object cxLabel3: TcxLabel
        Left = 22
        Top = 146
        Caption = 'Reason for Missing Items'
        ParentColor = False
        Style.Color = clBtnFace
        Properties.Alignment.Horz = taRightJustify
        Properties.WordWrap = True
        TabOrder = 6
        Transparent = True
        Width = 68
        AnchorX = 90
      end
      object edMissingReasonCabInst: TcxDBMemo
        Left = 110
        Top = 148
        DataBinding.DataField = 'CabInstall_Missing_Reasons'
        DataBinding.DataSource = dmShippedReport.dsInstall
        Enabled = False
        Properties.ScrollBars = ssVertical
        TabOrder = 7
        Height = 64
        Width = 193
      end
      object edInstallScorecardDate: TcxDBDateEdit
        Left = 413
        Top = 24
        DataBinding.DataField = 'InstallScorecardDate'
        DataBinding.DataSource = dmShippedReport.dsInstall
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.OnEditValueChanged = edClosedByCabInstPropertiesEditValueChanged
        TabOrder = 8
        Width = 100
      end
      object cxLabel1: TcxLabel
        Left = 323
        Top = 25
        AutoSize = False
        Caption = 'Install Scorecard'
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
        TabOrder = 9
        Height = 17
        Width = 84
        AnchorX = 407
        AnchorY = 34
      end
      object edLoggedInByCabInst: TcxDBTextEdit
        Left = 395
        Top = 189
        TabStop = False
        DataBinding.DataField = 'CabInstall_Missing_LoggedInBy'
        DataBinding.DataSource = dmShippedReport.dsInstall
        Enabled = False
        Properties.Alignment.Horz = taLeftJustify
        Properties.ReadOnly = True
        Style.BorderColor = clBtnShadow
        Style.BorderStyle = ebsUltraFlat
        Style.Color = clBtnFace
        Style.Edges = [bLeft, bTop, bRight, bBottom]
        Style.TextColor = clBtnShadow
        Style.TransparentBorder = True
        TabOrder = 10
        Width = 100
      end
      object edLoggedInDateCabInst: TcxDBDateEdit
        Left = 591
        Top = 191
        TabStop = False
        DataBinding.DataField = 'CabInstall_Missing_LoggedInDate'
        DataBinding.DataSource = dmShippedReport.dsInstall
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
        Width = 100
      end
      object cbSales: TcxDBCheckBox
        Left = 330
        Top = 94
        Caption = 'Sales'
        DataBinding.DataField = 'PunchMfg_SalesCheck'
        DataBinding.DataSource = dmShippedReport.dsInstall
        Enabled = False
        Properties.NullStyle = nssUnchecked
        TabOrder = 12
      end
      object cbMfg: TcxDBCheckBox
        Left = 456
        Top = 94
        Caption = 'Manufacturing'
        DataBinding.DataField = 'PunchMfg_MfgCheck'
        DataBinding.DataSource = dmShippedReport.dsInstall
        Enabled = False
        Properties.NullStyle = nssUnchecked
        TabOrder = 13
      end
      object cbOS: TcxDBCheckBox
        Left = 587
        Top = 94
        Caption = 'Outside Services'
        DataBinding.DataField = 'PunchMfg_OSCheck'
        DataBinding.DataSource = dmShippedReport.dsInstall
        Enabled = False
        Properties.NullStyle = nssUnchecked
        TabOrder = 14
      end
      object cbSubSales: TcxDBComboBox
        Left = 334
        Top = 121
        DataBinding.DataField = 'Missing_SubDept'
        DataBinding.DataSource = dmShippedReport.dsInstall
        Properties.OnEditValueChanged = edClosedByCabInstPropertiesEditValueChanged
        TabOrder = 15
        OnEnter = cbSubSalesEnter
        Width = 100
      end
      object cbSubMfg: TcxDBComboBox
        Left = 460
        Top = 121
        DataBinding.DataField = 'Missing_SubDept_Mfg'
        DataBinding.DataSource = dmShippedReport.dsInstall
        Properties.OnEditValueChanged = edClosedByCabInstPropertiesEditValueChanged
        TabOrder = 16
        OnEnter = cbSubMfgEnter
        Width = 100
      end
      object cbSubOS: TcxDBComboBox
        Left = 591
        Top = 121
        DataBinding.DataField = 'Missing_SubDept_OS'
        DataBinding.DataSource = dmShippedReport.dsInstall
        Properties.OnEditValueChanged = edClosedByCabInstPropertiesEditValueChanged
        TabOrder = 17
        OnEnter = cbSubOSEnter
        Width = 100
      end
      object cbPunchMainDept: TcxDBComboBox
        Left = 440
        Top = 155
        DataBinding.DataField = 'Punch_Main_Dept'
        DataBinding.DataSource = dmShippedReport.dsInstall
        Enabled = False
        Properties.Items.Strings = (
          'Sales'
          'Manufacturing'
          'Outside Services'
          'Customer'
          'Company')
        TabOrder = 18
        Width = 160
      end
      object cxLabel4: TcxLabel
        Left = 334
        Top = 156
        Caption = 'PL Main Department'
        ParentColor = False
        Style.Color = clBtnFace
        TabOrder = 19
        Transparent = True
      end
    end
    object pnlJobInfo: TJvCaptionPanel
      Left = 1
      Top = 1
      Width = 885
      Height = 164
      Align = alTop
      Buttons = []
      Caption = 'Job Information'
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
      object Label5: TLabel
        Left = 665
        Top = 49
        Width = 93
        Height = 13
        Caption = 'Committed Delivery'
      end
      object edContractor: TcxDBTextEdit
        Left = 109
        Top = 46
        TabStop = False
        DataBinding.DataField = 'Contractor'
        DataBinding.DataSource = dsInstall
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Style.BorderColor = clBtnShadow
        Style.BorderStyle = ebsUltraFlat
        Style.Color = clBtnFace
        Style.Edges = [bLeft, bTop, bRight, bBottom]
        Style.TextColor = clBtnShadow
        Style.TransparentBorder = True
        TabOrder = 0
        Width = 200
      end
      object lblJobnum: TcxLabel
        Left = 71
        Top = 23
        Caption = 'Job #'
        ParentColor = False
        Style.Color = clBtnFace
        TabOrder = 1
        Transparent = True
      end
      object edJobnum: TcxDBTextEdit
        Left = 109
        Top = 22
        TabStop = False
        DataBinding.DataField = 'JobNum'
        DataBinding.DataSource = dsInstall
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Style.BorderColor = clBtnShadow
        Style.BorderStyle = ebsUltraFlat
        Style.Color = clBtnFace
        Style.Edges = [bLeft, bTop, bRight, bBottom]
        Style.TextColor = clBtnShadow
        Style.TransparentBorder = True
        TabOrder = 2
        Width = 54
      end
      object lblPart: TcxLabel
        Left = 166
        Top = 23
        Caption = 'Part'
        TabOrder = 3
      end
      object edPart: TcxDBTextEdit
        Left = 190
        Top = 22
        TabStop = False
        DataBinding.DataField = 'Part'
        DataBinding.DataSource = dsInstall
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
        Width = 36
      end
      object lblSalesRep: TcxLabel
        Left = 228
        Top = 23
        Caption = 'Sales Rep'
        ParentColor = False
        Style.Color = clBtnFace
        TabOrder = 5
        Transparent = True
      end
      object lblContractor: TcxLabel
        Left = 47
        Top = 47
        Caption = 'Contractor'
        ParentColor = False
        Style.Color = clBtnFace
        TabOrder = 6
        Transparent = True
      end
      object lblJobName: TcxLabel
        Left = 372
        Top = 23
        Caption = 'Job Name'
        ParentColor = False
        Style.Color = clBtnFace
        TabOrder = 7
        Transparent = True
      end
      object edJobName: TcxDBTextEdit
        Left = 429
        Top = 22
        TabStop = False
        DataBinding.DataField = 'Job_Name'
        DataBinding.DataSource = dsInstall
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Style.BorderColor = clBtnShadow
        Style.BorderStyle = ebsUltraFlat
        Style.Color = clBtnFace
        Style.Edges = [bLeft, bTop, bRight, bBottom]
        Style.TextColor = clBtnShadow
        Style.TransparentBorder = True
        TabOrder = 8
        Width = 214
      end
      object lblJobLocation: TcxLabel
        Left = 356
        Top = 47
        Caption = 'Job  Location'
        ParentColor = False
        Style.Color = clBtnFace
        TabOrder = 9
        Transparent = True
      end
      object edJobLocation: TcxDBTextEdit
        Left = 429
        Top = 46
        TabStop = False
        DataBinding.DataField = 'Job_Location'
        DataBinding.DataSource = dsInstall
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
        Width = 214
      end
      object edSalesRep: TcxDBTextEdit
        Left = 279
        Top = 22
        TabStop = False
        DataBinding.DataField = 'Sales_Initial'
        DataBinding.DataSource = dsInstall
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
        Width = 30
      end
      object lblLFSizeFinal: TcxLabel
        Left = 696
        Top = 25
        Caption = 'LF Size Final'
        ParentColor = False
        Style.Color = clBtnFace
        TabOrder = 12
        Transparent = True
      end
      object edLFSizeFinal: TcxDBTextEdit
        Left = 764
        Top = 24
        TabStop = False
        DataBinding.DataField = 'LF_Size_Final'
        DataBinding.DataSource = dsInstall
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
        Width = 46
      end
      object edCommittedDelivery: TcxDBDateEdit
        Left = 764
        Top = 46
        DataBinding.DataField = 'Committed_Delivery_Date'
        DataBinding.DataSource = dsInstall
        Enabled = False
        Properties.Alignment.Horz = taCenter
        TabOrder = 14
        Width = 80
      end
      object lblPlannedShipDate: TcxLabel
        Left = 6
        Top = 74
        Caption = 'Committed Delivery'
        Style.TextColor = clDefault
        TabOrder = 15
        Transparent = True
      end
      object edPlannedShipDate: TcxDBDateEdit
        Left = 109
        Top = 73
        DataBinding.DataField = 'Committed_Delivery_Date'
        DataBinding.DataSource = dsInstall
        Enabled = False
        TabOrder = 16
        OnEditing = edPlannedShipDateEditing
        Width = 100
      end
      object lblPlannedInstallDate: TcxLabel
        Left = 3
        Top = 101
        Caption = 'Planned Install Date'
        Style.TextColor = clDefault
        TabOrder = 17
        Transparent = True
      end
      object edPlannedInstallDate: TcxDBDateEdit
        Left = 109
        Top = 100
        DataBinding.DataField = 'Planned_Install_Date'
        DataBinding.DataSource = dsInstall
        Enabled = False
        Properties.OnEditValueChanged = edPlannedShipDatePropertiesEditValueChanged
        TabOrder = 18
        OnEditing = edPlannedShipDateEditing
        Width = 100
      end
      object cxLabel9: TcxLabel
        Left = 19
        Top = 122
        AutoSize = False
        Caption = 'Committed Install Complete'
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
        Properties.WordWrap = True
        TabOrder = 19
        Height = 30
        Width = 84
        AnchorX = 103
        AnchorY = 137
      end
      object edCommCabInst: TcxDBDateEdit
        Left = 109
        Top = 127
        DataBinding.DataField = 'Committed_CabInstall'
        DataBinding.DataSource = dsInstall
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.OnEditValueChanged = edClosedByCabInstPropertiesEditValueChanged
        TabOrder = 20
        Width = 100
      end
      object lblRegion: TcxLabel
        Left = 271
        Top = 74
        Caption = 'Region'
        Style.TextColor = clDefault
        TabOrder = 21
        Transparent = True
      end
      object edRegion: TcxDBTextEdit
        Left = 314
        Top = 73
        DataBinding.DataField = 'Region'
        DataBinding.DataSource = dsInstall
        Enabled = False
        Properties.OnEditValueChanged = edPlannedShipDatePropertiesEditValueChanged
        TabOrder = 22
        Width = 93
      end
      object lblInstallCrew: TcxLabel
        Left = 228
        Top = 101
        Caption = 'Install  Foreman'
        Style.TextColor = clDefault
        TabOrder = 23
        Transparent = True
      end
      object lblInstallComments: TcxLabel
        Left = 429
        Top = 70
        Caption = 'Install Comments'
        Style.TextColor = clDefault
        TabOrder = 24
        Transparent = True
      end
      object memoInstallComments: TcxDBMemo
        Left = 429
        Top = 86
        DataBinding.DataField = 'InstallComments'
        DataBinding.DataSource = dsInstall
        Enabled = False
        Properties.ScrollBars = ssVertical
        Properties.OnEditValueChanged = edPlannedShipDatePropertiesEditValueChanged
        TabOrder = 25
        Height = 62
        Width = 214
      end
      object edInstallCrew: TcxDBComboBox
        Left = 314
        Top = 100
        DataBinding.DataField = 'InstallCrew'
        DataBinding.DataSource = dsInstall
        Enabled = False
        Properties.OnEditValueChanged = edClosedByCabInstPropertiesEditValueChanged
        TabOrder = 26
        OnEnter = edInstallCrewEnter
        Width = 93
      end
      object cxLabel5: TcxLabel
        Left = 218
        Top = 128
        Caption = 'Install  Supervisor'
        Style.TextColor = clDefault
        TabOrder = 27
        Transparent = True
      end
      object cbsvc_CompletedBy: TcxDBComboBox
        Left = 314
        Top = 127
        DataBinding.DataField = 'svc_CompletedBy'
        DataBinding.DataSource = dsInstall
        Enabled = False
        Properties.OnEditValueChanged = edClosedByCabInstPropertiesEditValueChanged
        TabOrder = 28
        OnEnter = cbsvc_CompletedByEnter
        Width = 93
      end
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 262
    Top = 8
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 294
    Top = 8
  end
  inherited tmrCheckUpdate: TTimer
    Left = 230
    Top = 8
  end
  object qryInstall: TADOQuery
    Connection = dmShippedReport.dbMPCS
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT *'
      'FROM DataEntryView')
    Left = 750
    Top = 140
  end
  object dsInstall: TDataSource
    DataSet = qryInstall
    Left = 690
    Top = 140
  end
end

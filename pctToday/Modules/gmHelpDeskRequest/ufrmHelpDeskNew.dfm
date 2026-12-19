object frmHelpDeskNew: TfrmHelpDeskNew
  Left = 878
  Top = 28
  BorderStyle = bsSingle
  Caption = 'New Employee Request'
  ClientHeight = 854
  ClientWidth = 1014
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnShow = FormShow
  TextHeight = 13
  object pnlEmployee: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 1014
    Height = 136
    Align = alTop
    AutoDrag = False
    Buttons = []
    Caption = 'Employee Information'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = False
    Resizable = False
    TabOrder = 0
    object lblTitle: TLabel
      Left = 279
      Top = 61
      Width = 20
      Height = 13
      Alignment = taRightJustify
      Caption = 'Title'
    end
    object lblTargetDT: TLabel
      Left = 470
      Top = 33
      Width = 89
      Height = 13
      Alignment = taRightJustify
      Caption = 'Target Setup Date'
    end
    object lblSupervisor: TLabel
      Left = 248
      Top = 33
      Width = 51
      Height = 13
      Alignment = taRightJustify
      Caption = 'Supervisor'
    end
    object lblRequestedBy: TLabel
      Left = 232
      Top = 87
      Width = 67
      Height = 13
      Alignment = taRightJustify
      Caption = 'Requested By'
    end
    object lblDepartment: TLabel
      Left = 21
      Top = 60
      Width = 57
      Height = 13
      Alignment = taRightJustify
      Caption = 'Department'
    end
    object lblFirstName: TLabel
      Left = 800
      Top = 60
      Width = 51
      Height = 13
      Alignment = taRightJustify
      Caption = 'First Name'
      Visible = False
    end
    object lblLastName: TLabel
      Left = 801
      Top = 87
      Width = 50
      Height = 13
      Alignment = taRightJustify
      Caption = 'Last Name'
      Visible = False
    end
    object lblNote: TLabel
      Left = 17
      Top = 111
      Width = 341
      Height = 13
      Caption = 
        '*NOTE: Please Allow Up To 5 Business Days To Complete Your Reque' +
        'st'
    end
    object Label3: TLabel
      Left = 8
      Top = 33
      Width = 70
      Height = 13
      Alignment = taRightJustify
      Caption = 'New Employee'
    end
    object Label4: TLabel
      Left = 530
      Top = 58
      Width = 29
      Height = 13
      Alignment = taRightJustify
      Caption = 'Office'
    end
    object Label36: TLabel
      Left = 486
      Top = 84
      Width = 73
      Height = 13
      Alignment = taRightJustify
      Caption = 'pctToday Mimic'
    end
    object Label39: TLabel
      Left = 493
      Top = 109
      Width = 66
      Height = 13
      Alignment = taRightJustify
      Caption = 'Folder Access'
    end
    object edtSupervisor: TcxDBTextEdit
      Left = 305
      Top = 30
      DataBinding.DataField = 'Supervisor'
      DataBinding.DataSource = dsMove
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 145
    end
    object edtTargetDate: TcxDBDateEdit
      Left = 565
      Top = 30
      DataBinding.DataField = 'Target_DT'
      DataBinding.DataSource = dsMove
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 121
    end
    object edtFirstName: TcxDBTextEdit
      Left = 857
      Top = 57
      DataBinding.DataField = 'FirstName'
      DataBinding.DataSource = dsMove
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Visible = False
      Width = 121
    end
    object edtLastName: TcxDBTextEdit
      Left = 857
      Top = 84
      DataBinding.DataField = 'LastName'
      DataBinding.DataSource = dsMove
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 6
      Visible = False
      Width = 121
    end
    object edtDepartment: TcxDBTextEdit
      Left = 84
      Top = 57
      DataBinding.DataField = 'Department'
      DataBinding.DataSource = dsMove
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 145
    end
    object edtTitle: TcxDBTextEdit
      Left = 305
      Top = 57
      DataBinding.DataField = 'Title'
      DataBinding.DataSource = dsMove
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 145
    end
    object btnDocs: TButton
      Left = 820
      Top = 28
      Width = 173
      Height = 25
      Caption = 'Supporting Docs (0)'
      TabOrder = 4
      OnClick = btnDocsClick
    end
    object edtFullName: TcxDBTextEdit
      Left = 84
      Top = 30
      DataBinding.DataField = 'FullName'
      DataBinding.DataSource = dsMove
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 7
      Width = 145
    end
    object edtRequestedBy: TcxDBTextEdit
      Left = 305
      Top = 84
      DataBinding.DataField = 'RequestedBy'
      DataBinding.DataSource = dsMove
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 8
      Width = 145
    end
    object edtOffice: TcxDBTextEdit
      Left = 565
      Top = 55
      DataBinding.DataField = 'Office'
      DataBinding.DataSource = dsMove
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 9
      Width = 121
    end
    object edtPCTMimic: TcxDBTextEdit
      Left = 565
      Top = 79
      DataBinding.DataField = 'PCTMimic'
      DataBinding.DataSource = dsMove
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 10
      Width = 121
    end
    object edtFolderAcceessMimic: TcxDBTextEdit
      Left = 565
      Top = 106
      DataBinding.DataField = 'FolderAcceessMimic'
      DataBinding.DataSource = dsMove
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 11
      Width = 121
    end
  end
  object pnlWorkStation: TJvCaptionPanel
    Left = 0
    Top = 177
    Width = 1014
    Height = 191
    Align = alTop
    AutoDrag = False
    Buttons = []
    Caption = 'Workstation Information'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = False
    Resizable = False
    TabOrder = 1
    object lblLocation: TLabel
      Left = 35
      Top = 32
      Width = 40
      Height = 13
      Caption = 'Location'
    end
    object lblCheck1: TLabel
      Left = 154
      Top = 60
      Width = 96
      Height = 11
      Caption = '(Check All That Apply)'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -9
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object lblCheck2: TLabel
      Left = 181
      Top = 100
      Width = 96
      Height = 11
      Caption = '(Check All That Apply)'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -9
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object lblCheck3: TLabel
      Left = 171
      Top = 139
      Width = 96
      Height = 11
      Caption = '(Check All That Apply)'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -9
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object lblTelco: TLabel
      Left = 23
      Top = 57
      Width = 127
      Height = 14
      Caption = 'Telecommunications:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label5: TLabel
      Left = 23
      Top = 96
      Width = 154
      Height = 14
      Caption = 'Computer Requirements:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label6: TLabel
      Left = 23
      Top = 136
      Width = 144
      Height = 14
      Caption = 'Computer Applications:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object lblSoftware: TLabel
      Left = 650
      Top = 32
      Width = 48
      Height = 13
      Caption = 'Software:'
    end
    object lblNotes: TLabel
      Left = 600
      Top = 105
      Width = 98
      Height = 26
      Alignment = taRightJustify
      Caption = 'Notes (include Email Distro Groups here):'
      WordWrap = True
    end
    object edLocation: TcxDBTextEdit
      Left = 81
      Top = 29
      DataBinding.DataField = 'MoveTo'
      DataBinding.DataSource = dsMove
      TabOrder = 0
      Width = 369
    end
    object cbDeskPhone: TcxDBCheckBox
      Left = 40
      Top = 71
      Caption = 'Desk Phone'
      DataBinding.DataField = 'DeskPhone'
      DataBinding.DataSource = dsMove
      Properties.NullStyle = nssUnchecked
      Style.BorderColor = clWhite
      StyleDisabled.BorderColor = clWindowFrame
      StyleDisabled.TextColor = clWindowFrame
      StyleFocused.BorderColor = clWindowFrame
      StyleFocused.TextColor = clWindowFrame
      StyleHot.BorderColor = clWindowFrame
      StyleHot.TextColor = clWindowFrame
      TabOrder = 1
    end
    object cbMobilePhone: TcxDBCheckBox
      Left = 203
      Top = 71
      Caption = 'Cell Phone'
      DataBinding.DataField = 'MobilePhone'
      DataBinding.DataSource = dsMove
      Properties.NullStyle = nssUnchecked
      TabOrder = 2
      OnClick = cbMobilePhoneClick
    end
    object cbCompReqStandard: TcxDBCheckBox
      Left = 40
      Top = 112
      Caption = 'Standard Desktop'
      DataBinding.DataField = 'CompReq_Standard'
      DataBinding.DataSource = dsMove
      Properties.NullStyle = nssUnchecked
      TabOrder = 5
    end
    object mSoftware: TcxDBMemo
      Left = 704
      Top = 29
      DataBinding.DataField = 'SoftwareNotes'
      DataBinding.DataSource = dsMove
      Properties.ScrollBars = ssVertical
      TabOrder = 7
      Height = 73
      Width = 290
    end
    object mNotes: TcxDBMemo
      Left = 704
      Top = 108
      DataBinding.DataField = 'CompApp_Notes'
      DataBinding.DataSource = dsMove
      Properties.ScrollBars = ssVertical
      TabOrder = 8
      Height = 73
      Width = 290
    end
    object cbLaptop: TcxDBCheckBox
      Left = 203
      Top = 112
      Caption = 'Laptop'
      DataBinding.DataField = 'Laptop'
      DataBinding.DataSource = dsMove
      Properties.NullStyle = nssUnchecked
      Style.TransparentBorder = False
      TabOrder = 6
    end
    object cbWebCam: TcxDBCheckBox
      Left = 321
      Top = 73
      Caption = 'Webcam/Headset'
      DataBinding.DataField = 'WebCam'
      DataBinding.DataSource = dsMove
      Properties.NullStyle = nssUnchecked
      Style.TransparentBorder = False
      TabOrder = 3
    end
    object pnlWIBrentwood: TPanel
      Left = 36
      Top = 152
      Width = 633
      Height = 24
      BevelOuter = bvNone
      TabOrder = 9
      object cbCompAppStandard: TcxDBCheckBox
        Left = 6
        Top = 3
        Caption = 'Standard Applications'
        DataBinding.DataField = 'CompApp_Standard'
        DataBinding.DataSource = dsMove
        Properties.NullStyle = nssUnchecked
        Style.TransparentBorder = False
        StyleDisabled.BorderColor = clNone
        TabOrder = 0
      end
      object cbCompAppAdobe: TcxDBCheckBox
        Left = 157
        Top = 3
        Caption = 'Adobe PDF Creator'
        DataBinding.DataField = 'CompApp_Adobe'
        DataBinding.DataSource = dsMove
        Properties.NullStyle = nssUnchecked
        Style.TransparentBorder = False
        TabOrder = 1
      end
      object cbCainetWareVision: TcxDBCheckBox
        Left = 296
        Top = 3
        Caption = 'Cabinetware/Cabinet Vision'
        DataBinding.DataField = 'CabinetWareVision'
        DataBinding.DataSource = dsMove
        Properties.NullStyle = nssUnchecked
        Style.TransparentBorder = False
        TabOrder = 2
      end
      object cbCompAppAcc: TcxDBCheckBox
        Left = 470
        Top = 3
        Caption = 'Accelicad'
        DataBinding.DataField = 'CompApp_Acc'
        DataBinding.DataSource = dsMove
        Properties.NullStyle = nssUnchecked
        Style.TransparentBorder = False
        TabOrder = 3
      end
      object cbDropBox: TcxDBCheckBox
        Left = 555
        Top = 3
        Caption = 'DropBox'
        DataBinding.DataField = 'DropBox'
        DataBinding.DataSource = dsMove
        Properties.NullStyle = nssUnchecked
        Style.TransparentBorder = False
        TabOrder = 4
      end
    end
    object pnlWIPleasanton: TPanel
      Left = 36
      Top = 170
      Width = 636
      Height = 24
      BevelOuter = bvNone
      TabOrder = 10
      object cxDBCheckBox1: TcxDBCheckBox
        Left = 6
        Top = 3
        Hint = 'Office 365'#13#10'Adobe Acrobat'#13#10'Ring Central'
        Caption = 'Standard Applications'
        DataBinding.DataField = 'CompApp_Standard'
        DataBinding.DataSource = dsMove
        Properties.NullStyle = nssUnchecked
        Style.TransparentBorder = False
        StyleDisabled.BorderColor = clNone
        TabOrder = 0
      end
      object cxDBCheckBox2: TcxDBCheckBox
        Left = 156
        Top = 3
        Caption = 'RFMS'
        DataBinding.DataField = 'RFMS'
        DataBinding.DataSource = dsMove
        Properties.NullStyle = nssUnchecked
        Style.TransparentBorder = False
        TabOrder = 1
      end
      object cxDBCheckBox3: TcxDBCheckBox
        Left = 237
        Top = 3
        Caption = 'MeasureSquare'
        DataBinding.DataField = 'MeasureSquare'
        DataBinding.DataSource = dsMove
        Properties.NullStyle = nssUnchecked
        Style.TransparentBorder = False
        TabOrder = 2
      end
      object cxDBCheckBox4: TcxDBCheckBox
        Left = 362
        Top = 3
        Caption = 'New Star'
        DataBinding.DataField = 'NewStar'
        DataBinding.DataSource = dsMove
        Properties.NullStyle = nssUnchecked
        Style.TransparentBorder = False
        TabOrder = 3
      end
      object cxDBCheckBox5: TcxDBCheckBox
        Left = 457
        Top = 3
        Caption = 'AutoCAD'
        DataBinding.DataField = 'AutoCAD'
        DataBinding.DataSource = dsMove
        Properties.NullStyle = nssUnchecked
        Style.TransparentBorder = False
        TabOrder = 4
      end
      object cxDBCheckBox6: TcxDBCheckBox
        Left = 555
        Top = 3
        Caption = 'PhotoShop'
        DataBinding.DataField = 'PhotoShop'
        DataBinding.DataSource = dsMove
        Properties.NullStyle = nssUnchecked
        Style.TransparentBorder = False
        TabOrder = 5
      end
    end
    object ckTeams: TcxDBCheckBox
      Left = 470
      Top = 73
      Caption = 'Teams'
      DataBinding.DataField = 'Teams'
      DataBinding.DataSource = dsMove
      Properties.NullStyle = nssUnchecked
      Style.TransparentBorder = False
      TabOrder = 4
    end
  end
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 1014
    Height = 41
    Align = alTop
    TabOrder = 2
    object Label1: TLabel
      Left = 648
      Top = 1
      Width = 365
      Height = 39
      Align = alRight
      Caption = 'New Employee Request Form  '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -27
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      ExplicitHeight = 33
    end
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 219
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 39
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Color = clBtnFace
      Images = dmHelpDeskRequest.imgList
      ParentColor = False
      TabOrder = 0
      object ToolButton3: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 10
        Style = tbsSeparator
      end
      object btnPost: TToolButton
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
        ImageIndex = 0
        Style = tbsSeparator
      end
      object PCTPrint1: TPCTPrint
        Left = 94
        Top = 0
        Hint = 'Print'
        Caption = 'PCTPrint1'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object PCTPrintPreview1: TPCTPrintPreview
        Left = 133
        Top = 0
        Hint = 'Print Preview'
        Caption = 'PCTPrintPreview1'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object PCTPageSetup1: TPCTPageSetup
        Left = 172
        Top = 0
        Hint = 'Page Setup'
        Caption = 'PCTPageSetup1'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object ToolButton2: TToolButton
        Left = 211
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 0
        Style = tbsSeparator
      end
    end
    object btnTickets: TButton
      Left = 251
      Top = 9
      Width = 138
      Height = 25
      Caption = 'Create Helpdesk Tickets'
      TabOrder = 1
      OnClick = btnTicketsClick
    end
  end
  object pnlAssets: TJvCaptionPanel
    Left = 0
    Top = 681
    Width = 1014
    Height = 173
    Align = alClient
    AutoDrag = False
    Buttons = []
    Caption = 'IT Assets Assigned'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 3
    object grdAssets: TcxGrid
      Left = 1
      Top = 24
      Width = 1006
      Height = 142
      Align = alClient
      TabOrder = 0
      object tvAssets: TcxGridDBTableView
        PopupMenu = pmAssetRefresh
        DataController.DataSource = dsAssets
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'grdKey'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvAssetsAssetType
          end>
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Deleting = False
        OptionsData.Inserting = False
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmHelpDeskRequest.styOddRow
        object tvAssetsgrdKey: TcxGridDBColumn
          DataBinding.FieldName = 'grdKey'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          VisibleForCustomization = False
          Width = 80
        end
        object tvAssetsAssetType: TcxGridDBColumn
          Caption = 'Asset Type'
          DataBinding.FieldName = 'AssetType'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 95
        end
        object tvAssetsMake: TcxGridDBColumn
          DataBinding.FieldName = 'Make'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvAssetsModel: TcxGridDBColumn
          DataBinding.FieldName = 'Model'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 95
        end
        object tvAssetsServiceTag: TcxGridDBColumn
          Caption = 'Service Tag / Serial #'
          DataBinding.FieldName = 'ServiceTag'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 134
        end
        object tvAssetsAssetAssetStatus: TcxGridDBColumn
          Caption = 'Asset Status'
          DataBinding.FieldName = 'AssetStatus'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 85
        end
        object tvAssetsAssetID: TcxGridDBColumn
          Caption = 'Asset #'
          DataBinding.FieldName = 'AssetID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvAssetsFullName: TcxGridDBColumn
          Caption = 'Assigned To'
          DataBinding.FieldName = 'FullName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 110
        end
        object tvAssetsUserStatus: TcxGridDBColumn
          Caption = 'User Status'
          DataBinding.FieldName = 'UserStatus'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvAssetsAssignedDate: TcxGridDBColumn
          Caption = 'Assigned Date'
          DataBinding.FieldName = 'AssignedDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvAssetsLocation: TcxGridDBColumn
          DataBinding.FieldName = 'Location'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 95
        end
        object tvAssetsInstalledSoftware: TcxGridDBColumn
          Caption = 'Installed Software'
          DataBinding.FieldName = 'InstalledSoftware'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
      end
      object lvAssets: TcxGridLevel
        GridView = tvAssets
      end
    end
  end
  object cxPageControl1: TcxPageControl
    Left = 0
    Top = 368
    Width = 1014
    Height = 313
    Align = alTop
    TabOrder = 4
    Properties.ActivePage = tsBrentwood
    Properties.CustomButtons.Buttons = <>
    ClientRectBottom = 313
    ClientRectRight = 1014
    ClientRectTop = 24
    object tsBrentwood: TcxTabSheet
      Caption = 'Brentwood'
      ImageIndex = 0
      ExplicitLeft = 4
      ExplicitWidth = 1006
      ExplicitHeight = 285
      object pnlITUse: TJvCaptionPanel
        Left = 0
        Top = 0
        Width = 1014
        Height = 289
        Align = alClient
        AutoDrag = False
        Buttons = []
        Caption = 'For IT Use'
        CaptionPosition = dpTop
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clDefault
        CaptionFont.Height = -11
        CaptionFont.Name = 'Tahoma'
        CaptionFont.Style = [fsBold]
        OutlookLook = False
        Resizable = False
        TabOrder = 0
        ExplicitWidth = 1006
        ExplicitHeight = 285
        object lblTech: TLabel
          Left = 255
          Top = 33
          Width = 27
          Height = 13
          Caption = 'Tech:'
        end
        object lblDate: TLabel
          Left = 412
          Top = 33
          Width = 27
          Height = 13
          Caption = 'Date:'
        end
        object lblADUID: TLabel
          Left = 52
          Top = 33
          Width = 61
          Height = 13
          Alignment = taRightJustify
          Caption = 'A.D. User ID'
        end
        object lblPCTID: TLabel
          Left = 21
          Top = 58
          Width = 92
          Height = 13
          Alignment = taRightJustify
          Caption = 'PCT-Today User ID'
        end
        object lblTelNum: TLabel
          Left = 23
          Top = 158
          Width = 90
          Height = 13
          Alignment = taRightJustify
          Caption = 'Telephone Number'
          Visible = False
        end
        object lblEmail: TLabel
          Left = 47
          Top = 108
          Width = 66
          Height = 13
          Alignment = taRightJustify
          Caption = 'Email Account'
        end
        object lblMobileNum: TLabel
          Left = 23
          Top = 132
          Width = 90
          Height = 13
          Alignment = taRightJustify
          Caption = 'Cell Phone Number'
        end
        object Label2: TLabel
          Left = 632
          Top = 255
          Width = 78
          Height = 13
          Caption = 'Completed By'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label7: TLabel
          Left = 72
          Top = 187
          Width = 41
          Height = 13
          Alignment = taRightJustify
          Caption = 'IT Notes'
        end
        object Label8: TLabel
          Left = 17
          Top = 83
          Width = 96
          Height = 13
          Alignment = taRightJustify
          Caption = 'Desk Phone Number'
        end
        object Label9: TLabel
          Left = 575
          Top = 64
          Width = 89
          Height = 13
          Alignment = taRightJustify
          Caption = 'PctToday Shortcut'
        end
        object Label10: TLabel
          Left = 583
          Top = 96
          Width = 81
          Height = 13
          Alignment = taRightJustify
          Caption = 'Printers Installed'
        end
        object Label11: TLabel
          Left = 591
          Top = 127
          Width = 73
          Height = 13
          Alignment = taRightJustify
          Caption = 'Email Signature'
        end
        object Label12: TLabel
          Left = 557
          Top = 159
          Width = 108
          Height = 13
          Alignment = taRightJustify
          Caption = 'P: && S: Drives Created'
        end
        object Label13: TLabel
          Left = 594
          Top = 33
          Width = 70
          Height = 13
          Alignment = taRightJustify
          Caption = 'Desktop Setup'
        end
        object Label14: TLabel
          Left = 678
          Top = 33
          Width = 27
          Height = 13
          Caption = 'Tech:'
        end
        object Label15: TLabel
          Left = 833
          Top = 33
          Width = 27
          Height = 13
          Caption = 'Date:'
        end
        object Label37: TLabel
          Left = 554
          Top = 191
          Width = 110
          Height = 13
          Alignment = taRightJustify
          Caption = 'Seating Chart Updated'
        end
        object edPCTUID: TcxDBTextEdit
          Left = 119
          Top = 54
          DataBinding.DataField = 'PCTUID'
          DataBinding.DataSource = dsMove
          Properties.Alignment.Horz = taCenter
          TabOrder = 3
          Width = 121
        end
        object dePCTUID_DT: TcxDBDateEdit
          Left = 445
          Top = 54
          DataBinding.DataField = 'PCTUID_DT'
          DataBinding.DataSource = dsMove
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yyyy'
          TabOrder = 5
          Width = 82
        end
        object deUID_DT: TcxDBDateEdit
          Left = 445
          Top = 30
          DataBinding.DataField = 'UID_DT'
          DataBinding.DataSource = dsMove
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yyyy'
          TabOrder = 2
          Width = 82
        end
        object edTeleNum: TcxDBTextEdit
          Left = 119
          Top = 155
          DataBinding.DataField = 'TeleNum'
          DataBinding.DataSource = dsMove
          Properties.Alignment.Horz = taCenter
          TabOrder = 9
          Visible = False
          OnEnter = edMobileNumEnter
          Width = 121
        end
        object edEmail: TcxDBTextEdit
          Left = 119
          Top = 104
          DataBinding.DataField = 'Email'
          DataBinding.DataSource = dsMove
          TabOrder = 11
          Width = 121
        end
        object deEmail_DT: TcxDBDateEdit
          Left = 445
          Top = 104
          DataBinding.DataField = 'Email_DT'
          DataBinding.DataSource = dsMove
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yyyy'
          TabOrder = 13
          Width = 82
        end
        object edMobileNum: TcxDBTextEdit
          Left = 118
          Top = 128
          DataBinding.DataField = 'MobileNum'
          DataBinding.DataSource = dsMove
          Properties.Alignment.Horz = taCenter
          TabOrder = 14
          OnEnter = edMobileNumEnter
          Width = 121
        end
        object deMobileNum_DT: TcxDBDateEdit
          Left = 445
          Top = 129
          DataBinding.DataField = 'MobileNum_DT'
          DataBinding.DataSource = dsMove
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yyyy'
          TabOrder = 16
          Width = 82
        end
        object edSysIDTag: TcxDBTextEdit
          Left = 119
          Top = 30
          DataBinding.DataField = 'SysIDTag'
          DataBinding.DataSource = dsMove
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Width = 121
        end
        object deCompleteDT: TcxDBDateEdit
          Left = 866
          Top = 252
          DataBinding.DataField = 'Complete_DT'
          DataBinding.DataSource = dsMove
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yyyy'
          TabOrder = 29
          Width = 82
        end
        object cbUIDTech: TcxDBLookupComboBox
          Left = 288
          Top = 30
          DataBinding.DataField = 'UID_Tech'
          DataBinding.DataSource = dsMove
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsFixedList
          Properties.KeyFieldNames = 'UserID'
          Properties.ListColumns = <
            item
              FieldName = 'FullName'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsTech
          Properties.OnChange = cbUIDTechPropertiesChange
          TabOrder = 1
          Width = 106
        end
        object cbPCTUIDTech: TcxDBLookupComboBox
          Left = 288
          Top = 55
          DataBinding.DataField = 'PCTUID_Tech'
          DataBinding.DataSource = dsMove
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsFixedList
          Properties.KeyFieldNames = 'UserID'
          Properties.ListColumns = <
            item
              FieldName = 'FullName'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsTech
          Properties.OnChange = cbPCTUIDTechPropertiesChange
          TabOrder = 4
          Width = 106
        end
        object cbTeleNumTech: TcxDBLookupComboBox
          Left = 288
          Top = 156
          DataBinding.DataField = 'TeleNum_Tech'
          DataBinding.DataSource = dsMove
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsFixedList
          Properties.KeyFieldNames = 'UserID'
          Properties.ListColumns = <
            item
              FieldName = 'FullName'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsTech
          Properties.OnChange = cbTeleNumTechPropertiesChange
          TabOrder = 10
          Visible = False
          Width = 106
        end
        object cbEmailTech: TcxDBLookupComboBox
          Left = 288
          Top = 105
          DataBinding.DataField = 'Email_Tech'
          DataBinding.DataSource = dsMove
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsFixedList
          Properties.KeyFieldNames = 'UserID'
          Properties.ListColumns = <
            item
              FieldName = 'FullName'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsTech
          Properties.OnChange = cbEmailTechPropertiesChange
          TabOrder = 12
          Width = 106
        end
        object cbMobileNumTech: TcxDBLookupComboBox
          Left = 288
          Top = 130
          DataBinding.DataField = 'MobileNum_Tech'
          DataBinding.DataSource = dsMove
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsFixedList
          Properties.KeyFieldNames = 'UserID'
          Properties.ListColumns = <
            item
              FieldName = 'FullName'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsTech
          Properties.OnChange = cbMobileNumTechPropertiesChange
          TabOrder = 15
          Width = 106
        end
        object cbCompletedBy: TcxDBLookupComboBox
          Left = 716
          Top = 252
          DataBinding.DataField = 'CompletedBy'
          DataBinding.DataSource = dsMove
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsFixedList
          Properties.KeyFieldNames = 'UserID'
          Properties.ListColumns = <
            item
              FieldName = 'FullName'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsTech
          Properties.OnChange = cbCompletedByPropertiesChange
          TabOrder = 28
          Width = 106
        end
        object mITNotes: TcxDBMemo
          Left = 119
          Top = 184
          DataBinding.DataField = 'ITNotes'
          DataBinding.DataSource = dsMove
          TabOrder = 21
          Height = 89
          Width = 408
        end
        object edtDeskPhoneNumber: TcxDBTextEdit
          Left = 119
          Top = 79
          DataBinding.DataField = 'DeskPhoneNumber'
          DataBinding.DataSource = dsMove
          Properties.Alignment.Horz = taCenter
          TabOrder = 6
          OnEnter = edMobileNumEnter
          Width = 121
        end
        object cbDeskPhoneNumberBy: TcxDBLookupComboBox
          Left = 288
          Top = 80
          DataBinding.DataField = 'DeskPhoneNumberBy'
          DataBinding.DataSource = dsMove
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsFixedList
          Properties.KeyFieldNames = 'UserID'
          Properties.ListColumns = <
            item
              FieldName = 'FullName'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsTech
          Properties.OnChange = cbDeskPhoneNumberByPropertiesChange
          TabOrder = 7
          Width = 106
        end
        object edtDeskPhoneNumberDate: TcxDBDateEdit
          Left = 445
          Top = 79
          DataBinding.DataField = 'DeskPhoneNumberDate'
          DataBinding.DataSource = dsMove
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yyyy'
          TabOrder = 8
          Width = 82
        end
        object cbpctTodatShortCutBy: TcxDBLookupComboBox
          Left = 711
          Top = 61
          DataBinding.DataField = 'pctTodatShortCutBy'
          DataBinding.DataSource = dsMove
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsFixedList
          Properties.KeyFieldNames = 'UserID'
          Properties.ListColumns = <
            item
              FieldName = 'FullName'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsTech
          Properties.OnChange = cbpctTodatShortCutByPropertiesChange
          TabOrder = 19
          Width = 106
        end
        object edtpctTodatShortCutDate: TcxDBDateEdit
          Left = 866
          Top = 61
          DataBinding.DataField = 'pctTodatShortCutDate'
          DataBinding.DataSource = dsMove
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yyyy'
          TabOrder = 20
          Width = 82
        end
        object cbPrintersInstalledBy: TcxDBLookupComboBox
          Left = 711
          Top = 93
          DataBinding.DataField = 'PrintersInstalledBy'
          DataBinding.DataSource = dsMove
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsFixedList
          Properties.KeyFieldNames = 'UserID'
          Properties.ListColumns = <
            item
              FieldName = 'FullName'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsTech
          Properties.OnChange = cbPrintersInstalledByPropertiesChange
          TabOrder = 22
          Width = 106
        end
        object edtPrintersInstalledDate: TcxDBDateEdit
          Left = 866
          Top = 93
          DataBinding.DataField = 'PrintersInstalledDate'
          DataBinding.DataSource = dsMove
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yyyy'
          TabOrder = 23
          Width = 82
        end
        object cbEmailSignatureBy: TcxDBLookupComboBox
          Left = 711
          Top = 124
          DataBinding.DataField = 'EmailSignatureBy'
          DataBinding.DataSource = dsMove
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsFixedList
          Properties.KeyFieldNames = 'UserID'
          Properties.ListColumns = <
            item
              FieldName = 'FullName'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsTech
          Properties.OnChange = cbPrintersInstalledByPropertiesChange
          TabOrder = 24
          Width = 106
        end
        object edtEmailSignatureDate: TcxDBDateEdit
          Left = 866
          Top = 124
          DataBinding.DataField = 'EmailSignatureDate'
          DataBinding.DataSource = dsMove
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yyyy'
          TabOrder = 25
          Width = 82
        end
        object cbNetworkDrivesDate: TcxDBLookupComboBox
          Left = 711
          Top = 156
          DataBinding.DataField = 'NetworkDrivesBy'
          DataBinding.DataSource = dsMove
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsFixedList
          Properties.KeyFieldNames = 'UserID'
          Properties.ListColumns = <
            item
              FieldName = 'FullName'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsTech
          Properties.OnChange = cbNetworkDrivesDatePropertiesChange
          TabOrder = 26
          Width = 106
        end
        object edtNetworkDrivesDate: TcxDBDateEdit
          Left = 866
          Top = 156
          DataBinding.DataField = 'NetworkDrivesDate'
          DataBinding.DataSource = dsMove
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yyyy'
          TabOrder = 27
          Width = 82
        end
        object cbDesktopBy: TcxDBLookupComboBox
          Left = 711
          Top = 30
          DataBinding.DataField = 'DesktopBy'
          DataBinding.DataSource = dsMove
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsFixedList
          Properties.KeyFieldNames = 'UserID'
          Properties.ListColumns = <
            item
              FieldName = 'FullName'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsTech
          Properties.OnChange = cbDesktopByPropertiesChange
          TabOrder = 17
          Width = 106
        end
        object edtDesktopDate: TcxDBDateEdit
          Left = 866
          Top = 30
          DataBinding.DataField = 'DesktopDate'
          DataBinding.DataSource = dsMove
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yyyy'
          TabOrder = 18
          Width = 82
        end
        object cbSeatingChartUpdatedBy: TcxDBLookupComboBox
          Left = 711
          Top = 188
          DataBinding.DataField = 'SeatingChartUpdatedBy'
          DataBinding.DataSource = dsMove
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsFixedList
          Properties.KeyFieldNames = 'UserID'
          Properties.ListColumns = <
            item
              FieldName = 'FullName'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsTech
          Properties.OnChange = cbSeatingChartUpdatedByPropertiesChange
          TabOrder = 30
          Width = 106
        end
        object edtSeatingChartUpdatedDate: TcxDBDateEdit
          Left = 866
          Top = 188
          DataBinding.DataField = 'SeatingChartUpdatedDate'
          DataBinding.DataSource = dsMove
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yyyy'
          TabOrder = 31
          Width = 82
        end
        object deTeleNum_DT: TcxDBDateEdit
          Left = 445
          Top = 155
          DataBinding.DataField = 'TeleNum_DT'
          DataBinding.DataSource = dsMove
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yyyy'
          TabOrder = 32
          Visible = False
          Width = 82
        end
      end
    end
    object tsPleasanton: TcxTabSheet
      Caption = 'Pleasanton'
      ImageIndex = 1
      ExplicitLeft = 4
      ExplicitWidth = 1006
      ExplicitHeight = 285
      object JvCaptionPanel1: TJvCaptionPanel
        Left = 0
        Top = 0
        Width = 1014
        Height = 289
        Align = alClient
        AutoDrag = False
        Buttons = []
        Caption = 'For IT Use'
        CaptionPosition = dpTop
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clDefault
        CaptionFont.Height = -11
        CaptionFont.Name = 'Tahoma'
        CaptionFont.Style = [fsBold]
        OutlookLook = False
        Resizable = False
        TabOrder = 0
        ExplicitWidth = 1006
        ExplicitHeight = 285
        object Label16: TLabel
          Left = 263
          Top = 32
          Width = 27
          Height = 13
          Caption = 'Tech:'
        end
        object Label17: TLabel
          Left = 415
          Top = 32
          Width = 27
          Height = 13
          Caption = 'Date:'
        end
        object Label18: TLabel
          Left = 52
          Top = 32
          Width = 61
          Height = 13
          Alignment = taRightJustify
          Caption = 'A.D. User ID'
        end
        object Label19: TLabel
          Left = 21
          Top = 57
          Width = 92
          Height = 13
          Alignment = taRightJustify
          Caption = 'PCT-Today User ID'
        end
        object Label20: TLabel
          Left = 62
          Top = 83
          Width = 51
          Height = 13
          Alignment = taRightJustify
          Caption = 'Door Code'
        end
        object Label21: TLabel
          Left = 63
          Top = 108
          Width = 50
          Height = 13
          Alignment = taRightJustify
          Caption = 'Cell Phone'
        end
        object Label22: TLabel
          Left = 17
          Top = 134
          Width = 96
          Height = 13
          Alignment = taRightJustify
          Caption = 'Cellphone Signature'
        end
        object Label23: TLabel
          Left = 632
          Top = 257
          Width = 78
          Height = 13
          Caption = 'Completed By'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label24: TLabel
          Left = 72
          Top = 187
          Width = 41
          Height = 13
          Alignment = taRightJustify
          Caption = 'IT Notes'
        end
        object Label25: TLabel
          Left = 39
          Top = 160
          Width = 74
          Height = 13
          Alignment = taRightJustify
          Caption = 'Office365 Apps'
        end
        object Label26: TLabel
          Left = 605
          Top = 56
          Width = 59
          Height = 13
          Alignment = taRightJustify
          Caption = 'Ring Central'
        end
        object Label27: TLabel
          Left = 584
          Top = 155
          Width = 81
          Height = 13
          Alignment = taRightJustify
          Caption = 'Printers Installed'
        end
        object Label28: TLabel
          Left = 591
          Top = 81
          Width = 73
          Height = 13
          Alignment = taRightJustify
          Caption = 'Email Signature'
        end
        object Label29: TLabel
          Left = 556
          Top = 179
          Width = 108
          Height = 13
          Alignment = taRightJustify
          Caption = 'P: && S: Drives Created'
        end
        object Label30: TLabel
          Left = 592
          Top = 32
          Width = 72
          Height = 13
          Alignment = taRightJustify
          Caption = 'Adobe Acrobat'
        end
        object Label31: TLabel
          Left = 683
          Top = 32
          Width = 27
          Height = 13
          Caption = 'Tech:'
        end
        object Label32: TLabel
          Left = 839
          Top = 32
          Width = 27
          Height = 13
          Caption = 'Date:'
        end
        object Label33: TLabel
          Left = 600
          Top = 204
          Width = 64
          Height = 13
          Alignment = taRightJustify
          Caption = 'Closing Room'
        end
        object Label34: TLabel
          Left = 557
          Top = 105
          Width = 107
          Height = 13
          Alignment = taRightJustify
          Caption = 'Desktop/Laptop Setup'
        end
        object Label35: TLabel
          Left = 575
          Top = 130
          Width = 89
          Height = 13
          Alignment = taRightJustify
          Caption = 'PctToday Shortcut'
        end
        object Label38: TLabel
          Left = 554
          Top = 229
          Width = 110
          Height = 13
          Alignment = taRightJustify
          Caption = 'Seating Chart Updated'
        end
        object edtPCTUID: TcxDBTextEdit
          Left = 119
          Top = 54
          DataBinding.DataField = 'PCTUID'
          DataBinding.DataSource = dsMove
          TabOrder = 3
          Width = 121
        end
        object edtPCTUIDDate: TcxDBDateEdit
          Left = 448
          Top = 54
          DataBinding.DataField = 'PCTUID_DT'
          DataBinding.DataSource = dsMove
          Properties.Alignment.Horz = taCenter
          TabOrder = 5
          Width = 75
        end
        object edtUIDDate: TcxDBDateEdit
          Left = 448
          Top = 29
          DataBinding.DataField = 'UID_DT'
          DataBinding.DataSource = dsMove
          Properties.Alignment.Horz = taCenter
          TabOrder = 2
          Width = 75
        end
        object edtDoorCode: TcxDBTextEdit
          Left = 119
          Top = 80
          DataBinding.DataField = 'DoorCode'
          DataBinding.DataSource = dsMove
          TabOrder = 6
          Width = 121
        end
        object edtDoorCodeDate: TcxDBDateEdit
          Left = 448
          Top = 80
          DataBinding.DataField = 'DoorCodeDate'
          DataBinding.DataSource = dsMove
          Properties.Alignment.Horz = taCenter
          TabOrder = 8
          Width = 75
        end
        object edtMobileNumDatePleasanton: TcxDBDateEdit
          Left = 448
          Top = 105
          DataBinding.DataField = 'MobileNum_DT'
          DataBinding.DataSource = dsMove
          Properties.Alignment.Horz = taCenter
          TabOrder = 11
          Width = 75
        end
        object CellPhoneSignatureDate: TcxDBDateEdit
          Left = 448
          Top = 131
          DataBinding.DataField = 'CellPhoneSignatureDate'
          DataBinding.DataSource = dsMove
          Properties.Alignment.Horz = taCenter
          TabOrder = 13
          Width = 75
        end
        object edtSysIDTag: TcxDBTextEdit
          Left = 119
          Top = 29
          DataBinding.DataField = 'SysIDTag'
          DataBinding.DataSource = dsMove
          TabOrder = 0
          Width = 121
        end
        object edtCompleteDatePleasanton: TcxDBDateEdit
          Left = 872
          Top = 254
          DataBinding.DataField = 'Complete_DT'
          DataBinding.DataSource = dsMove
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          TabOrder = 36
          Width = 75
        end
        object cbUIDTechBy: TcxDBLookupComboBox
          Left = 296
          Top = 29
          DataBinding.DataField = 'UID_Tech'
          DataBinding.DataSource = dsMove
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsFixedList
          Properties.KeyFieldNames = 'UserID'
          Properties.ListColumns = <
            item
              FieldName = 'FullName'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsTech
          Properties.OnChange = cbUIDTechPropertiesChange
          TabOrder = 1
          Width = 106
        end
        object cbPCTUIDTechBy: TcxDBLookupComboBox
          Left = 296
          Top = 54
          DataBinding.DataField = 'PCTUID_Tech'
          DataBinding.DataSource = dsMove
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsFixedList
          Properties.KeyFieldNames = 'UserID'
          Properties.ListColumns = <
            item
              FieldName = 'FullName'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsTech
          Properties.OnChange = cbPCTUIDTechPropertiesChange
          TabOrder = 4
          Width = 106
        end
        object cbDoorCodeBy: TcxDBLookupComboBox
          Left = 296
          Top = 80
          DataBinding.DataField = 'DoorCodeBy'
          DataBinding.DataSource = dsMove
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsFixedList
          Properties.KeyFieldNames = 'UserID'
          Properties.ListColumns = <
            item
              FieldName = 'FullName'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsTech
          Properties.OnChange = cbDoorCodeByPropertiesChange
          TabOrder = 7
          Width = 106
        end
        object cbMobileNumTechPleasanton: TcxDBLookupComboBox
          Left = 296
          Top = 105
          DataBinding.DataField = 'MobileNum_Tech'
          DataBinding.DataSource = dsMove
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsFixedList
          Properties.KeyFieldNames = 'UserID'
          Properties.ListColumns = <
            item
              FieldName = 'FullName'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsTech
          Properties.OnChange = cbMobileNumTechPleasantonPropertiesChange
          TabOrder = 10
          Width = 106
        end
        object cbCellPhoneSignatureBy: TcxDBLookupComboBox
          Left = 296
          Top = 131
          DataBinding.DataField = 'CellPhoneSignatureBy'
          DataBinding.DataSource = dsMove
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsFixedList
          Properties.KeyFieldNames = 'UserID'
          Properties.ListColumns = <
            item
              FieldName = 'FullName'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsTech
          Properties.OnChange = cbCellPhoneSignatureByPropertiesChange
          TabOrder = 12
          Width = 106
        end
        object cbCompletedByPleasanton: TcxDBLookupComboBox
          Left = 716
          Top = 254
          DataBinding.DataField = 'CompletedBy'
          DataBinding.DataSource = dsMove
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsFixedList
          Properties.KeyFieldNames = 'UserID'
          Properties.ListColumns = <
            item
              FieldName = 'FullName'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsTech
          Properties.OnChange = cbCompletedByPropertiesChange
          TabOrder = 35
          Width = 106
        end
        object mITNotesPleasanton: TcxDBMemo
          Left = 119
          Top = 184
          DataBinding.DataField = 'ITNotes'
          DataBinding.DataSource = dsMove
          TabOrder = 16
          Height = 89
          Width = 404
        end
        object cbOffice365AppsBy: TcxDBLookupComboBox
          Left = 296
          Top = 157
          DataBinding.DataField = 'Office365AppsBy'
          DataBinding.DataSource = dsMove
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsFixedList
          Properties.KeyFieldNames = 'UserID'
          Properties.ListColumns = <
            item
              FieldName = 'FullName'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsTech
          Properties.OnChange = cbOffice365AppsByPropertiesChange
          TabOrder = 14
          Width = 106
        end
        object Office365AppsDate: TcxDBDateEdit
          Left = 448
          Top = 157
          DataBinding.DataField = 'Office365AppsDate'
          DataBinding.DataSource = dsMove
          Properties.Alignment.Horz = taCenter
          TabOrder = 15
          Width = 75
        end
        object cbRingCentralBy: TcxDBLookupComboBox
          Left = 716
          Top = 53
          DataBinding.DataField = 'RingCentralBy'
          DataBinding.DataSource = dsMove
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsFixedList
          Properties.KeyFieldNames = 'UserID'
          Properties.ListColumns = <
            item
              FieldName = 'FullName'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsTech
          Properties.OnChange = cbRingCentralByPropertiesChange
          TabOrder = 19
          Width = 106
        end
        object edtRingCentralDate: TcxDBDateEdit
          Left = 872
          Top = 53
          DataBinding.DataField = 'RingCentralDate'
          DataBinding.DataSource = dsMove
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          TabOrder = 20
          Width = 75
        end
        object cbPrintersInstalledByPleasanton: TcxDBLookupComboBox
          Left = 716
          Top = 152
          DataBinding.DataField = 'PrintersInstalledBy'
          DataBinding.DataSource = dsMove
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsFixedList
          Properties.KeyFieldNames = 'UserID'
          Properties.ListColumns = <
            item
              FieldName = 'FullName'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsTech
          Properties.OnChange = cbPrintersInstalledByPropertiesChange
          TabOrder = 27
          Width = 106
        end
        object edtPrintersInstalledDatePleasanton: TcxDBDateEdit
          Left = 872
          Top = 152
          DataBinding.DataField = 'PrintersInstalledDate'
          DataBinding.DataSource = dsMove
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          TabOrder = 28
          Width = 75
        end
        object cbEmailSignatureByPleasanton: TcxDBLookupComboBox
          Left = 716
          Top = 78
          DataBinding.DataField = 'EmailSignatureBy'
          DataBinding.DataSource = dsMove
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsFixedList
          Properties.KeyFieldNames = 'UserID'
          Properties.ListColumns = <
            item
              FieldName = 'FullName'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsTech
          Properties.OnChange = cbPrintersInstalledByPropertiesChange
          TabOrder = 21
          Width = 106
        end
        object edtEmailSignatureDatePleasanton: TcxDBDateEdit
          Left = 872
          Top = 78
          DataBinding.DataField = 'EmailSignatureDate'
          DataBinding.DataSource = dsMove
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          TabOrder = 22
          Width = 75
        end
        object cbNetworkDrivesByPleasanton: TcxDBLookupComboBox
          Left = 716
          Top = 176
          DataBinding.DataField = 'NetworkDrivesBy'
          DataBinding.DataSource = dsMove
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsFixedList
          Properties.KeyFieldNames = 'UserID'
          Properties.ListColumns = <
            item
              FieldName = 'FullName'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsTech
          Properties.OnChange = cbNetworkDrivesDatePropertiesChange
          TabOrder = 29
          Width = 106
        end
        object edtNetworkDrivesDatePleasanton: TcxDBDateEdit
          Left = 872
          Top = 176
          DataBinding.DataField = 'NetworkDrivesDate'
          DataBinding.DataSource = dsMove
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          TabOrder = 30
          Width = 75
        end
        object cbAdobeAcrobatBy: TcxDBLookupComboBox
          Left = 716
          Top = 29
          DataBinding.DataField = 'AdobeAcrobatBy'
          DataBinding.DataSource = dsMove
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsFixedList
          Properties.KeyFieldNames = 'UserID'
          Properties.ListColumns = <
            item
              FieldName = 'FullName'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsTech
          Properties.OnChange = cbAdobeAcrobatByPropertiesChange
          TabOrder = 17
          Width = 106
        end
        object edtAdobeAcrobatDate: TcxDBDateEdit
          Left = 872
          Top = 29
          DataBinding.DataField = 'AdobeAcrobatDate'
          DataBinding.DataSource = dsMove
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          TabOrder = 18
          Width = 75
        end
        object edtMobileNumPleasanton: TcxDBTextEdit
          Left = 119
          Top = 105
          DataBinding.DataField = 'MobileNum'
          DataBinding.DataSource = dsMove
          TabOrder = 9
          OnEnter = edMobileNumEnter
          Width = 121
        end
        object cbClosingRoomBy: TcxDBLookupComboBox
          Left = 716
          Top = 201
          DataBinding.DataField = 'ClosingRoomBy'
          DataBinding.DataSource = dsMove
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsFixedList
          Properties.KeyFieldNames = 'UserID'
          Properties.ListColumns = <
            item
              FieldName = 'FullName'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsTech
          Properties.OnChange = cbClosingRoomByPropertiesChange
          TabOrder = 31
          Width = 106
        end
        object edtClosingRoomDate: TcxDBDateEdit
          Left = 872
          Top = 201
          DataBinding.DataField = 'ClosingRoomDate'
          DataBinding.DataSource = dsMove
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          TabOrder = 32
          Width = 75
        end
        object cbDesktopByPleasanton: TcxDBLookupComboBox
          Left = 716
          Top = 102
          DataBinding.DataField = 'DesktopBy'
          DataBinding.DataSource = dsMove
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsFixedList
          Properties.KeyFieldNames = 'UserID'
          Properties.ListColumns = <
            item
              FieldName = 'FullName'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsTech
          Properties.OnChange = cbDesktopByPropertiesChange
          TabOrder = 23
          Width = 106
        end
        object edtDesktopDatePleasanton: TcxDBDateEdit
          Left = 872
          Top = 102
          DataBinding.DataField = 'DesktopDate'
          DataBinding.DataSource = dsMove
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          TabOrder = 24
          Width = 75
        end
        object cbpctTodatShortCutByPleasanton: TcxDBLookupComboBox
          Left = 716
          Top = 127
          DataBinding.DataField = 'pctTodatShortCutBy'
          DataBinding.DataSource = dsMove
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsFixedList
          Properties.KeyFieldNames = 'UserID'
          Properties.ListColumns = <
            item
              FieldName = 'FullName'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsTech
          Properties.OnChange = cbpctTodatShortCutByPropertiesChange
          TabOrder = 25
          Width = 106
        end
        object edtpctTodatShortCutDatePleasanton: TcxDBDateEdit
          Left = 872
          Top = 127
          DataBinding.DataField = 'pctTodatShortCutDate'
          DataBinding.DataSource = dsMove
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          TabOrder = 26
          Width = 75
        end
        object cbSeatingChartUpdatedByPleasanton: TcxDBLookupComboBox
          Left = 716
          Top = 226
          DataBinding.DataField = 'SeatingChartUpdatedBy'
          DataBinding.DataSource = dsMove
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsFixedList
          Properties.KeyFieldNames = 'UserID'
          Properties.ListColumns = <
            item
              FieldName = 'FullName'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsTech
          Properties.OnChange = cbSeatingChartUpdatedByPropertiesChange
          TabOrder = 33
          Width = 106
        end
        object edtSeatingChartUpdatedDatePlesanton: TcxDBDateEdit
          Left = 872
          Top = 226
          DataBinding.DataField = 'SeatingChartUpdatedDate'
          DataBinding.DataSource = dsMove
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          TabOrder = 34
          Width = 75
        end
      end
    end
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link2
    Version = 0
    Left = 285
    Top = 12
    PixelsPerInch = 96
    object dxComponentPrinter1Link2: TdxCustomContainerReportLink
      Active = True
      Component = Owner
      PageNumberFormat = pnfNumeral
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.GrayShading = True
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 500
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 45764.527771921300000000
      ShrinkToPageWidth = True
      TimeFormat = 0
      PixelsPerInch = 96
      BuiltInReportLink = True
      HiddenComponents = {}
      ExcludedComponents = {}
      AggregatedReportLinks = {}
    end
  end
  object dsMove: TDataSource
    DataSet = datMove
    Left = 400
    Top = 81
  end
  object ActionList1: TActionList
    Images = dmHelpDeskRequest.imgList
    OnUpdate = ActionList1Update
    Left = 260
    Top = 12
    object acSave: TAction
      Caption = 'Save'
      Hint = 'Save Change'
      ImageIndex = 11
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Caption = 'Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 12
      OnExecute = acCancelExecute
    end
  end
  object dsEmployees: TDataSource
    DataSet = qryEmployees
    Left = 135
    Top = 104
  end
  object dsRequestBy: TDataSource
    DataSet = qryRequestBy
    Left = 905
    Top = 304
  end
  object dsTech: TDataSource
    DataSet = qryTech
    Left = 536
    Top = 231
  end
  object datMove: TFDQuery
    AfterOpen = datMoveAfterOpen
    BeforePost = datMoveBeforePost
    AfterPost = datMoveAfterPost
    OnNewRecord = datMoveNewRecord
    Connection = dmHelpDeskRequest.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM NewUserMove'
      'WHERE ID = :ID')
    Left = 368
    Top = 81
    ParamData = <
      item
        Name = 'ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryRequestBy: TFDQuery
    Connection = dmHelpDeskRequest.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9'E.ID'
      #9',E.FullName'
      #9',E.FirstName'
      #9',E.LastName'
      #9',E.DepartmentID'
      #9',E.MainDepartmentID'
      'FROM HR.dbo.Employees E'
      'WHERE E.StatusID = 1 '
      'ORDER BY E.FullName')
    Left = 872
    Top = 305
  end
  object qryEmployees: TFDQuery
    Connection = dmHelpDeskRequest.conMPCS
    SQL.Strings = (
      'SELECT '
      #9'E.ID'
      #9',E.FullName'
      #9',E.FirstName'
      #9',E.LastName'
      #9',E.ManagerID'
      #9',M.FullName AS Manager'
      #9',E.JobTitleID'
      #9',JT.FriendlyName AS Title'
      #9',E.MainDepartmentID'
      #9',E.DepartmentID'
      #9',D.FriendlyName AS Department'
      'FROM HR.dbo.Employees E'
      #9'LEFT OUTER JOIN HR.dbo.Employees M ON M.ID = E.ManagerID'
      #9'LEFT OUTER JOIN HR.dbo.JobTitles JT ON JT.ID = E.JobTitleID '
      #9'LEFT OUTER JOIN HR.dbo.Departments D ON D.ID = E.DepartmentID'
      'WHERE E.StatusID = 5'
      'ORDER BY E.FullName')
    Left = 104
    Top = 105
  end
  object qryAllowHelpdesk: TFDQuery
    Connection = dmHelpDeskRequest.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT'
      #9' UserID'
      #9',ISNULL(AllowHelpDesk,0) AS AllowHelpDesk'
      'FROM [gasBinder].[dbo].[Users]'
      'WHERE UserID = :UserID')
    Left = 784
    Top = 233
    ParamData = <
      item
        Name = 'USERID'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryTicketCount: TFDQuery
    Connection = dmHelpDeskRequest.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT COUNT(*) TicketCount'
      'FROM Helpdesk'
      'WHERE NewHireID = :HewHireID')
    Left = 816
    Top = 233
    ParamData = <
      item
        Name = 'HEWHIREID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryIsHelpdesk: TFDQuery
    Connection = dmHelpDeskRequest.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT COUNT(*) AS IsHelpDesk'
      'FROM gasBinder.dbo.Users '
      'WHERE AllowHelpDesk = '#39'True'#39
      #9'AND UserID = :UserID')
    Left = 752
    Top = 233
    ParamData = <
      item
        Name = 'USERID'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryTech: TFDQuery
    Connection = dmHelpDeskRequest.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT DISTINCT FullName, UserID'
      'FROM gasBinder.dbo.Users '
      'WHERE AllowHelpDesk = '#39'True'#39
      'ORDER BY FullName')
    Left = 504
    Top = 231
  end
  object spSendSQLEmail: TFDStoredProc
    Connection = dmHelpDeskRequest.conMPCS
    StoredProcName = 'mpcs.dbo.spSendSQLEmail'
    Left = 752
    Top = 289
    ParamData = <
      item
        Position = 1
        Name = '@RETURN_VALUE'
        DataType = ftInteger
        ParamType = ptResult
      end
      item
        Position = 2
        Name = '@USER'
        DataType = ftMemo
        ParamType = ptInput
        Size = 2147483647
      end
      item
        Position = 3
        Name = '@RECIPIENTS'
        DataType = ftMemo
        ParamType = ptInput
        Size = 2147483647
      end
      item
        Position = 4
        Name = '@SUBJECT'
        DataType = ftMemo
        ParamType = ptInput
        Size = 2147483647
      end
      item
        Position = 5
        Name = '@HTMLBODY'
        DataType = ftMemo
        ParamType = ptInput
        Size = 2147483647
      end
      item
        Position = 6
        Name = '@ATTACHMENT'
        DataType = ftMemo
        ParamType = ptInput
        Size = 2147483647
      end>
  end
  object qryAssets: TFDQuery
    Connection = dmHelpDeskRequest.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT L.*'
      #9',S.Description AS AssetStatus'
      'FROM ITAssetsV2.dbo.vAssetHardwareList L'
      #9'LEFT OUTER JOIN  [ITAssetsV2].dbo.Status S ON S.ID = L.StatusID'
      'WHERE L.FullName = :FullName')
    Left = 704
    Top = 751
    ParamData = <
      item
        Name = 'FULLNAME'
        DataType = ftString
        ParamType = ptInput
        Value = 'David Thomson'
      end>
  end
  object dsAssets: TDataSource
    DataSet = qryAssets
    Left = 744
    Top = 751
  end
  object pmAssetRefresh: TPopupMenu
    Left = 248
    Top = 744
    object Refresh1: TMenuItem
      Caption = 'Refresh'
      OnClick = Refresh1Click
    end
  end
  object updHRComplete: TFDCommand
    Connection = dmHelpDeskRequest.conMPCS
    CommandText.Strings = (
      'DECLARE @NEWUSERMOVEID INT = :NewUserMoveID'
      'DECLARE @USERID VARCHAR(50) = :UserID'
      'UPDATE HR.dbo.NewEmployeeRequests'
      #9'SET CompleteDate = GETDATE(), CompleteBy = @USERID'
      'WHERE NewUserMoveID = @NEWUSERMOVEID'
      #9'AND CompleteDate IS NULL')
    ParamData = <
      item
        Name = 'NEWUSERMOVEID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'USERID'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
    Left = 580
    Top = 632
  end
  object qryPctTodayMimic: TFDQuery
    Connection = dmHelpDeskRequest.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT ID'
      #9',FullName'
      #9',PCTUserID'
      'FROM HR.dbo.vEmployeeList'
      'WHERE PCTUserID IS NOT NULL'
      'ORDER BY FullName')
    Left = 736
    Top = 63
  end
  object dsPctTodayMimic: TDataSource
    DataSet = qryPctTodayMimic
    Left = 768
    Top = 63
  end
  object qryFolderAccessMimic: TFDQuery
    Connection = dmHelpDeskRequest.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT ID'
      #9',FullName'
      'FROM HR.dbo.vEmployeeList'
      'ORDER BY FullName')
    Left = 800
    Top = 63
  end
  object dsFolderAccessMimic: TDataSource
    DataSet = qryFolderAccessMimic
    Left = 832
    Top = 63
  end
end

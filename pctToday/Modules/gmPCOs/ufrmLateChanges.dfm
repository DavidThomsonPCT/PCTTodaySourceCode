object frmLateChanges: TfrmLateChanges
  Left = 0
  Top = 0
  Caption = 'Late Changes'
  ClientHeight = 880
  ClientWidth = 743
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Menu = MainMenu1
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnShow = FormShow
  TextHeight = 15
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 743
    Height = 41
    Align = alTop
    TabOrder = 0
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 133
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmPCOs.ButtonImageList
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
      object btnAdmin: TToolButton
        Left = 94
        Top = 0
        Caption = 'btnAdmin'
        ImageIndex = 12
        Style = tbsCheck
        OnClick = btnAdminClick
      end
    end
    object btnProjectSetup: TButton
      Left = 140
      Top = 10
      Width = 120
      Height = 25
      Caption = 'Project Setup'
      TabOrder = 1
      OnClick = btnProjectSetupClick
    end
    object btnProjectPCOs: TButton
      Left = 281
      Top = 10
      Width = 120
      Height = 25
      Caption = 'Project PCOs'
      TabOrder = 2
      OnClick = btnProjectPCOsClick
    end
    object btnProjectFolderLink: TButton
      Left = 422
      Top = 10
      Width = 120
      Height = 25
      Caption = 'Project Folder Link'
      TabOrder = 3
      OnClick = btnProjectFolderLinkClick
    end
    object btnJobFolderLink: TButton
      Left = 564
      Top = 10
      Width = 120
      Height = 25
      Caption = 'Job Folder Link'
      TabOrder = 4
      OnClick = btnJobFolderLinkClick
    end
  end
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 743
    Height = 114
    Align = alTop
    AutoDrag = False
    Buttons = []
    Caption = 'Lot Information'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object cxLabel2: TcxLabel
      Left = 21
      Top = 24
      Caption = 'Project Name'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 0
      AnchorX = 97
    end
    object edtProjectName: TcxDBTextEdit
      Left = 103
      Top = 23
      DataBinding.DataField = 'ProjectName'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 205
    end
    object cxLabel5: TcxLabel
      Left = 56
      Top = 53
      Caption = 'Builder'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 2
      AnchorX = 97
    end
    object edtBuilderName: TcxDBTextEdit
      Left = 103
      Top = 52
      DataBinding.DataField = 'BuilderName'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 205
    end
    object cxLabel1: TcxLabel
      Left = 368
      Top = 24
      Caption = 'Job #'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 4
      AnchorX = 400
    end
    object edtJobNum: TcxDBTextEdit
      Left = 406
      Top = 23
      DataBinding.DataField = 'JobNum'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 89
    end
    object cxLabel8: TcxLabel
      Left = 560
      Top = 24
      Caption = 'PCO #'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 6
      AnchorX = 598
    end
    object cbPCOID: TcxDBLookupComboBox
      Left = 604
      Top = 23
      DataBinding.DataField = 'PCOID'
      DataBinding.DataSource = dsProductionData
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'PCONumber'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsPCONumbers
      StyleDisabled.TextColor = clWindowText
      TabOrder = 7
      Width = 90
    end
    object cxLabel3: TcxLabel
      Left = 369
      Top = 53
      Caption = 'Lot #'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 8
      AnchorX = 400
    end
    object edtLotNum: TcxDBTextEdit
      Left = 406
      Top = 52
      DataBinding.DataField = 'Lot_Num'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taLeftJustify
      StyleDisabled.TextColor = clWindowText
      TabOrder = 9
      Width = 89
    end
    object cxLabel4: TcxLabel
      Left = 373
      Top = 81
      Caption = 'Plan'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 10
      AnchorX = 400
    end
    object edtPlan: TcxDBTextEdit
      Left = 406
      Top = 81
      DataBinding.DataField = 'Plan'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 11
      Width = 89
    end
    object cxLabel15: TcxLabel
      Left = 19
      Top = 81
      Caption = 'Original Stage'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 12
      AnchorX = 97
    end
    object edtFinalizedStage: TcxDBTextEdit
      Left = 103
      Top = 81
      DataBinding.DataField = 'FinalizedStage'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 13
      Width = 205
    end
  end
  object JvCaptionPanel2: TJvCaptionPanel
    Left = 0
    Top = 155
    Width = 743
    Height = 725
    Align = alClient
    AutoDrag = False
    Buttons = []
    Caption = 'Late Changes'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    object GroupBox1: TGroupBox
      Left = 19
      Top = 48
      Width = 695
      Height = 158
      Caption = 'Late Change Request'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      object cxLabel10: TcxLabel
        Left = 43
        Top = 21
        ParentCustomHint = False
        Caption = 'Date'
        ParentColor = False
        ParentFont = False
        ParentShowHint = False
        ShowHint = False
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -12
        Style.Font.Name = 'Segoe UI'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 0
        AnchorX = 71
      end
      object cxLabel11: TcxLabel
        Left = 8
        Top = 50
        ParentCustomHint = False
        Caption = 'Comments'
        ParentColor = False
        ParentFont = False
        ParentShowHint = False
        ShowHint = False
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -12
        Style.Font.Name = 'Segoe UI'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 1
        AnchorX = 71
      end
      object cxLabel12: TcxLabel
        Left = 539
        Top = 21
        ParentCustomHint = False
        Caption = 'By'
        ParentColor = False
        ParentFont = False
        ParentShowHint = False
        ShowHint = False
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -12
        Style.Font.Name = 'Segoe UI'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 2
        AnchorX = 556
      end
      object edtLateChangeRequestDate: TcxDBDateEdit
        Left = 77
        Top = 20
        ParentCustomHint = False
        DataBinding.DataField = 'LateChangeRequestDate'
        DataBinding.DataSource = dsProductionData
        ParentFont = False
        ParentShowHint = False
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yy'
        Properties.OnChange = edtLateChangeRequestDatePropertiesChange
        ShowHint = False
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -12
        Style.Font.Name = 'Segoe UI'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        TabOrder = 3
        Width = 95
      end
      object edtLateChangeRequestBy: TcxDBTextEdit
        Left = 562
        Top = 20
        ParentCustomHint = False
        DataBinding.DataField = 'LateChangeRequestBy'
        DataBinding.DataSource = dsProductionData
        Enabled = False
        ParentFont = False
        ParentShowHint = False
        Properties.Alignment.Horz = taCenter
        ShowHint = False
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -12
        Style.Font.Name = 'Segoe UI'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        StyleDisabled.TextColor = clWindowText
        TabOrder = 4
        Width = 115
      end
      object mLateChangeComments: TcxDBMemo
        Left = 77
        Top = 49
        ParentCustomHint = False
        DataBinding.DataField = 'LateChangeComments'
        DataBinding.DataSource = dsProductionData
        ParentFont = False
        ParentShowHint = False
        Properties.ScrollBars = ssVertical
        ShowHint = False
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -12
        Style.Font.Name = 'Segoe UI'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        TabOrder = 5
        Height = 101
        Width = 600
      end
    end
    object cxLabel9: TcxLabel
      Left = 24
      Top = 24
      Caption = 'Late Change Category'
      TabOrder = 1
    end
    object cbLateChangeCategoryID: TcxDBLookupComboBox
      Left = 151
      Top = 23
      DataBinding.DataField = 'LateChangeCategoryID'
      DataBinding.DataSource = dsProductionData
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'Description'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsLateChangeCategories
      TabOrder = 2
      Width = 330
    end
    object gbComplete: TGroupBox
      Left = 19
      Top = 603
      Width = 695
      Height = 111
      Caption = 'Late Change Complete'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 3
      object cxLabel13: TcxLabel
        Left = 43
        Top = 21
        ParentCustomHint = False
        Caption = 'Date'
        ParentColor = False
        ParentFont = False
        ParentShowHint = False
        ShowHint = False
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -12
        Style.Font.Name = 'Segoe UI'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 0
        AnchorX = 71
      end
      object edtLateChangeCompleteDate: TcxDBDateEdit
        Left = 77
        Top = 20
        ParentCustomHint = False
        DataBinding.DataField = 'LateChangeCompleteDate'
        DataBinding.DataSource = dsProductionData
        ParentFont = False
        ParentShowHint = False
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Properties.OnChange = edtLateChangeCompleteDatePropertiesChange
        ShowHint = False
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -12
        Style.Font.Name = 'Segoe UI'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        TabOrder = 1
        Width = 95
      end
      object cxLabel14: TcxLabel
        Left = 537
        Top = 21
        ParentCustomHint = False
        Caption = 'By'
        ParentColor = False
        ParentFont = False
        ParentShowHint = False
        ShowHint = False
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -12
        Style.Font.Name = 'Segoe UI'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 2
        AnchorX = 554
      end
      object edtLateChangeCompleteBy: TcxDBTextEdit
        Left = 560
        Top = 20
        ParentCustomHint = False
        DataBinding.DataField = 'LateChangeCompleteBy'
        DataBinding.DataSource = dsProductionData
        Enabled = False
        ParentFont = False
        ParentShowHint = False
        Properties.Alignment.Horz = taCenter
        ShowHint = False
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -12
        Style.Font.Name = 'Segoe UI'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        StyleDisabled.TextColor = clWindowText
        TabOrder = 3
        Width = 115
      end
      object cxLabel19: TcxLabel
        Left = 8
        Top = 50
        ParentCustomHint = False
        Caption = 'Comments'
        ParentColor = False
        ParentFont = False
        ParentShowHint = False
        ShowHint = False
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -12
        Style.Font.Name = 'Segoe UI'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 4
        AnchorX = 71
      end
      object mLateChangeCompleteComments: TcxDBMemo
        Left = 77
        Top = 49
        ParentCustomHint = False
        DataBinding.DataField = 'LateChangeCompleteComments'
        DataBinding.DataSource = dsProductionData
        ParentFont = False
        ParentShowHint = False
        ShowHint = False
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -12
        Style.Font.Name = 'Segoe UI'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        TabOrder = 5
        Height = 57
        Width = 600
      end
    end
    object GroupBox3: TGroupBox
      Left = 21
      Top = 215
      Width = 693
      Height = 382
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 4
      object pnlCabinetDesign: TPanel
        Left = 2
        Top = 17
        Width = 689
        Height = 60
        Align = alTop
        BevelOuter = bvNone
        TabOrder = 0
        object ckCabinetDesign: TcxDBCheckBox
          Left = 9
          Top = 8
          ParentCustomHint = False
          BiDiMode = bdLeftToRight
          Caption = 'Cabinet Design'
          DataBinding.DataField = 'CabinetDesign'
          DataBinding.DataSource = dsDepartments
          ParentBackground = False
          ParentBiDiMode = False
          ParentColor = False
          ParentFont = False
          ParentShowHint = False
          Properties.NullStyle = nssUnchecked
          ShowHint = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.TransparentBorder = False
          Style.IsFontAssigned = True
          TabOrder = 0
        end
        object ckCabinetDesignComplete: TcxDBCheckBox
          Left = 9
          Top = 34
          ParentCustomHint = False
          BiDiMode = bdLeftToRight
          Caption = 'Complete'
          DataBinding.DataField = 'CabinetDesignComplete'
          DataBinding.DataSource = dsDepartments
          ParentBackground = False
          ParentBiDiMode = False
          ParentColor = False
          ParentFont = False
          ParentShowHint = False
          Properties.NullStyle = nssUnchecked
          ShowHint = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = []
          Style.TransparentBorder = False
          Style.IsFontAssigned = True
          TabOrder = 1
        end
        object mCabinetDesignComments: TcxDBMemo
          Left = 155
          Top = 2
          DataBinding.DataField = 'CabinetDesignComments'
          DataBinding.DataSource = dsDepartments
          TabOrder = 2
          Height = 57
          Width = 360
        end
        object cxLabel16: TcxLabel
          Left = 528
          Top = 8
          Caption = 'Date'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = []
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taRightJustify
          TabOrder = 3
          AnchorX = 556
        end
        object edtCabinetDesignCompleteDate: TcxDBDateEdit
          Left = 562
          Top = 7
          DataBinding.DataField = 'CabinetDesignCompleteDate'
          DataBinding.DataSource = dsDepartments
          Enabled = False
          ParentFont = False
          Properties.Alignment.Horz = taCenter
          Properties.ShowTime = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = []
          Style.IsFontAssigned = True
          StyleDisabled.Color = clBtnFace
          StyleDisabled.TextColor = clWindowText
          TabOrder = 4
          Width = 115
        end
        object cxLabel17: TcxLabel
          Left = 539
          Top = 34
          Caption = 'By'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = []
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taRightJustify
          TabOrder = 5
          AnchorX = 556
        end
        object edtCabinetDesignCompleteBy: TcxDBTextEdit
          Left = 562
          Top = 33
          DataBinding.DataField = 'CabinetDesignCompleteBy'
          DataBinding.DataSource = dsDepartments
          Enabled = False
          ParentFont = False
          Properties.Alignment.Horz = taCenter
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = []
          Style.IsFontAssigned = True
          StyleDisabled.Color = clBtnFace
          StyleDisabled.TextColor = clWindowText
          TabOrder = 6
          Width = 115
        end
      end
      object pnlSelectionsProcessinf: TPanel
        Left = 2
        Top = 77
        Width = 689
        Height = 60
        Align = alTop
        BevelOuter = bvNone
        TabOrder = 1
        object ckSelectionsProcessing: TcxDBCheckBox
          Left = 9
          Top = 8
          ParentCustomHint = False
          BiDiMode = bdLeftToRight
          Caption = 'Selections Processing'
          DataBinding.DataField = 'SelectionsProcessing'
          DataBinding.DataSource = dsDepartments
          ParentBackground = False
          ParentBiDiMode = False
          ParentColor = False
          ParentFont = False
          ParentShowHint = False
          Properties.NullStyle = nssUnchecked
          ShowHint = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.TransparentBorder = False
          Style.IsFontAssigned = True
          TabOrder = 0
        end
        object ckSelectionsProcessingComplete: TcxDBCheckBox
          Left = 9
          Top = 34
          ParentCustomHint = False
          BiDiMode = bdLeftToRight
          Caption = 'Complete'
          DataBinding.DataField = 'SelectionsProcessingComplete'
          DataBinding.DataSource = dsDepartments
          ParentBackground = False
          ParentBiDiMode = False
          ParentColor = False
          ParentFont = False
          ParentShowHint = False
          Properties.NullStyle = nssUnchecked
          Properties.OnChange = ckSelectionsProcessingCompletePropertiesChange
          ShowHint = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = []
          Style.TransparentBorder = False
          Style.IsFontAssigned = True
          TabOrder = 1
        end
        object mSelectionsProcessingComments: TcxDBMemo
          Left = 155
          Top = 2
          DataBinding.DataField = 'SelectionsProcessingComments'
          DataBinding.DataSource = dsDepartments
          TabOrder = 2
          Height = 57
          Width = 360
        end
        object cxLabel22: TcxLabel
          Left = 528
          Top = 8
          Caption = 'Date'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = []
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taRightJustify
          TabOrder = 3
          AnchorX = 556
        end
        object edtSelectionsProcessingCompleteDate: TcxDBDateEdit
          Left = 562
          Top = 7
          DataBinding.DataField = 'SelectionsProcessingCompleteDate'
          DataBinding.DataSource = dsDepartments
          Enabled = False
          ParentFont = False
          Properties.Alignment.Horz = taCenter
          Properties.ShowTime = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = []
          Style.IsFontAssigned = True
          StyleDisabled.Color = clBtnFace
          StyleDisabled.TextColor = clWindowText
          TabOrder = 4
          Width = 115
        end
        object cxLabel23: TcxLabel
          Left = 539
          Top = 34
          Caption = 'By'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = []
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taRightJustify
          TabOrder = 5
          AnchorX = 556
        end
        object edtSelectionsProcessingCompleteBy: TcxDBTextEdit
          Left = 562
          Top = 33
          DataBinding.DataField = 'SelectionsProcessingCompleteBy'
          DataBinding.DataSource = dsDepartments
          Enabled = False
          ParentFont = False
          Properties.Alignment.Horz = taCenter
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = []
          Style.IsFontAssigned = True
          StyleDisabled.Color = clBtnFace
          StyleDisabled.TextColor = clWindowText
          TabOrder = 6
          Width = 115
        end
      end
      object pnlOrderProcessing: TPanel
        Left = 2
        Top = 137
        Width = 689
        Height = 60
        Align = alTop
        BevelOuter = bvNone
        TabOrder = 2
        object ckOrderProcessing: TcxDBCheckBox
          Left = 9
          Top = 8
          ParentCustomHint = False
          BiDiMode = bdLeftToRight
          Caption = 'Order Processing'
          DataBinding.DataField = 'OrderProcessing'
          DataBinding.DataSource = dsDepartments
          ParentBackground = False
          ParentBiDiMode = False
          ParentColor = False
          ParentFont = False
          ParentShowHint = False
          Properties.NullStyle = nssUnchecked
          ShowHint = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.TransparentBorder = False
          Style.IsFontAssigned = True
          TabOrder = 0
        end
        object ckOrderProcessingComplete: TcxDBCheckBox
          Left = 9
          Top = 34
          ParentCustomHint = False
          BiDiMode = bdLeftToRight
          Caption = 'Complete'
          DataBinding.DataField = 'OrderProcessingComplete'
          DataBinding.DataSource = dsDepartments
          ParentBackground = False
          ParentBiDiMode = False
          ParentColor = False
          ParentFont = False
          ParentShowHint = False
          Properties.NullStyle = nssUnchecked
          Properties.OnChange = ckOrderProcessingCompletePropertiesChange
          ShowHint = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = []
          Style.TransparentBorder = False
          Style.IsFontAssigned = True
          TabOrder = 1
        end
        object mOrderProcessingComments: TcxDBMemo
          Left = 155
          Top = 2
          DataBinding.DataField = 'OrderProcessingComments'
          DataBinding.DataSource = dsDepartments
          TabOrder = 2
          Height = 57
          Width = 360
        end
        object cxLabel24: TcxLabel
          Left = 528
          Top = 8
          Caption = 'Date'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = []
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taRightJustify
          TabOrder = 3
          AnchorX = 556
        end
        object edtOrderProcessingCompleteDate: TcxDBDateEdit
          Left = 562
          Top = 7
          DataBinding.DataField = 'OrderProcessingCompleteDate'
          DataBinding.DataSource = dsDepartments
          Enabled = False
          ParentFont = False
          Properties.Alignment.Horz = taCenter
          Properties.ShowTime = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = []
          Style.IsFontAssigned = True
          StyleDisabled.Color = clBtnFace
          StyleDisabled.TextColor = clWindowText
          TabOrder = 4
          Width = 115
        end
        object cxLabel25: TcxLabel
          Left = 539
          Top = 34
          Caption = 'By'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = []
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taRightJustify
          TabOrder = 5
          AnchorX = 556
        end
        object edtOrderProcessingCompleteBy: TcxDBTextEdit
          Left = 562
          Top = 33
          DataBinding.DataField = 'OrderProcessingCompleteBy'
          DataBinding.DataSource = dsDepartments
          Enabled = False
          ParentFont = False
          Properties.Alignment.Horz = taCenter
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = []
          Style.IsFontAssigned = True
          StyleDisabled.Color = clBtnFace
          StyleDisabled.TextColor = clWindowText
          TabOrder = 6
          Width = 115
        end
      end
      object pnlSalesEngineering: TPanel
        Left = 2
        Top = 197
        Width = 689
        Height = 60
        Align = alTop
        BevelOuter = bvNone
        TabOrder = 3
        object ckSalesEngineering: TcxDBCheckBox
          Left = 9
          Top = 8
          ParentCustomHint = False
          BiDiMode = bdLeftToRight
          Caption = 'Sales Engineering'
          DataBinding.DataField = 'SalesEngineering'
          DataBinding.DataSource = dsDepartments
          ParentBackground = False
          ParentBiDiMode = False
          ParentColor = False
          ParentFont = False
          ParentShowHint = False
          Properties.NullStyle = nssUnchecked
          ShowHint = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.TransparentBorder = False
          Style.IsFontAssigned = True
          TabOrder = 0
        end
        object ckSalesEngineeringComplete: TcxDBCheckBox
          Left = 9
          Top = 36
          ParentCustomHint = False
          BiDiMode = bdLeftToRight
          Caption = 'Complete'
          DataBinding.DataField = 'SalesEngineeringComplete'
          DataBinding.DataSource = dsDepartments
          ParentBackground = False
          ParentBiDiMode = False
          ParentColor = False
          ParentFont = False
          ParentShowHint = False
          Properties.NullStyle = nssUnchecked
          Properties.OnChange = ckSalesEngineeringCompletePropertiesChange
          ShowHint = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = []
          Style.TransparentBorder = False
          Style.IsFontAssigned = True
          TabOrder = 1
        end
        object mSalesEngineeringCommenst: TcxDBMemo
          Left = 155
          Top = 2
          DataBinding.DataField = 'SalesEngineeringComments'
          DataBinding.DataSource = dsDepartments
          TabOrder = 2
          Height = 57
          Width = 360
        end
        object cxLabel26: TcxLabel
          Left = 528
          Top = 8
          Caption = 'Date'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = []
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taRightJustify
          TabOrder = 3
          AnchorX = 556
        end
        object edtSalesEngineeringCompleteDate: TcxDBDateEdit
          Left = 562
          Top = 7
          DataBinding.DataField = 'SalesEngineeringCompleteDate'
          DataBinding.DataSource = dsDepartments
          Enabled = False
          ParentFont = False
          Properties.Alignment.Horz = taCenter
          Properties.ShowTime = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = []
          Style.IsFontAssigned = True
          StyleDisabled.Color = clBtnFace
          StyleDisabled.TextColor = clWindowText
          TabOrder = 4
          Width = 115
        end
        object cxLabel27: TcxLabel
          Left = 539
          Top = 36
          Caption = 'By'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = []
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taRightJustify
          TabOrder = 5
          AnchorX = 556
        end
        object edtSalesEngineeringCompleteBy: TcxDBTextEdit
          Left = 562
          Top = 33
          DataBinding.DataField = 'SalesEngineeringCompleteBy'
          DataBinding.DataSource = dsDepartments
          Enabled = False
          ParentFont = False
          Properties.Alignment.Horz = taCenter
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = []
          Style.IsFontAssigned = True
          StyleDisabled.Color = clBtnFace
          StyleDisabled.TextColor = clWindowText
          TabOrder = 6
          Width = 115
        end
      end
      object pnlManufacturing: TPanel
        Left = 2
        Top = 257
        Width = 689
        Height = 60
        Align = alTop
        BevelOuter = bvNone
        TabOrder = 4
        object ckManufacturing: TcxDBCheckBox
          Left = 9
          Top = 8
          ParentCustomHint = False
          BiDiMode = bdLeftToRight
          Caption = 'Manufacturing'
          DataBinding.DataField = 'Manufacturing'
          DataBinding.DataSource = dsDepartments
          ParentBackground = False
          ParentBiDiMode = False
          ParentColor = False
          ParentFont = False
          ParentShowHint = False
          Properties.NullStyle = nssUnchecked
          ShowHint = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.TransparentBorder = False
          Style.IsFontAssigned = True
          TabOrder = 0
        end
        object ckManufacturingComplete: TcxDBCheckBox
          Left = 9
          Top = 34
          ParentCustomHint = False
          BiDiMode = bdLeftToRight
          Caption = 'Complete'
          DataBinding.DataField = 'ManufacturingComplete'
          DataBinding.DataSource = dsDepartments
          ParentBackground = False
          ParentBiDiMode = False
          ParentColor = False
          ParentFont = False
          ParentShowHint = False
          Properties.NullStyle = nssUnchecked
          Properties.OnChange = ckManufacturingCompletePropertiesChange
          ShowHint = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = []
          Style.TransparentBorder = False
          Style.IsFontAssigned = True
          TabOrder = 1
        end
        object mManufacturingComments: TcxDBMemo
          Left = 155
          Top = 2
          DataBinding.DataField = 'ManufacturingComments'
          DataBinding.DataSource = dsDepartments
          TabOrder = 2
          Height = 57
          Width = 360
        end
        object cxLabel28: TcxLabel
          Left = 528
          Top = 8
          Caption = 'Date'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = []
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taRightJustify
          TabOrder = 3
          AnchorX = 556
        end
        object cxLabel29: TcxLabel
          Left = 539
          Top = 34
          Caption = 'By'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = []
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taRightJustify
          TabOrder = 4
          AnchorX = 556
        end
        object edtManufacturingCompleteDate: TcxDBDateEdit
          Left = 562
          Top = 7
          DataBinding.DataField = 'ManufacturingCompleteDate'
          DataBinding.DataSource = dsDepartments
          Enabled = False
          ParentFont = False
          Properties.Alignment.Horz = taCenter
          Properties.ShowTime = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = []
          Style.IsFontAssigned = True
          StyleDisabled.Color = clBtnFace
          StyleDisabled.TextColor = clWindowText
          TabOrder = 5
          Width = 115
        end
        object edtManufacturingCompleteBy: TcxDBTextEdit
          Left = 562
          Top = 33
          DataBinding.DataField = 'ManufacturingCompleteBy'
          DataBinding.DataSource = dsDepartments
          Enabled = False
          ParentFont = False
          Properties.Alignment.Horz = taCenter
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = []
          Style.IsFontAssigned = True
          StyleDisabled.Color = clBtnFace
          StyleDisabled.TextColor = clWindowText
          TabOrder = 6
          Width = 115
        end
      end
      object pnlShipping: TPanel
        Left = 2
        Top = 317
        Width = 689
        Height = 60
        Align = alTop
        BevelOuter = bvNone
        TabOrder = 5
        object ckShipped: TcxDBCheckBox
          Left = 9
          Top = 7
          ParentCustomHint = False
          BiDiMode = bdLeftToRight
          Caption = 'Outside Services'
          DataBinding.DataField = 'Shipped'
          DataBinding.DataSource = dsDepartments
          ParentBackground = False
          ParentBiDiMode = False
          ParentColor = False
          ParentFont = False
          ParentShowHint = False
          Properties.NullStyle = nssUnchecked
          ShowHint = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.TransparentBorder = False
          Style.IsFontAssigned = True
          TabOrder = 0
        end
        object ckShippedComplete: TcxDBCheckBox
          Left = 9
          Top = 33
          ParentCustomHint = False
          BiDiMode = bdLeftToRight
          Caption = 'Complete'
          DataBinding.DataField = 'ShippedComplete'
          DataBinding.DataSource = dsDepartments
          ParentBackground = False
          ParentBiDiMode = False
          ParentColor = False
          ParentFont = False
          ParentShowHint = False
          Properties.NullStyle = nssUnchecked
          Properties.OnChange = ckShippedCompletePropertiesChange
          ShowHint = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = []
          Style.TransparentBorder = False
          Style.IsFontAssigned = True
          TabOrder = 1
        end
        object mShippedComments: TcxDBMemo
          Left = 155
          Top = 1
          DataBinding.DataField = 'ShippedComments'
          DataBinding.DataSource = dsDepartments
          TabOrder = 2
          Height = 57
          Width = 360
        end
        object cxLabel30: TcxLabel
          Left = 528
          Top = 7
          Caption = 'Date'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = []
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taRightJustify
          TabOrder = 3
          AnchorX = 556
        end
        object edtShippedCompleteDate: TcxDBDateEdit
          Left = 562
          Top = 6
          DataBinding.DataField = 'ShippedCompleteDate'
          DataBinding.DataSource = dsDepartments
          Enabled = False
          ParentFont = False
          Properties.Alignment.Horz = taCenter
          Properties.ShowTime = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = []
          Style.IsFontAssigned = True
          StyleDisabled.Color = clBtnFace
          StyleDisabled.TextColor = clWindowText
          TabOrder = 4
          Width = 115
        end
        object cxLabel31: TcxLabel
          Left = 539
          Top = 33
          Caption = 'By'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = []
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taRightJustify
          TabOrder = 5
          AnchorX = 556
        end
        object edtShippedCompleteBy: TcxDBTextEdit
          Left = 562
          Top = 32
          DataBinding.DataField = 'ShippedCompleteBy'
          DataBinding.DataSource = dsDepartments
          Enabled = False
          ParentFont = False
          Properties.Alignment.Horz = taCenter
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = []
          Style.IsFontAssigned = True
          StyleDisabled.Color = clBtnFace
          StyleDisabled.TextColor = clWindowText
          TabOrder = 6
          Width = 115
        end
      end
      object cxLabel18: TcxLabel
        Left = 11
        Top = 2
        Caption = 'Departments Affected'
        TabOrder = 6
      end
      object cxLabel32: TcxLabel
        Left = 157
        Top = 2
        Caption = 'Comments'
        Style.TextStyle = []
        TabOrder = 7
      end
      object cxLabel33: TcxLabel
        Left = 583
        Top = 2
        Caption = 'Completed'
        Style.TextStyle = []
        TabOrder = 8
      end
    end
  end
  object alDB: TActionList
    Images = dmPCOs.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 248
    Top = 8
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
    object acNew: TAction
      Category = 'DBAction'
      Caption = 'New'
      ImageIndex = 2
    end
  end
  object qryJobInfo: TFDQuery
    AfterOpen = qryJobInfoAfterOpen
    Connection = dmPCOs.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9'JD.ID'
      #9',JD.JobNum'
      #9',JD.Part'
      #9',JD.ProjectID'
      #9',PP.ProjectName'
      #9',JD.Lot_Num'
      #9',JD.Shipped'
      #9',PL.[Plan]'
      #9',PCO.PCONumber'
      #9',PD.PCOID'
      #9',PD.PCOLoggedBy'
      #9',PD.PCOLoggedDate'
      #9',JD.pd_Release'
      #9',JD.pd_BuildSequence'
      #9',JD.Committed_Delivery_Date'
      #9',JD.JobFolderLink'
      #9',ISNULL(JD.pd_MeetingRequiredBox, 0) As pd_MeetingRequiredBox'
      #9',CASE '
      #9#9'WHEN JD.Shipped IS NOT NULL THEN '#39'7 - Shipped'#39
      #9#9'WHEN JD.Finalized_Sales IS NOT NULL THEN '#39'6 - Manufacturing'#39
      
        #9#9'WHEN JD.Green_Folder_Completed IS NOT NULL THEN '#39'5 - Green Fol' +
        'der Complete'#39
      
        #9#9'WHEN JD.Final_Field_Measure IS NOT NULL AND JD.pd_POApproval I' +
        'S NOT NULL THEN '#39'4 - Order Processing'#39
      
        #9#9'WHEN JD.Final_Field_Measure IS NULL AND JD.pd_POApproval IS NO' +
        'T NULL THEN '#39'3 - Selections Complete'#39
      
        #9#9'WHEN JD.pd_ConstructionReleaseDate IS NOT NULL THEN '#39'2 - Relea' +
        'sed'#39
      
        #9#9'WHEN JD.pd_ConstructionReleaseDate IS NULL THEN '#39'1 - Unrelease' +
        'd'#39
      #9'ELSE '#39'No Stage'#39' END AS FinalizedStage'
      #9',C.Name AS BuilderName'
      ' '#9',PP.ProjectFolderLink'
      'FROM PCJobData JD'
      #9'INNER JOIN ProductProjects PP ON PP.ID = JD.ProjectID'
      #9'INNER JOIN PCProductionData PD ON PD.JobID = JD.ID'
      #9'LEFT OUTER JOIN ProjectPlans PL ON PL.ID = PD.PlanID'
      #9'LEFT OUTER JOIN PCOs PCO ON PCO.ID = PD.PCOID'
      #9'LEFT OUTER JOIN Contractor C ON C.ID = PP.BuilderID'
      'WHERE JD.ID = :JobID'
      ''
      '')
    Left = 264
    Top = 182
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsJobInfo: TDataSource
    DataSet = qryJobInfo
    Left = 296
    Top = 182
  end
  object datProductionData: TFDQuery
    AfterOpen = datProductionDataAfterOpen
    AfterPost = datProductionDataAfterPost
    Connection = dmPCOs.conMPCS
    SQL.Strings = (
      'SELECT '
      #9'JobID'
      #9',PCOID'
      #9',PCOLoggedBy'
      #9',PCOLoggedDate'
      #9',LateChangeCategoryID'
      #9',LateChangeRequestDate'
      #9',LateChangeRequestBy'
      #9',LateChangeComments'
      #9',LateChangeCompleteDate'
      #9',LateChangeCompleteBy'
      #9',LateChangeCompleteComments'
      #9',ActionTakenDate'
      #9',ActionTakenBy'
      #9',ActionTakenComments'
      'FROM PCProductionData'
      'WHERE JobID = :JobID')
    Left = 264
    Top = 238
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsProductionData: TDataSource
    DataSet = datProductionData
    Left = 296
    Top = 238
  end
  object qryLateChangeCategories: TFDQuery
    Connection = dmPCOs.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT * '
      'FROM LateChangeCategories'
      'ORDER BY Description')
    Left = 416
    Top = 409
  end
  object dsLateChangeCategories: TDataSource
    DataSet = qryLateChangeCategories
    Left = 448
    Top = 409
  end
  object qryPCONumbers: TFDQuery
    Connection = dmPCOs.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'#9
      'FROM PCOs'
      'WHERE ProjectID = :ProjectID'
      'ORDER BY PCONumber DESC ')
    Left = 264
    Top = 295
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 31
      end>
  end
  object dsPCONumbers: TDataSource
    DataSet = qryPCONumbers
    Left = 296
    Top = 295
  end
  object qryAllowAdmin: TFDQuery
    Connection = dmPCOs.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT ISNULL(AllowLotSales,0) AS AllowLotSales'
      'FROM gasBinder.dbo.Users'
      'WHERE UserID = :UserID')
    Left = 120
    Top = 257
    ParamData = <
      item
        Name = 'USERID'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
  end
  object MainMenu1: TMainMenu
    Left = 317
    Top = 75
    object Module1: TMenuItem
      Caption = 'Module'
      object LateChangeCategories1: TMenuItem
        Caption = 'Late Change Categories'
        OnClick = LateChangeCategories1Click
      end
    end
  end
  object datDepartments: TFDQuery
    OnNewRecord = datDepartmentsNewRecord
    Connection = dmPCOs.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM mpcs.dbo.LateChangesByDepartment'
      'WHERE JobID = :JobID')
    Left = 453
    Top = 257
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsDepartments: TDataSource
    DataSet = datDepartments
    Left = 485
    Top = 257
  end
end

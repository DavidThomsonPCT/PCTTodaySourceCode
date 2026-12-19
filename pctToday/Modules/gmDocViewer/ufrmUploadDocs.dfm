inherited frmUploadJobDocs: TfrmUploadJobDocs
  Top = 197
  Caption = 'Upload Job Documents'
  ClientHeight = 505
  ClientWidth = 1166
  Color = clBtnFace
  ExplicitWidth = 1184
  ExplicitHeight = 546
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 486
    Width = 1166
    ExplicitTop = 487
    ExplicitWidth = 1170
  end
  object pnlButtons: TPanel [1]
    Left = 0
    Top = 0
    Width = 1166
    Height = 41
    Align = alTop
    TabOrder = 1
    ExplicitWidth = 1170
    object lblJobNum: TLabel
      Left = 16
      Top = 11
      Width = 61
      Height = 13
      Caption = 'Job Number:'
    end
    object edtJobNum: TEdit
      Left = 88
      Top = 8
      Width = 121
      Height = 21
      TabOrder = 0
    end
    object btnUploadDocs: TBitBtn
      Left = 854
      Top = 8
      Width = 150
      Height = 25
      Caption = 'Upload Documents'
      Glyph.Data = {
        36030000424D3603000000000000360000002800000010000000100000000100
        1800000000000003000000000000000000000000000000000000FFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF20202050505040404040404040404040
        4040404040404040404040202020FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        4040409F9F9F6F6F6F6060606060606060606060606060606060608080802020
        20FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF404040BFBFBFDFDFDFB0B0B060606060
        6060909090C0C0C0606060808080808080000000FFFFFFFFFFFFFFFFFFFFFFFF
        404040BFBFBFDFDFDFA0A0A07FFFFF7FFFFF606060C0C0C06060608080808080
        80000000FFFFFFFFFFFFFFFFFFFFFFFF404040BFBFBFDFDFDFB0B0B0A0A0A0A0
        A0A0B0B0B0C0C0C0606060808080808080000000FFFFFFFFFFFFFFFFFFFFFFFF
        404040BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF6060608080808080
        80000000FFFFFFFFFFFFFFFFFFFFFFFF404040AFAFAF60606060606060606060
        6060606060606060909090808080808080000000FFFFFFFFFFFFFFFFFFFFFFFF
        404040BFBFBFDFDFDFC0C0C0C0C0C0C0C0C0C0C0C0C0C0C06060608080808080
        80000000FFFFFFFFFFFFFFFFFFFFFFFF404040BFBFBFDFDFDFA0A0A07F7F7F7F
        7F7F606060C0C0C0606060808080808080000000FFFFFFFFFFFFFFFFFFFFFFFF
        404040BFBFBFDFDFDFA0A0A040BFBF40BFBF808080C0C0C06060608080808080
        80000000FFFFFFFFFFFFFFFFFFFFFFFF404040BFBFBFEFEFEFDFDFDFDFDFDFDF
        DFDFDFDFDFDFDFDF606060808080808080000000FFFFFFFFFFFFFFFFFFFFFFFF
        404040CFCFCFA0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A09090908080808080
        80000000FFFFFFFFFFFFFFFFFFFFFFFF202020DFDFDFDFDFDFDFDFDFDFDFDFDF
        DFDFDFDFDFDFDFDFDFDFDFCFCFCF808080000000FFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFF202020CFCFCFC0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0CFCF
        CF000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF20202040404040404040
        4040404040404040404040404040404040202020FFFFFFFFFFFF}
      TabOrder = 1
      OnClick = btnUploadDocsClick
    end
  end
  object gbSales: TGroupBox [2]
    Left = 0
    Top = 41
    Width = 114
    Height = 445
    Align = alLeft
    Caption = 'Sales Images'
    TabOrder = 2
    ExplicitHeight = 446
    object lbSales: TListBox
      Left = 2
      Top = 15
      Width = 110
      Height = 364
      Align = alClient
      ItemHeight = 13
      MultiSelect = True
      ParentShowHint = False
      ShowHint = False
      TabOrder = 0
    end
    object pnlSales: TPanel
      Left = 2
      Top = 378
      Width = 110
      Height = 65
      Align = alBottom
      BevelOuter = bvNone
      TabOrder = 1
      ExplicitTop = 379
      object btnSalesAdd: TButton
        Left = 16
        Top = 4
        Width = 75
        Height = 25
        Caption = 'Add ...'
        TabOrder = 0
        OnClick = btnAddFilesClick
      end
      object btnSalesRemove: TButton
        Left = 16
        Top = 35
        Width = 75
        Height = 25
        Caption = 'Remove'
        TabOrder = 1
        OnClick = btnRemoveFilesClick
      end
    end
  end
  object gbFinal: TGroupBox [3]
    Left = 114
    Top = 41
    Width = 114
    Height = 445
    Align = alLeft
    Caption = 'Final Images'
    TabOrder = 3
    ExplicitHeight = 446
    object lbFinal: TListBox
      Left = 2
      Top = 15
      Width = 110
      Height = 364
      Align = alClient
      ItemHeight = 13
      MultiSelect = True
      ParentShowHint = False
      ShowHint = False
      TabOrder = 0
    end
    object pnlFinal: TPanel
      Left = 2
      Top = 378
      Width = 110
      Height = 65
      Align = alBottom
      BevelOuter = bvNone
      TabOrder = 1
      ExplicitTop = 379
      object btnFinalAdd: TButton
        Left = 16
        Top = 5
        Width = 75
        Height = 25
        Caption = 'Add ...'
        TabOrder = 0
      end
      object btnFinalRemove: TButton
        Left = 16
        Top = 35
        Width = 75
        Height = 25
        Caption = 'Remove'
        TabOrder = 1
      end
    end
  end
  object gbInstall: TGroupBox [4]
    Left = 228
    Top = 41
    Width = 114
    Height = 445
    Align = alLeft
    Caption = 'Install Images'
    TabOrder = 4
    ExplicitHeight = 446
    object lbInstall: TListBox
      Left = 2
      Top = 15
      Width = 110
      Height = 364
      Align = alClient
      ItemHeight = 13
      MultiSelect = True
      ParentShowHint = False
      ShowHint = False
      TabOrder = 0
    end
    object pnlInstall: TPanel
      Left = 2
      Top = 378
      Width = 110
      Height = 65
      Align = alBottom
      BevelOuter = bvNone
      TabOrder = 1
      ExplicitTop = 379
      object btnInstallAdd: TButton
        Left = 16
        Top = 5
        Width = 75
        Height = 25
        Caption = 'Add ...'
        TabOrder = 0
      end
      object btnInstallRemove: TButton
        Left = 16
        Top = 35
        Width = 75
        Height = 25
        Caption = 'Remove'
        TabOrder = 1
      end
    end
  end
  object gbCustSvc: TGroupBox [5]
    Left = 342
    Top = 41
    Width = 114
    Height = 445
    Align = alLeft
    Caption = 'Customer Service'
    TabOrder = 5
    ExplicitHeight = 446
    object lbCustSvc: TListBox
      Left = 2
      Top = 15
      Width = 110
      Height = 364
      Align = alClient
      ItemHeight = 13
      MultiSelect = True
      ParentShowHint = False
      ShowHint = False
      TabOrder = 0
    end
    object pnlCustSvc: TPanel
      Left = 2
      Top = 378
      Width = 110
      Height = 65
      Align = alBottom
      BevelOuter = bvNone
      TabOrder = 1
      ExplicitTop = 379
      object btnCustSvcAdd: TButton
        Left = 16
        Top = 5
        Width = 75
        Height = 25
        Caption = 'Add ...'
        TabOrder = 0
      end
      object btnCustSvcRemove: TButton
        Left = 16
        Top = 35
        Width = 75
        Height = 25
        Caption = 'Remove'
        TabOrder = 1
      end
    end
  end
  object gbDelivery: TGroupBox [6]
    Left = 456
    Top = 41
    Width = 114
    Height = 445
    Align = alLeft
    Caption = 'Delivery Images'
    TabOrder = 6
    ExplicitHeight = 446
    object lbDelivery: TListBox
      Left = 2
      Top = 15
      Width = 110
      Height = 364
      Align = alClient
      ItemHeight = 13
      MultiSelect = True
      ParentShowHint = False
      ShowHint = False
      TabOrder = 0
    end
    object pnlDelivery: TPanel
      Left = 2
      Top = 378
      Width = 110
      Height = 65
      Align = alBottom
      BevelOuter = bvNone
      TabOrder = 1
      ExplicitTop = 379
      object btnDeliveryAdd: TButton
        Left = 16
        Top = 5
        Width = 75
        Height = 25
        Caption = 'Add ...'
        TabOrder = 0
      end
      object btnDeliveryRemove: TButton
        Left = 16
        Top = 35
        Width = 75
        Height = 25
        Caption = 'Remove'
        TabOrder = 1
      end
    end
  end
  object gbErrors: TGroupBox [7]
    Left = 570
    Top = 41
    Width = 114
    Height = 445
    Align = alLeft
    Caption = 'Error Images'
    TabOrder = 7
    Visible = False
    ExplicitHeight = 446
    object lbErrors: TListBox
      Left = 2
      Top = 15
      Width = 110
      Height = 364
      Align = alClient
      ItemHeight = 13
      MultiSelect = True
      ParentShowHint = False
      ShowHint = False
      TabOrder = 0
    end
    object pnlErrors: TPanel
      Left = 2
      Top = 378
      Width = 110
      Height = 65
      Align = alBottom
      BevelOuter = bvNone
      TabOrder = 1
      ExplicitTop = 379
      object btnErrors: TButton
        Left = 16
        Top = 5
        Width = 75
        Height = 25
        Caption = 'Add ...'
        TabOrder = 0
      end
      object btnErrorsRemove: TButton
        Left = 16
        Top = 35
        Width = 75
        Height = 25
        Caption = 'Remove'
        TabOrder = 1
      end
    end
  end
  object gbPreview: TGroupBox [8]
    Left = 684
    Top = 41
    Width = 482
    Height = 445
    Align = alClient
    Caption = 'Preview Selected Image'
    TabOrder = 8
    ExplicitWidth = 486
    ExplicitHeight = 446
    object imgPreview: TcxImage
      Left = 2
      Top = 15
      Align = alClient
      Properties.FitMode = ifmProportionalStretch
      Properties.GraphicClassName = 'TdxSmartImage'
      TabOrder = 0
      Height = 428
      Width = 478
    end
  end
  object JvOpenDialog1: TJvOpenDialog
    DefaultExt = '*.jpg'
    Filter = 'JPG Files|*.jpg|Adobe Files|*.pdf|All Files|*.*'
    Options = [ofHideReadOnly, ofAllowMultiSelect, ofEnableSizing]
    Height = 0
    Width = 0
    Left = 874
    Top = 255
  end
  object StFileOperation1: TStFileOperation
    Options = [foAllowUndo, foNoConfirmation, foNoConfirmMkDir, foRenameCollision]
    Left = 1022
    Top = 5
  end
  object dfSales: TStDropFiles
    DropTarget = gbSales
    OnDropFiles = OnDropFiles
    Left = 42
    Top = 281
  end
  object dfFinal: TStDropFiles
    DropTarget = gbFinal
    Left = 154
    Top = 281
  end
  object dfInstall: TStDropFiles
    DropTarget = gbInstall
    Left = 276
    Top = 281
  end
  object dfCustSvc: TStDropFiles
    DropTarget = gbCustSvc
    Left = 382
    Top = 281
  end
  object dfDelivery: TStDropFiles
    DropTarget = gbDelivery
    Left = 496
    Top = 281
  end
  object dfErrors: TStDropFiles
    DropTarget = gbErrors
    Left = 608
    Top = 283
  end
end

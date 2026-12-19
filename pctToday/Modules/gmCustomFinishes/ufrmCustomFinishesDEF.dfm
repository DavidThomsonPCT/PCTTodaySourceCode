object frmCustomFinishesDEF: TfrmCustomFinishesDEF
  Left = 2345
  Top = 221
  Caption = 'Custom Finish Request'
  ClientHeight = 839
  ClientWidth = 701
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poScreenCenter
  OnCreate = FormCreate
  OnShow = FormShow
  TextHeight = 13
  object ToolBar1: TToolBar
    Left = 0
    Top = 0
    Width = 701
    Height = 39
    ButtonHeight = 39
    ButtonWidth = 39
    Caption = 'ToolBar1'
    Color = clBtnFace
    DrawingStyle = dsGradient
    Images = dmCustomFinishes.imgList
    ParentColor = False
    TabOrder = 0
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
      Action = acSave
      ImageIndex = 11
    end
    object btnCancel: TToolButton
      Left = 47
      Top = 0
      Action = acCancel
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
    object btnImages: TToolButton
      Left = 94
      Top = 0
      Hint = 'Add Sample / Signature Images'
      Caption = 'Add Sample / Signature Images'
      ImageIndex = 19
      ParentShowHint = False
      ShowHint = True
      OnClick = btnImagesClick
    end
    object btnPrint: TToolButton
      Left = 133
      Top = 0
      Caption = 'btnPrint'
      ImageIndex = 3
      OnClick = btnPrintClick
    end
    object ToolButton3: TToolButton
      Left = 172
      Top = 0
      Width = 8
      Caption = 'ToolButton3'
      ImageIndex = 4
      Style = tbsSeparator
    end
  end
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 289
    Width = 701
    Height = 550
    Align = alClient
    AutoDrag = False
    Buttons = []
    Caption = 'Finish Request Information'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object Label8: TLabel
      Left = 378
      Top = 382
      Width = 74
      Height = 13
      Caption = 'Logged In Date'
    end
    object Label9: TLabel
      Left = 389
      Top = 355
      Width = 63
      Height = 13
      Caption = 'Logged In By'
    end
    object Label12: TLabel
      Left = 67
      Top = 383
      Width = 79
      Height = 13
      Alignment = taCenter
      Caption = 'Finish Lead-Time'
      Visible = False
      WordWrap = True
    end
    object Label13: TLabel
      Left = 83
      Top = 355
      Width = 61
      Height = 13
      Alignment = taRightJustify
      Caption = 'Finish Pricing'
      Visible = False
      WordWrap = True
    end
    object Label2: TLabel
      Left = 26
      Top = 199
      Width = 65
      Height = 26
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Finish / Material Type'
      WordWrap = True
    end
    object Label1: TLabel
      Left = 283
      Top = 207
      Width = 55
      Height = 13
      Caption = 'Wood Type'
    end
    object Label21: TLabel
      Left = 231
      Top = 233
      Width = 107
      Height = 13
      Caption = 'Custom Material Name'
    end
    object Label14: TLabel
      Left = 9
      Top = 260
      Width = 81
      Height = 13
      Alignment = taRightJustify
      Caption = 'Color Description'
    end
    object Label16: TLabel
      Left = 61
      Top = 312
      Width = 30
      Height = 13
      Alignment = taRightJustify
      Caption = 'Sheen'
      WordWrap = True
    end
    object Label24: TLabel
      Left = 266
      Top = 312
      Width = 44
      Height = 13
      Caption = 'Cut Type'
      Visible = False
    end
    object Label15: TLabel
      Left = 24
      Top = 48
      Width = 67
      Height = 13
      Alignment = taRightJustify
      Caption = 'Request Type'
      WordWrap = True
    end
    object Label4: TLabel
      Left = 29
      Top = 77
      Width = 61
      Height = 13
      Alignment = taCenter
      Caption = 'Construction'
      WordWrap = True
    end
    object Label17: TLabel
      Left = 30
      Top = 107
      Width = 61
      Height = 13
      Alignment = taRightJustify
      Caption = 'Sample Type'
      WordWrap = True
    end
    object Label18: TLabel
      Left = 22
      Top = 134
      Width = 69
      Height = 26
      Alignment = taRightJustify
      Caption = 'Request Door Sample'
      WordWrap = True
    end
    object Label20: TLabel
      Left = 222
      Top = 136
      Width = 62
      Height = 13
      Caption = 'Room Names'
    end
    object Label19: TLabel
      Left = 289
      Top = 105
      Width = 72
      Height = 13
      Caption = 'Room Numbers'
    end
    object Label3: TLabel
      Left = 260
      Top = 77
      Width = 50
      Height = 13
      Alignment = taCenter
      Caption = 'Door Style'
      WordWrap = True
    end
    object lblFinishCategory: TLabel
      Left = 254
      Top = 48
      Width = 82
      Height = 13
      Caption = 'Sample Category'
      Visible = False
    end
    object lblSelectCCNum: TLabel
      Left = 285
      Top = 49
      Width = 107
      Height = 13
      Alignment = taRightJustify
      Caption = 'Select Custom Color #'
      Visible = False
      WordWrap = True
    end
    object GroupBox1: TGroupBox
      Left = 940
      Top = 40
      Width = 217
      Height = 137
      Caption = 'Edge Banding'
      Color = clBtnFace
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentBackground = False
      ParentColor = False
      ParentFont = False
      TabOrder = 0
      object Label5: TLabel
        Left = 16
        Top = 49
        Width = 37
        Height = 13
        Caption = 'Code/#'
      end
      object Label6: TLabel
        Left = 28
        Top = 21
        Width = 25
        Height = 13
        Caption = 'Color'
      end
      object Label7: TLabel
        Left = 15
        Top = 78
        Width = 38
        Height = 13
        Caption = 'Supplier'
      end
      object cxDBTextEdit4: TcxDBTextEdit
        Left = 59
        Top = 46
        TabOrder = 0
        Width = 121
      end
      object cxDBTextEdit5: TcxDBTextEdit
        Left = 59
        Top = 18
        TabOrder = 1
        Width = 121
      end
      object cxDBTextEdit6: TcxDBTextEdit
        Left = 59
        Top = 75
        TabOrder = 2
        Width = 121
      end
    end
    object gbDistressing: TGroupBox
      Left = 499
      Top = 212
      Width = 184
      Height = 99
      Caption = 'Distressing'
      Color = clBtnFace
      ParentBackground = False
      ParentColor = False
      TabOrder = 1
      object cbDistressingWH: TcxDBCheckBox
        Left = 6
        Top = 14
        Caption = 'Worm Hole'
        DataBinding.DataField = 'Distress_WH'
        DataBinding.DataSource = dsCCDEF
        Properties.NullStyle = nssUnchecked
        Properties.OnEditValueChanged = cbDistressingWHPropertiesEditValueChanged
        TabOrder = 0
      end
      object cbDistressingGouge: TcxDBCheckBox
        Left = 6
        Top = 33
        Caption = 'Gouge'
        DataBinding.DataField = 'Distress_Gouge'
        DataBinding.DataSource = dsCCDEF
        Properties.NullStyle = nssUnchecked
        Properties.OnEditValueChanged = cbDistressingWHPropertiesEditValueChanged
        TabOrder = 1
      end
      object cbDistressingDent: TcxDBCheckBox
        Left = 90
        Top = 14
        Caption = 'Dent'
        DataBinding.DataField = 'Distress_Dent'
        DataBinding.DataSource = dsCCDEF
        Properties.NullStyle = nssUnchecked
        Properties.OnEditValueChanged = cbDistressingWHPropertiesEditValueChanged
        TabOrder = 2
      end
      object cbDistressingRub: TcxDBCheckBox
        Left = 90
        Top = 33
        Caption = 'Rub'
        DataBinding.DataField = 'Distress_Rub'
        DataBinding.DataSource = dsCCDEF
        Properties.NullStyle = nssUnchecked
        Properties.OnEditValueChanged = cbDistressingWHPropertiesEditValueChanged
        TabOrder = 3
      end
      object cbDistressingKO: TcxDBCheckBox
        Left = 6
        Top = 53
        Caption = 'Knife-Outs'
        DataBinding.DataField = 'Distress_KO'
        DataBinding.DataSource = dsCCDEF
        Properties.NullStyle = nssUnchecked
        Properties.OnEditValueChanged = cbDistressingWHPropertiesEditValueChanged
        TabOrder = 4
      end
      object cbDistressingCracks: TcxDBCheckBox
        Left = 90
        Top = 53
        Caption = 'Cracks'
        DataBinding.DataField = 'Distress_Cracks'
        DataBinding.DataSource = dsCCDEF
        Properties.NullStyle = nssUnchecked
        Properties.OnEditValueChanged = cbDistressingWHPropertiesEditValueChanged
        TabOrder = 5
      end
      object cbDistressingHoned: TcxDBCheckBox
        Left = 6
        Top = 73
        Caption = 'Honed'
        DataBinding.DataField = 'Distress_Honed'
        DataBinding.DataSource = dsCCDEF
        Properties.NullStyle = nssUnchecked
        Properties.OnEditValueChanged = cbDistressingWHPropertiesEditValueChanged
        TabOrder = 6
      end
      object cbDistressingWB: TcxDBCheckBox
        Left = 90
        Top = 73
        Caption = 'Wire Brushed'
        DataBinding.DataField = 'Distress_WireBrushed'
        DataBinding.DataSource = dsCCDEF
        Properties.NullStyle = nssUnchecked
        Properties.OnEditValueChanged = cbDistressingWHPropertiesEditValueChanged
        TabOrder = 7
      end
    end
    object gbGlazingType: TDBRadioGroup
      Left = 499
      Top = 24
      Width = 184
      Height = 79
      Align = alCustom
      BiDiMode = bdLeftToRight
      Caption = 'Glazing Type'
      Color = clBtnFace
      Columns = 2
      DataField = 'GlazeType'
      DataSource = dsCCDEF
      Items.Strings = (
        'Accented'
        'Full Brush'
        'Full Wipe'
        'Custom'
        'None')
      ParentBackground = False
      ParentBiDiMode = False
      ParentColor = False
      TabOrder = 2
      Values.Strings = (
        'Accented'
        'Full Brush'
        'Full Wipe'
        'Custom'
        'None')
      OnChange = gbGlazingTypeChange
    end
    object gbGlazingColor: TDBRadioGroup
      Left = 499
      Top = 109
      Width = 184
      Height = 97
      Align = alCustom
      BiDiMode = bdLeftToRight
      Caption = 'Glazing Color'
      Color = clBtnFace
      Columns = 2
      DataField = 'GlazeType'
      DataSource = dsCCDEF
      Items.Strings = (
        'Black'
        'Graphite'
        'Pewter'
        'Umber'
        'VD Brown'
        'Custom'
        'None')
      ParentBackground = False
      ParentBiDiMode = False
      ParentColor = False
      TabOrder = 3
      Values.Strings = (
        'Black'
        'Graphite'
        'Pewter'
        'Umber'
        'VD Brown'
        'Custom'
        'None')
    end
    object dbSubmittedDate: TcxDBDateEdit
      Left = 458
      Top = 379
      DataBinding.DataField = 'Submitted_Date'
      DataBinding.DataSource = dsCCApproval
      Enabled = False
      TabOrder = 4
      Width = 150
    end
    object edSubmittedBy: TcxDBTextEdit
      Left = 458
      Top = 352
      DataBinding.DataField = 'Submitted_By'
      DataBinding.DataSource = dsCCApproval
      Enabled = False
      TabOrder = 5
      Width = 150
    end
    object edApproxLead: TcxTextEdit
      Left = 152
      Top = 379
      Enabled = False
      TabOrder = 6
      Visible = False
      Width = 150
    end
    object cbFinishPriceGroup: TcxDBComboBox
      Left = 152
      Top = 352
      DataBinding.DataField = 'FinishPriceGroup'
      DataBinding.DataSource = dsCCDEF
      Enabled = False
      Properties.Items.Strings = (
        'Fan Deck Match'
        'Custom Match')
      TabOrder = 7
      Visible = False
      Width = 150
    end
    object cbFinishType: TcxDBComboBox
      Left = 97
      Top = 203
      DataBinding.DataField = 'finishcategory'
      DataBinding.DataSource = dsCCDEF
      Properties.Items.Strings = (
        'Paint'
        'Stain'
        'Custom Material')
      Properties.OnChange = cbFinishTypePropertiesChange
      Properties.OnEditValueChanged = cbFinishTypePropertiesEditValueChanged
      Style.BorderColor = clGray
      Style.Color = 13290239
      StyleHot.Color = 13290239
      TabOrder = 8
      Width = 145
    end
    object lcWoodTypeNew: TcxDBLookupComboBox
      Left = 344
      Top = 203
      DataBinding.DataField = 'WoodTypeID'
      DataBinding.DataSource = dsCCDEF
      Properties.DropDownRows = 9
      Properties.KeyFieldNames = 'WoodTypeID'
      Properties.ListColumns = <
        item
          FieldName = 'Description'
        end>
      Properties.ListSource = dsWoodType
      Properties.OnChange = lcWoodTypeNewPropertiesChange
      Style.Color = 13290239
      TabOrder = 9
      Width = 136
    end
    object edtCustomMaterialName: TcxDBTextEdit
      Left = 344
      Top = 230
      DataBinding.DataField = 'CustomMaterialName'
      DataBinding.DataSource = dsCCDEF
      StyleDisabled.TextColor = clWindowText
      TabOrder = 10
      Width = 136
    end
    object memColorDescription: TcxDBMemo
      Left = 96
      Top = 257
      DataBinding.DataField = 'Color_Description'
      DataBinding.DataSource = dsCCDEF
      Style.Color = 13290239
      TabOrder = 11
      Height = 46
      Width = 384
    end
    object cbSheen: TcxDBComboBox
      Left = 97
      Top = 309
      DataBinding.DataField = 'Sheen'
      DataBinding.DataSource = dsCCDEF
      Properties.Items.Strings = (
        '20 (Standard)'
        '40'
        '10'
        'Unfinished')
      Style.BorderColor = 13290239
      Style.Color = 13290239
      Style.LookAndFeel.ScrollbarMode = sbmClassic
      StyleDisabled.LookAndFeel.ScrollbarMode = sbmClassic
      StyleFocused.LookAndFeel.ScrollbarMode = sbmClassic
      StyleHot.LookAndFeel.ScrollbarMode = sbmClassic
      StyleReadOnly.LookAndFeel.ScrollbarMode = sbmClassic
      TabOrder = 12
      Width = 145
    end
    object lcCutTypeID: TcxDBLookupComboBox
      Left = 316
      Top = 309
      DataBinding.DataField = 'CutTypeID'
      DataBinding.DataSource = dsCCDEF
      Properties.DropDownRows = 9
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'Description'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsCutType
      Style.Color = 13290239
      TabOrder = 13
      Visible = False
      Width = 164
    end
    object cbSampleType: TcxDBComboBox
      Left = 97
      Top = 45
      DataBinding.DataField = 'SampleType'
      DataBinding.DataSource = dsCCApproval
      Properties.Items.Strings = (
        'New Finish/Material'
        'Predeveloped Color')
      Properties.OnEditValueChanged = cbSampleTypePropertiesEditValueChanged
      Style.BorderColor = 13290239
      Style.Color = 13290239
      Style.LookAndFeel.ScrollbarMode = sbmClassic
      StyleDisabled.LookAndFeel.ScrollbarMode = sbmClassic
      StyleFocused.LookAndFeel.ScrollbarMode = sbmClassic
      StyleHot.LookAndFeel.ScrollbarMode = sbmClassic
      StyleReadOnly.LookAndFeel.ScrollbarMode = sbmClassic
      TabOrder = 14
      Width = 131
    end
    object edConstructionStyle: TcxDBComboBox
      Left = 96
      Top = 74
      DataBinding.DataField = 'ConstructionStyle'
      DataBinding.DataSource = dsCCApproval
      Properties.Items.Strings = (
        'Framed'
        '(Euro) Frameless')
      Style.Color = 13290239
      TabOrder = 15
      Width = 132
    end
    object cbSampleDescription: TcxDBComboBox
      Left = 97
      Top = 102
      DataBinding.DataField = 'SampleType'
      DataBinding.DataSource = dsCCDEF
      Properties.Items.Strings = (
        'Board'
        'Door')
      Style.Color = clWhite
      TabOrder = 16
      Width = 131
    end
    object rgDoorSample: TDBRadioGroup
      Left = 97
      Top = 129
      Width = 108
      Height = 39
      Columns = 2
      Ctl3D = True
      DataField = 'Door_Sample_Needed'
      DataSource = dsCCApproval
      Items.Strings = (
        'Yes'
        'No')
      ParentCtl3D = False
      TabOrder = 17
      Values.Strings = (
        'True'
        'False')
    end
    object edRoomNames: TcxDBTextEdit
      Left = 290
      Top = 133
      DataBinding.DataField = 'Room_Names'
      DataBinding.DataSource = dsCCApproval
      Style.Color = 13290239
      StyleHot.Color = 13290239
      TabOrder = 18
      Width = 190
    end
    object edRoomNums: TcxDBTextEdit
      Left = 367
      Top = 102
      DataBinding.DataField = 'Room_Nums'
      DataBinding.DataSource = dsCCApproval
      Style.Color = 13290239
      StyleHot.Color = 13290239
      TabOrder = 19
      Width = 113
    end
    object lcDoorStyle: TcxDBLookupComboBox
      Left = 316
      Top = 74
      DataBinding.DataField = 'DoorStyle'
      DataBinding.DataSource = dsCCApproval
      Properties.KeyFieldNames = 'Terminology'
      Properties.ListColumns = <
        item
          FieldName = 'Terminology'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsDoorStyle
      Style.Color = 13290239
      TabOrder = 20
      Width = 164
    end
    object cbFinishCategory: TcxDBComboBox
      Left = 359
      Top = 45
      DataBinding.DataField = 'Price_Group'
      DataBinding.DataSource = dsCCApproval
      Properties.Items.Strings = (
        'Fan Deck'
        'Sample')
      Properties.OnEditValueChanged = cbFinishCategoryPropertiesEditValueChanged
      Style.Color = 13290239
      TabOrder = 21
      Visible = False
      Width = 121
    end
    object lcPCTCustomColor: TcxLookupComboBox
      Left = 398
      Top = 45
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'CC_ID'
      Properties.ListColumns = <
        item
          FieldName = 'PCT_CC_Num'
        end>
      Properties.ListOptions.AnsiSort = True
      Properties.ListSource = dsCustomColor
      Properties.OnEditValueChanged = lcPCTCustomColorPropertiesEditValueChanged
      Style.Color = 13290239
      Style.LookAndFeel.NativeStyle = False
      Style.LookAndFeel.ScrollbarMode = sbmClassic
      StyleDisabled.Color = clBtnFace
      StyleDisabled.LookAndFeel.NativeStyle = False
      StyleDisabled.LookAndFeel.ScrollbarMode = sbmClassic
      StyleFocused.LookAndFeel.NativeStyle = False
      StyleFocused.LookAndFeel.ScrollbarMode = sbmClassic
      StyleHot.LookAndFeel.NativeStyle = False
      StyleHot.LookAndFeel.ScrollbarMode = sbmClassic
      StyleReadOnly.LookAndFeel.NativeStyle = False
      StyleReadOnly.LookAndFeel.ScrollbarMode = sbmClassic
      TabOrder = 22
      Visible = False
      Width = 82
    end
  end
  object JvCaptionPanel3: TJvCaptionPanel
    Left = 0
    Top = 153
    Width = 701
    Height = 136
    Align = alTop
    AutoDrag = False
    Buttons = []
    Caption = 'Contact to Approve Finish'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 3
    object lblRoleBuyer: TLabel
      Left = 60
      Top = 62
      Width = 28
      Height = 13
      Hint = 
        'Signs and approves final drawings and final contract. Point of c' +
        'ontact for invoice and payment.'
      Caption = 'Buyer'
      Color = clBtnFace
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentColor = False
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
    end
    object lblRoleContractor: TLabel
      Left = 36
      Top = 43
      Width = 52
      Height = 13
      Hint = 'Point of contact for the job.'
      Caption = 'Contractor'
      Color = clBtnFace
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentColor = False
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
    end
    object lblRoleOwner: TLabel
      Left = 11
      Top = 82
      Width = 77
      Height = 13
      Hint = 'Owner of the property.'
      Caption = 'Property Owner'
      Color = clBtnFace
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentColor = False
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
    end
    object lblCell: TLabel
      Left = 307
      Top = 21
      Width = 30
      Height = 13
      Caption = 'Phone'
    end
    object Label10: TLabel
      Left = 178
      Top = 21
      Width = 27
      Height = 13
      Caption = 'Name'
    end
    object lblRoleDesigner: TLabel
      Left = 46
      Top = 103
      Width = 42
      Height = 13
      Hint = 'Project design contact.'
      Caption = 'Designer'
      Color = clBtnFace
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentColor = False
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
    end
    object Label11: TLabel
      Left = 408
      Top = 21
      Width = 39
      Height = 13
      Caption = 'Address'
    end
    object lblEmail: TLabel
      Left = 603
      Top = 21
      Width = 24
      Height = 13
      Caption = 'Email'
    end
    object cxGrid1: TcxGrid
      Left = 118
      Top = 60
      Width = 575
      Height = 19
      TabOrder = 0
      object gvBuyer: TcxGridDBTableView
        DataController.DataSource = dmCustomFinishes.dsBuyer
        DataController.KeyFieldNames = 'ID'
        OptionsData.Appending = True
        OptionsData.Deleting = False
        OptionsView.NoDataToDisplayInfoText = '<No Contact Chosen>'
        OptionsView.ScrollBars = ssNone
        OptionsView.GroupByBox = False
        OptionsView.Header = False
        Preview.AutoHeight = False
        object gvBuyerID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          Visible = False
        end
        object gvBuyerFirst_Name: TcxGridDBColumn
          Caption = 'First Name'
          DataBinding.FieldName = 'First_Name'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object gvBuyerLast_Name: TcxGridDBColumn
          Caption = 'Last Name'
          DataBinding.FieldName = 'Last_Name'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object gvBuyerPhone: TcxGridDBColumn
          DataBinding.FieldName = 'Phone'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = False
          Width = 100
        end
        object gvBuyerStreetNum: TcxGridDBColumn
          DataBinding.FieldName = 'Street_Number'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Width = 50
        end
        object gvBuyerStreetName: TcxGridDBColumn
          DataBinding.FieldName = 'Street_Name'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Width = 110
        end
        object gvBuyerEmail: TcxGridDBColumn
          DataBinding.FieldName = 'Email'
          PropertiesClassName = 'TcxHyperLinkEditProperties'
          Properties.ReadOnly = False
          Properties.SingleClick = True
          Properties.UsePrefix = upOnlyOnExecute
          Properties.Prefix = 'MailTo:'
          Width = 160
        end
      end
      object cxGrid1Level1: TcxGridLevel
        GridView = gvBuyer
      end
    end
    object rgApprovalContact: TcxDBRadioGroup
      Left = 93
      Top = 37
      Alignment = alCenterCenter
      DataBinding.DataField = 'PrimaryContact'
      DataBinding.DataSource = dsCCApproval
      Properties.ImmediatePost = True
      Properties.Items = <
        item
          Value = 'Contractor'
        end
        item
          Value = 'Buyer'
        end
        item
          Value = 'Owner'
        end
        item
          Value = 'Designer'
        end>
      Properties.OnEditValueChanged = cbFinishTypePropertiesEditValueChanged
      TabOrder = 1
      Height = 85
      Width = 26
    end
    object cxGrid2: TcxGrid
      Left = 118
      Top = 80
      Width = 575
      Height = 19
      TabOrder = 2
      object gvOwner: TcxGridDBTableView
        DataController.DataSource = dmCustomFinishes.dsOwner
        DataController.KeyFieldNames = 'ID'
        OptionsData.Appending = True
        OptionsData.Deleting = False
        OptionsView.NoDataToDisplayInfoText = '<No Contact Chosen>'
        OptionsView.ScrollBars = ssNone
        OptionsView.GroupByBox = False
        OptionsView.Header = False
        Preview.AutoHeight = False
        object cxGridDBColumn1: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          Visible = False
        end
        object cxGridDBColumn2: TcxGridDBColumn
          Caption = 'First Name'
          DataBinding.FieldName = 'First_Name'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object cxGridDBColumn3: TcxGridDBColumn
          Caption = 'Last Name'
          DataBinding.FieldName = 'Last_Name'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object cxGridDBColumn4: TcxGridDBColumn
          DataBinding.FieldName = 'Phone'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = False
          Width = 100
        end
        object cxGridDBColumn5: TcxGridDBColumn
          DataBinding.FieldName = 'Street_Number'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Width = 50
        end
        object cxGridDBColumn6: TcxGridDBColumn
          DataBinding.FieldName = 'Street_Name'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Width = 110
        end
        object cxGridDBColumn7: TcxGridDBColumn
          DataBinding.FieldName = 'Email'
          PropertiesClassName = 'TcxHyperLinkEditProperties'
          Properties.ReadOnly = False
          Properties.SingleClick = True
          Properties.UsePrefix = upOnlyOnExecute
          Properties.Prefix = 'MailTo:'
          Width = 160
        end
      end
      object cxGridLevel1: TcxGridLevel
        GridView = gvOwner
      end
    end
    object cxGrid3: TcxGrid
      Left = 118
      Top = 100
      Width = 575
      Height = 19
      TabOrder = 3
      object gvDesigner: TcxGridDBTableView
        DataController.DataSource = dmCustomFinishes.dsDesigner
        DataController.KeyFieldNames = 'ID'
        OptionsData.Appending = True
        OptionsData.Deleting = False
        OptionsView.NoDataToDisplayInfoText = '<No Contact Chosen>'
        OptionsView.ScrollBars = ssNone
        OptionsView.GroupByBox = False
        OptionsView.Header = False
        Preview.AutoHeight = False
        object cxGridDBColumn8: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          Visible = False
        end
        object cxGridDBColumn9: TcxGridDBColumn
          Caption = 'First Name'
          DataBinding.FieldName = 'First_Name'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object cxGridDBColumn10: TcxGridDBColumn
          Caption = 'Last Name'
          DataBinding.FieldName = 'Last_Name'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object cxGridDBColumn11: TcxGridDBColumn
          DataBinding.FieldName = 'Phone'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = False
          Width = 100
        end
        object cxGridDBColumn12: TcxGridDBColumn
          DataBinding.FieldName = 'Street_Number'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Width = 50
        end
        object cxGridDBColumn13: TcxGridDBColumn
          DataBinding.FieldName = 'Street_Name'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Width = 110
        end
        object cxGridDBColumn14: TcxGridDBColumn
          DataBinding.FieldName = 'Email'
          PropertiesClassName = 'TcxHyperLinkEditProperties'
          Properties.ReadOnly = False
          Properties.SingleClick = True
          Properties.UsePrefix = upOnlyOnExecute
          Properties.Prefix = 'MailTo:'
          Width = 160
        end
      end
      object cxGridLevel2: TcxGridLevel
        GridView = gvDesigner
      end
    end
    object cxGrid5: TcxGrid
      Left = 118
      Top = 40
      Width = 575
      Height = 19
      TabOrder = 4
      object gvContractor: TcxGridDBTableView
        DataController.DataSource = dmCustomFinishes.dsContractor
        DataController.KeyFieldNames = 'ID'
        OptionsData.Appending = True
        OptionsData.Deleting = False
        OptionsView.NoDataToDisplayInfoText = '<No Contact Chosen>'
        OptionsView.ScrollBars = ssNone
        OptionsView.GroupByBox = False
        OptionsView.Header = False
        Preview.AutoHeight = False
        object cxGridDBColumn22: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          Visible = False
        end
        object cxGridDBColumn23: TcxGridDBColumn
          Caption = 'First Name'
          DataBinding.FieldName = 'First_Name'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object cxGridDBColumn24: TcxGridDBColumn
          Caption = 'Last Name'
          DataBinding.FieldName = 'Last_Name'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object cxGridDBColumn25: TcxGridDBColumn
          DataBinding.FieldName = 'Phone'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = False
          Width = 100
        end
        object cxGridDBColumn26: TcxGridDBColumn
          DataBinding.FieldName = 'Street_Number'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Width = 50
        end
        object cxGridDBColumn27: TcxGridDBColumn
          DataBinding.FieldName = 'Street_Name'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Width = 110
        end
        object cxGridDBColumn28: TcxGridDBColumn
          DataBinding.FieldName = 'Email'
          PropertiesClassName = 'TcxHyperLinkEditProperties'
          Properties.ReadOnly = False
          Properties.SingleClick = True
          Properties.UsePrefix = upOnlyOnExecute
          Properties.Prefix = 'MailTo:'
          Width = 160
        end
      end
      object cxGridLevel4: TcxGridLevel
        GridView = gvContractor
      end
    end
  end
  object JvCaptionPanel2: TJvCaptionPanel
    Left = 0
    Top = 39
    Width = 701
    Height = 114
    Align = alTop
    AutoDrag = False
    Buttons = []
    Caption = 'Job Information'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    object lblCustExpected: TLabel
      Left = 417
      Top = 21
      Width = 97
      Height = 26
      Alignment = taRightJustify
      Caption = 'Customer Expected Delivery'
      WordWrap = True
    end
    object lblJobnum: TcxLabel
      Left = 67
      Top = 25
      Caption = 'Job #'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 0
      Transparent = True
    end
    object lblPart: TcxLabel
      Left = 178
      Top = 25
      Caption = 'Part'
      TabOrder = 1
    end
    object lblSalesRep: TcxLabel
      Left = 263
      Top = 25
      Caption = 'Sales Rep'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 2
      Transparent = True
    end
    object lblContractor: TcxLabel
      Left = 43
      Top = 51
      Caption = 'Contractor'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 3
      Transparent = True
    end
    object edContractor: TcxDBTextEdit
      Left = 105
      Top = 50
      TabStop = False
      DataBinding.DataField = 'Contractor'
      DataBinding.DataSource = dsPCJobData
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      Width = 262
    end
    object edJobNum: TcxDBTextEdit
      Left = 105
      Top = 24
      DataBinding.DataField = 'JobNum'
      DataBinding.DataSource = dsPCJobData
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 67
    end
    object edCustExpected: TcxDBDateEdit
      Left = 521
      Top = 24
      TabStop = False
      DataBinding.DataField = 'Customer_Expected_Delivery'
      DataBinding.DataSource = dsPCJobData
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 6
      Width = 150
    end
    object edJobName: TcxDBTextEdit
      Left = 105
      Top = 80
      TabStop = False
      DataBinding.DataField = 'Job_Name'
      DataBinding.DataSource = dsPCJobData
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 7
      Width = 262
    end
    object lblJobName: TcxLabel
      Left = 48
      Top = 81
      Caption = 'Job Name'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 8
      Transparent = True
    end
    object cbPart: TcxDBComboBox
      Left = 208
      Top = 24
      DataBinding.DataField = 'Part'
      DataBinding.DataSource = dsPCJobData
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 9
      Width = 52
    end
    object cbSalesInitial: TcxDBComboBox
      Left = 315
      Top = 24
      DataBinding.DataField = 'Sales_Initial'
      DataBinding.DataSource = dsPCJobData
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 10
      Width = 52
    end
    object edJobLocation: TcxDBTextEdit
      Left = 521
      Top = 50
      TabStop = False
      DataBinding.DataField = 'Job_Location'
      DataBinding.DataSource = dsPCJobData
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 11
      Width = 150
    end
    object lblJobLocation: TcxLabel
      Left = 451
      Top = 52
      Caption = 'Job Location'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 12
      Transparent = True
    end
  end
  object dsDoorStyle: TDataSource
    DataSet = qryDoorStyle
    Left = 412
    Top = 114
  end
  object qryDoorStyle: TADOQuery
    Connection = dmCustomFinishes.dbMPCS
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'Select Terminology FROM OptionsPricing'
      'WHERE Type LIKE '#39'Doors'#39' and Discontinued IS NULL')
    Left = 440
    Top = 114
  end
  object qryCCDEF: TADOQuery
    Connection = dmCustomFinishes.dbMPCS
    CursorType = ctStatic
    BeforePost = qryCCDEFBeforePost
    Parameters = <>
    SQL.Strings = (
      'SELECT * '
      'FROM CC_Main ')
    Left = 244
    Top = 254
  end
  object dsCCDEF: TDataSource
    DataSet = qryCCDEF
    Left = 188
    Top = 254
  end
  object qryPCJobData: TADOQuery
    Connection = dmCustomFinishes.dbMPCS
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT ID, Jobnum, Part, Sales_Initial, Contractor, Job_Name,'
      'Job_Location,  '
      'ContractorID, Approved_Sales, Customer_Expected_Delivery'
      'FROM PCJobData')
    Left = 404
    Top = 2
  end
  object dsPCJobData: TDataSource
    DataSet = qryPCJobData
    Left = 348
    Top = 2
  end
  object qryCCApproval: TADOQuery
    Connection = dmCustomFinishes.dbMPCS
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT     *'
      'FROM  CC_CustomerApproval ')
    Left = 552
    Top = 34
  end
  object dsCCApproval: TDataSource
    DataSet = qryCCApproval
    Left = 496
    Top = 34
  end
  object dsWoodType: TDataSource
    DataSet = qryWoodType
    Left = 100
    Top = 94
  end
  object qryWoodType: TADOQuery
    Connection = dmCustomFinishes.dbMPCS
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT *'
      'FROM _MfgWoodType'
      
        'WHERE WoodtypeID IN('#39'8'#39','#39'11'#39','#39'13'#39','#39'37'#39','#39'41'#39','#39'50'#39','#39'53'#39','#39'98'#39','#39'163'#39 +
        ')')
    Left = 124
    Top = 94
  end
  object dsCustomColor: TDataSource
    DataSet = qryCustomColor
    Left = 284
    Top = 110
  end
  object qryCustomColor: TADOQuery
    Connection = dmCustomFinishes.dbMPCS
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT *'
      'FROM CC_MAIN'
      'WHERE Cancelled_Finish IS NULL and PCT_CC_NUM IS NOT NULL '
      'ORDER BY PCT_CC_NUM')
    Left = 316
    Top = 110
  end
  object alDB: TActionList
    OnUpdate = alDBUpdate
    Left = 36
    Top = 76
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
  object frxPDFExport1: TfrxPDFExport
    UseFileCache = True
    ShowProgress = True
    OverwritePrompt = False
    DataOnly = False
    InteractiveFormsFontSubset = 'A-Z,a-z,0-9,#43-#47 '
    OpenAfterExport = False
    PrintOptimized = False
    Outline = False
    Background = False
    Quality = 95
    Transparency = False
    Author = 'FastReport'
    Subject = 'FastReport PDF export'
    Creator = 'FastReport'
    ProtectionFlags = [ePrint, eModify, eCopy, eAnnot]
    HideToolbar = False
    HideMenubar = False
    HideWindowUI = False
    FitWindow = False
    CenterWindow = False
    PrintScaling = False
    PdfA = False
    PDFStandard = psNone
    PDFVersion = pv17
    PDFColorSpace = csDeviceRGB
    Left = 633
    Top = 128
  end
  object spSendSQLEmail: TADOStoredProc
    Connection = dmCustomFinishes.dbMPCS
    ProcedureName = 'spSendSQLEmail;1'
    Parameters = <
      item
        Name = '@RETURN_VALUE'
        DataType = ftInteger
        Direction = pdReturnValue
        Precision = 10
        Value = Null
      end
      item
        Name = '@USER'
        Attributes = [paNullable]
        DataType = ftString
        Size = 2147483647
        Value = Null
      end
      item
        Name = '@RECIPIENTS'
        Attributes = [paNullable]
        DataType = ftString
        Size = 2147483647
        Value = Null
      end
      item
        Name = '@SUBJECT'
        Attributes = [paNullable]
        DataType = ftString
        Size = 2147483647
        Value = Null
      end
      item
        Name = '@HTMLBODY'
        Attributes = [paNullable]
        DataType = ftString
        Size = 2147483647
        Value = Null
      end
      item
        Name = '@ATTACHMENT'
        Attributes = [paNullable]
        DataType = ftString
        Size = 2147483647
        Value = Null
      end>
    Prepared = True
    Left = 248
  end
  object dsCutType: TDataSource
    DataSet = qryCutType
    Left = 63
    Top = 243
  end
  object qryCutType: TADOQuery
    Connection = dmCustomFinishes.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    Parameters = <
      item
        Name = 'WoodType'
        Attributes = [paNullable]
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 150
        Value = Null
      end>
    SQL.Strings = (
      'SELECT CT.ID'
      #9',CT.Description'
      #9',CT.WoodTypeID'
      #9',WT.Description AS WoodType'
      'FROM CC_CutType CT'
      #9'INNER JOIN _MfgWoodType WT ON WT.WoodTypeID = CT.WoodTypeID'
      'WHERE WT.Description = :WoodType'
      '')
    Left = 31
    Top = 251
  end
  object qryPreDevDoors: TADODataSet
    Connection = dmCustomFinishes.dbMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT TOP 1 M.CC_ID'#13#10#9',M.PCT_CC_Num'#13#10#9',M.Color_Description'#13#10#9',M' +
      '.CAID'#13#10#9',CA.DoorStyle AS Terminology'#13#10'FROM CC_Main M'#13#10#9'LEFT OUTE' +
      'R JOIN (SELECT CA_ID, CC_ID, CAID, DoorStyle FROM  CC_CustomerAp' +
      'proval) CA ON CA.CC_ID = M.CC_ID'#13#10'WHERE M.PCT_CC_Num IS NOT NULL' +
      ' AND M.PCT_CC_Num = :Color'#13#10'ORDER BY CA_ID'
    Parameters = <
      item
        Name = 'Color'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 344
    Top = 661
  end
  object dsPreDevDoors: TDataSource
    DataSet = qryPreDevDoors
    Left = 376
    Top = 653
  end
end

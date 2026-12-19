inherited frmNewBid: TfrmNewBid
  Left = 849
  Top = 539
  Caption = 'New Bid'
  ClientHeight = 214
  ClientWidth = 918
  ExplicitWidth = 936
  ExplicitHeight = 255
  PixelsPerInch = 96
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 195
    Width = 918
    ExplicitTop = 195
    ExplicitWidth = 918
  end
  object tlbrBtns: TToolBar [1]
    Left = 0
    Top = 0
    Width = 918
    Height = 44
    ButtonHeight = 44
    ButtonWidth = 44
    Caption = 'tlbrBtns'
    Color = clBtnFace
    DrawingStyle = dsGradient
    Images = dmLeads.imgLstNavButtons
    ParentColor = False
    TabOrder = 1
    object btnPost: TToolButton
      Left = 0
      Top = 0
      Hint = 'Post Data to the Database'
      ImageIndex = 19
      ParentShowHint = False
      ShowHint = True
      OnClick = btnPostClick
    end
    object btnCancel: TToolButton
      Left = 44
      Top = 0
      Hint = 'Cancel Changes'
      ImageIndex = 18
      ParentShowHint = False
      ShowHint = True
      OnClick = btnCancelClick
    end
  end
  object pnlBackground: TPanel [2]
    Left = 0
    Top = 44
    Width = 918
    Height = 151
    Align = alClient
    BevelOuter = bvNone
    TabOrder = 2
    object edJobNum: TcxDBMaskEdit
      Left = 86
      Top = 24
      DataBinding.DataField = 'JobNum'
      DataBinding.DataSource = dmLeads.dsPCJobData
      PopupMenu = popJobNum
      Properties.Alignment.Horz = taLeftJustify
      Properties.MaskKind = emkRegExpr
      Properties.EditMask = '\d+'
      Properties.MaxLength = 0
      Properties.ReadOnly = True
      Style.StyleController = styRequired
      TabOrder = 0
      OnExit = TextBoxExit
      Width = 121
    end
    object lblJobNum: TcxLabel
      Left = 48
      Top = 25
      Caption = 'Job #'
    end
    object lblPart: TcxLabel
      Left = 56
      Top = 52
      Caption = 'Part'
    end
    object edPart: TcxDBTextEdit
      Left = 86
      Top = 51
      DataBinding.DataField = 'Part'
      DataBinding.DataSource = dmLeads.dsPCJobData
      Properties.ReadOnly = True
      Style.StyleController = styNormal
      TabOrder = 1
      OnExit = TextBoxExit
      Width = 121
    end
    object cbContractor: TcxDBLookupComboBox
      Left = 86
      Top = 78
      DataBinding.DataField = 'Contractor'
      DataBinding.DataSource = dmLeads.dsPCJobData
      Properties.KeyFieldNames = 'Name'
      Properties.ListColumns = <
        item
          SortOrder = soAscending
          FieldName = 'Name'
        end>
      Properties.ListOptions.AnsiSort = True
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dmLeads.dsContractor
      Style.StyleController = styRequired
      TabOrder = 2
      OnExit = TextBoxExit
      Width = 121
    end
    object lblContractor: TcxLabel
      Left = 24
      Top = 79
      Caption = 'Contractor'
    end
    object lblJob_Name: TcxLabel
      Left = 248
      Top = 25
      Caption = 'Job Name'
    end
    object edJob_Name: TcxDBTextEdit
      Left = 305
      Top = 24
      DataBinding.DataField = 'Job_Name'
      DataBinding.DataSource = dmLeads.dsPCJobData
      Style.StyleController = styRequired
      TabOrder = 4
      OnExit = TextBoxExit
      Width = 121
    end
    object cbbidtype: TcxDBComboBox
      Left = 761
      Top = 24
      DataBinding.DataField = 'bidtype'
      DataBinding.DataSource = dmLeads.dsCustomTeamLog
      Properties.Items.Strings = (
        'Production'
        'Infill'
        'Multi-Family'
        'Custom'
        'Remodel'
        'Additional'
        'Commercial'
        'Samples'
        '?????')
      Style.StyleController = styRequired
      TabOrder = 8
      OnExit = TextBoxExit
      Width = 121
    end
    object lblProjectType: TcxLabel
      Left = 713
      Top = 25
      Caption = 'Markets'
    end
    object lblStreetAddress: TcxLabel
      Left = 254
      Top = 52
      Caption = 'Street #'
    end
    object edStreetNum: TcxDBTextEdit
      Left = 305
      Top = 51
      DataBinding.DataField = 'Street_Num'
      DataBinding.DataSource = dmLeads.dsCustomTeamLog
      ParentFont = False
      Style.StyleController = styRequired
      TabOrder = 5
      OnExit = TextBoxExit
      Width = 121
    end
    object lblJobLocation: TcxLabel
      Left = 234
      Top = 106
      Caption = 'Job Location'
    end
    object lblLead_Provider: TcxLabel
      Left = 460
      Top = 24
      Caption = 'Lead Provider'
    end
    object edLead_Provider: TcxDBTextEdit
      Left = 536
      Top = 24
      DataBinding.DataField = 'Lead_Provider'
      DataBinding.DataSource = dmLeads.dsCustomTeamLog
      ParentFont = False
      Style.StyleController = styRequired
      TabOrder = 9
      OnExit = TextBoxExit
      Width = 121
    end
    object cbLead_Category: TcxDBComboBox
      Left = 536
      Top = 78
      DataBinding.DataField = 'Lead_Category'
      DataBinding.DataSource = dmLeads.dsCustomTeamLog
      ParentFont = False
      Properties.DropDownListStyle = lsEditFixedList
      Properties.Items.Strings = (
        'Existing Contractor'
        'Magazine'
        'New Contractor'
        'Other Marketing'
        'Other Sources'
        'Owner'
        'Signage'
        'Trade Partner'
        'Unknown')
      Properties.Sorted = True
      Style.StyleController = styRequired
      TabOrder = 10
      OnExit = TextBoxExit
      Width = 121
    end
    object lblLead_Category: TcxLabel
      Left = 455
      Top = 79
      Caption = 'Lead Category'
    end
    object lblLead_Source: TcxLabel
      Left = 467
      Top = 106
      Caption = 'Lead Source'
    end
    object cbLead_Source: TcxDBComboBox
      Left = 536
      Top = 105
      DataBinding.DataField = 'Lead_Source'
      DataBinding.DataSource = dmLeads.dsCustomTeamLog
      ParentFont = False
      Properties.DropDownListStyle = lsEditFixedList
      Properties.Sorted = True
      Style.StyleController = styRequired
      TabOrder = 11
      OnExit = TextBoxExit
      Width = 121
    end
    object lblNumberOfUnits: TcxLabel
      Left = 703
      Top = 52
      Caption = '# of Units'
    end
    object edNumberOfUnits: TcxDBMaskEdit
      Left = 761
      Top = 51
      DataBinding.DataField = 'Number_Of_Units'
      DataBinding.DataSource = dmLeads.dsCustomTeamLog
      ParentFont = False
      Properties.MaskKind = emkRegExpr
      Properties.EditMask = '\d+'
      Properties.MaxLength = 0
      Style.StyleController = styRequired
      TabOrder = 12
      OnExit = TextBoxExit
      Width = 121
    end
    object lblSalesInitial: TcxLabel
      Left = 23
      Top = 106
      Caption = 'Sales Initial'
    end
    object lblSiteReady: TcxLabel
      Left = 700
      Top = 79
      Caption = 'Site Ready'
    end
    object edSiteReadyDate: TcxDBDateEdit
      Left = 761
      Top = 78
      DataBinding.DataField = 'Site_Ready_Date'
      DataBinding.DataSource = dmLeads.dsPCJobData
      ParentFont = False
      Properties.DateButtons = [btnClear, btnToday]
      Properties.ReadOnly = False
      Properties.ShowTime = False
      Style.StyleController = styRequired
      TabOrder = 13
      OnExit = TextBoxExit
      Width = 121
    end
    object edFollowUpDate: TcxDBDateEdit
      Left = 761
      Top = 105
      DataBinding.DataField = 'nextfollowupdate'
      DataBinding.DataSource = dmLeads.dsCustomTeamLog
      ParentFont = False
      Properties.DateButtons = [btnClear, btnToday]
      Properties.ShowTime = False
      Style.StyleController = styRequired
      TabOrder = 14
      OnExit = TextBoxExit
      Width = 121
    end
    object lblFollowUpDate: TcxLabel
      Left = 679
      Top = 106
      Caption = 'Follow Up Date'
    end
    object lblLogInDate: TcxLabel
      Left = 695
      Top = 133
      Caption = 'Log In Date'
      Visible = False
    end
    object edLogInDate: TcxDBDateEdit
      Left = 761
      Top = 132
      DataBinding.DataField = 'loggedin'
      DataBinding.DataSource = dmLeads.dsCustomTeamLog
      Enabled = False
      ParentFont = False
      Properties.DateButtons = [btnClear, btnToday]
      Properties.ReadOnly = True
      Properties.ShowTime = False
      Style.StyleController = styNormal
      TabOrder = 15
      Visible = False
      OnExit = TextBoxExit
      Width = 121
    end
    object cbJob_Location: TcxDBLookupComboBox
      Left = 305
      Top = 105
      DataBinding.DataField = 'Job_Location'
      DataBinding.DataSource = dmLeads.dsPCJobData
      Properties.KeyFieldNames = 'City'
      Properties.ListColumns = <
        item
          SortOrder = soAscending
          FieldName = 'City'
        end>
      Properties.ListOptions.AnsiSort = True
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dmLeads.dsCities
      Style.StyleController = styRequired
      TabOrder = 7
      OnExit = TextBoxExit
      Width = 121
    end
    object cbSales_Initial: TcxDBComboBox
      Left = 86
      Top = 105
      DataBinding.DataField = 'Sales_Initial'
      DataBinding.DataSource = dmLeads.dsPCJobData
      Properties.DropDownListStyle = lsEditFixedList
      Properties.Items.Strings = (
        'Production'
        'Infill'
        'Multi-Family'
        'Custom'
        'Remodel'
        'Additional'
        'Commercial'
        'Samples'
        '?????')
      Style.StyleController = styRequired
      TabOrder = 3
      OnExit = TextBoxExit
      Width = 121
    end
    object lblStreetName: TcxLabel
      Left = 235
      Top = 79
      Caption = 'Street Name'
    end
    object edStreetName: TcxDBTextEdit
      Left = 305
      Top = 78
      DataBinding.DataField = 'Street_Name'
      DataBinding.DataSource = dmLeads.dsCustomTeamLog
      ParentFont = False
      Style.StyleController = styRequired
      TabOrder = 6
      OnExit = TextBoxExit
      Width = 121
    end
    object cbLead_Type: TcxDBComboBox
      Left = 536
      Top = 51
      DataBinding.DataField = 'Lead_Type'
      DataBinding.DataSource = dmLeads.dsCustomTeamLog
      ParentFont = False
      Properties.DropDownListStyle = lsEditFixedList
      Properties.Items.Strings = (
        'Existing Contractor'
        'Magazine'
        'New Contractor'
        'Other Marketing'
        'Other Sources'
        'Owner'
        'Signage'
        'Trade Partner'
        'Unknown')
      Properties.Sorted = True
      Style.StyleController = styRequired
      TabOrder = 32
      OnExit = TextBoxExit
      Width = 121
    end
    object cxLabel1: TcxLabel
      Left = 475
      Top = 52
      Caption = 'Lead Type'
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 146
    Top = 8
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 176
    Top = 8
  end
  object styNormal: TcxEditStyleController
    StyleDisabled.BorderColor = clDefault
    StyleDisabled.TextColor = clBtnText
    StyleFocused.Color = clCream
    StyleHot.Color = clSkyBlue
    Left = 208
    Top = 8
    PixelsPerInch = 96
  end
  object styRequired: TcxEditStyleController
    Style.Color = 8421631
    StyleDisabled.BorderColor = clDefault
    StyleDisabled.TextColor = clBtnText
    StyleFocused.Color = clCream
    StyleHot.Color = clSkyBlue
    Left = 240
    Top = 8
    PixelsPerInch = 96
  end
  object popJobNum: TPopupMenu
    Left = 372
    Top = 6
  end
end

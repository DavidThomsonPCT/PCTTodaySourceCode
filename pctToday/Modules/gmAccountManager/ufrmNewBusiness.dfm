object frmNewBusiness: TfrmNewBusiness
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'Add New Business'
  ClientHeight = 404
  ClientWidth = 779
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
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 779
    Height = 41
    Align = alTop
    TabOrder = 0
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 131
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 41
      ButtonWidth = 41
      Caption = 'ToolBar1'
      Color = clBtnFace
      DrawingStyle = dsGradient
      Images = dmAccountManager.imgLstNavButtons
      ParentColor = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        Action = acSave
      end
      object ToolButton3: TToolButton
        Left = 41
        Top = 0
        Action = acCancel
      end
      object ToolButton2: TToolButton
        Left = 82
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 1
        Style = tbsSeparator
      end
      object btnStateLicense: TToolButton
        Left = 90
        Top = 0
        Hint = 'State License Board'
        Caption = 'btnStateLicense'
        ImageIndex = 43
        OnClick = btnStateLicenseClick
      end
    end
  end
  object pnlNewBusiness: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 779
    Height = 363
    Align = alClient
    Buttons = []
    Caption = 'New Business'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object Label2: TLabel
      Left = 29
      Top = 117
      Width = 71
      Height = 13
      Alignment = taRightJustify
      Caption = 'Business Name'
      FocusControl = edtName
    end
    object Label3: TLabel
      Left = 38
      Top = 278
      Width = 62
      Height = 13
      Alignment = taRightJustify
      Caption = 'Owner Name'
      FocusControl = edtOwner
    end
    object Label4: TLabel
      Left = 59
      Top = 143
      Width = 41
      Height = 13
      Alignment = taRightJustify
      Caption = 'Street #'
      FocusControl = edtStreetNumber
    end
    object Label5: TLabel
      Left = 40
      Top = 170
      Width = 60
      Height = 13
      Alignment = taRightJustify
      Caption = 'Street Name'
      FocusControl = edtStreetName
    end
    object Label6: TLabel
      Left = 31
      Top = 197
      Width = 69
      Height = 13
      Alignment = taRightJustify
      Caption = 'PO Box / Suite'
      FocusControl = edtAddress2
    end
    object Label7: TLabel
      Left = 81
      Top = 224
      Width = 19
      Height = 13
      Alignment = taRightJustify
      Caption = 'City'
    end
    object Label8: TLabel
      Left = 257
      Top = 224
      Width = 26
      Height = 13
      Alignment = taRightJustify
      Caption = 'State'
      FocusControl = edtState
    end
    object Label9: TLabel
      Left = 328
      Top = 224
      Width = 14
      Height = 13
      Alignment = taRightJustify
      Caption = 'Zip'
      FocusControl = edtZip
    end
    object Label10: TLabel
      Left = 26
      Top = 251
      Width = 74
      Height = 13
      Alignment = taRightJustify
      Caption = 'Business Phone'
    end
    object Label15: TLabel
      Left = 54
      Top = 62
      Width = 46
      Height = 13
      Alignment = taRightJustify
      Caption = 'License #'
    end
    object Label12: TLabel
      Left = 76
      Top = 305
      Width = 24
      Height = 13
      Alignment = taRightJustify
      Caption = 'Email'
      FocusControl = edtEmail
    end
    object Label13: TLabel
      Left = 57
      Top = 332
      Width = 43
      Height = 13
      Alignment = taRightJustify
      Caption = 'Web Site'
      FocusControl = edtWebSite
    end
    object Label14: TLabel
      Left = 32
      Top = 35
      Width = 68
      Height = 13
      Alignment = taRightJustify
      Caption = 'Business Type'
    end
    object Label1: TLabel
      Left = 22
      Top = 83
      Width = 78
      Height = 26
      Alignment = taRightJustify
      Caption = 'Business Status Open/Closed'
      WordWrap = True
    end
    object edtName: TcxDBTextEdit
      Left = 106
      Top = 113
      DataBinding.DataField = 'Name'
      DataBinding.DataSource = dsContractor
      Properties.Alignment.Horz = taCenter
      Properties.OnChange = edtNamePropertiesChange
      Style.Color = 11777023
      TabOrder = 5
      Width = 300
    end
    object edtOwner: TcxDBTextEdit
      Left = 106
      Top = 275
      DataBinding.DataField = 'Owner'
      DataBinding.DataSource = dsContractor
      Properties.Alignment.Horz = taCenter
      Style.Color = clWindow
      TabOrder = 13
      Width = 300
    end
    object edtStreetNumber: TcxDBTextEdit
      Left = 106
      Top = 140
      DataBinding.DataField = 'Street_Number'
      DataBinding.DataSource = dsContractor
      Properties.Alignment.Horz = taCenter
      Properties.OnChange = edtStreetNumberPropertiesChange
      Style.Color = 11777023
      TabOrder = 6
      Width = 65
    end
    object edtStreetName: TcxDBTextEdit
      Left = 106
      Top = 167
      DataBinding.DataField = 'Street_Name'
      DataBinding.DataSource = dsContractor
      Properties.Alignment.Horz = taCenter
      Properties.OnChange = edtStreetNamePropertiesChange
      Style.Color = 11777023
      TabOrder = 7
      Width = 300
    end
    object edtAddress2: TcxDBTextEdit
      Left = 106
      Top = 194
      DataBinding.DataField = 'Address2'
      DataBinding.DataSource = dsContractor
      Properties.Alignment.Horz = taCenter
      TabOrder = 8
      Width = 300
    end
    object edtState: TcxDBTextEdit
      Left = 289
      Top = 221
      DataBinding.DataField = 'State'
      DataBinding.DataSource = dsContractor
      TabOrder = 10
      Width = 33
    end
    object edtZip: TcxDBTextEdit
      Left = 348
      Top = 221
      DataBinding.DataField = 'Zip'
      DataBinding.DataSource = dsContractor
      TabOrder = 11
      Width = 58
    end
    object edtLicenseNumber: TcxDBCurrencyEdit
      Left = 106
      Top = 59
      DataBinding.DataField = 'LicenseNumber'
      DataBinding.DataSource = dsContractor
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = '0'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      OnExit = edtLicenseNumberExit
      OnKeyDown = edtLicenseNumberKeyDown
      Width = 145
    end
    object cbCity: TcxDBLookupComboBox
      Left = 106
      Top = 221
      DataBinding.DataField = 'City'
      DataBinding.DataSource = dsContractor
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'City'
      Properties.ListColumns = <
        item
          FieldName = 'City'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsCities
      Properties.OnChange = cbCityPropertiesChange
      Style.BorderColor = clWindowFrame
      Style.Color = 11777023
      TabOrder = 9
      Width = 145
    end
    object chkBClassLicense: TcxDBCheckBox
      Left = 257
      Top = 60
      Caption = 'B Class License'
      DataBinding.DataField = 'BClassLicense'
      DataBinding.DataSource = dsContractor
      Style.TransparentBorder = False
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
    end
    object chkLicenseActive: TcxDBCheckBox
      Left = 355
      Top = 60
      Caption = 'License Active'
      DataBinding.DataField = 'LicenseActive'
      DataBinding.DataSource = dsContractor
      Style.TransparentBorder = False
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
    end
    object gbLeads: TGroupBox
      Left = 464
      Top = 29
      Width = 297
      Height = 321
      Caption = 'Lead Information'
      TabOrder = 16
      object Label11: TLabel
        Left = 47
        Top = 46
        Width = 24
        Height = 13
        Alignment = taRightJustify
        Caption = 'Type'
      end
      object lblLead_Provider: TLabel
        Left = 31
        Top = 19
        Width = 40
        Height = 13
        Alignment = taRightJustify
        Caption = 'Provider'
      end
      object lblLead_Category: TLabel
        Left = 26
        Top = 73
        Width = 45
        Height = 13
        Alignment = taRightJustify
        Caption = 'Category'
      end
      object lblLead_Source: TLabel
        Left = 38
        Top = 100
        Width = 33
        Height = 13
        Alignment = taRightJustify
        Caption = 'Source'
      end
      object Label16: TLabel
        Left = 5
        Top = 128
        Width = 50
        Height = 13
        Alignment = taRightJustify
        Caption = 'Comments'
      end
      object edLeadProvider: TcxDBTextEdit
        Left = 77
        Top = 16
        DataBinding.DataField = 'Lead_Provider'
        DataBinding.DataSource = dsContractor
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = False
        Properties.OnChange = edLeadProviderPropertiesChange
        Style.Color = 11777023
        StyleDisabled.TextColor = clWindowText
        StyleFocused.Color = clInfoBk
        StyleHot.Color = clSkyBlue
        TabOrder = 0
        Width = 165
      end
      object cbLeadType: TcxDBLookupComboBox
        Left = 77
        Top = 43
        DataBinding.DataField = 'Lead_Type'
        DataBinding.DataSource = dsContractor
        Properties.Alignment.Horz = taCenter
        Properties.GridMode = True
        Properties.KeyFieldNames = 'TypeID'
        Properties.ListColumns = <
          item
            FieldName = 'Name'
          end>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsLeadTypes
        Properties.OnChange = cbLeadTypePropertiesChange
        Style.Color = 11777023
        TabOrder = 1
        Width = 165
      end
      object cbLeadCategory: TcxDBLookupComboBox
        Left = 77
        Top = 70
        DataBinding.DataField = 'Lead_Category'
        DataBinding.DataSource = dsContractor
        Properties.Alignment.Horz = taCenter
        Properties.GridMode = True
        Properties.KeyFieldNames = 'CategoryID'
        Properties.ListColumns = <
          item
            FieldName = 'Category'
          end>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsLeadCategories
        Properties.OnChange = cbLeadCategoryPropertiesChange
        Style.Color = 11777023
        TabOrder = 2
        Width = 165
      end
      object cbLeadSource: TcxDBLookupComboBox
        Left = 77
        Top = 97
        DataBinding.DataField = 'Lead_Source'
        DataBinding.DataSource = dsContractor
        Properties.Alignment.Horz = taCenter
        Properties.GridMode = True
        Properties.KeyFieldNames = 'LeadSource'
        Properties.ListColumns = <
          item
            FieldName = 'LeadSource'
          end>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.RowSelect = False
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsLeadSources
        Properties.OnChange = cbLeadSourcePropertiesChange
        Style.Color = 11777023
        TabOrder = 3
        Width = 165
      end
      object mLead_Comments: TcxDBMemo
        Left = 6
        Top = 145
        DataBinding.DataField = 'Lead_Comments'
        DataBinding.DataSource = dsContractor
        TabOrder = 4
        Height = 169
        Width = 285
      end
    end
    object edtEmail: TcxDBTextEdit
      Left = 106
      Top = 302
      DataBinding.DataField = 'Email'
      DataBinding.DataSource = dsContractor
      Properties.Alignment.Horz = taCenter
      TabOrder = 14
      Width = 300
    end
    object edtWebSite: TcxDBTextEdit
      Left = 106
      Top = 329
      DataBinding.DataField = 'Web_Site'
      DataBinding.DataSource = dsContractor
      Properties.Alignment.Horz = taCenter
      TabOrder = 15
      Width = 300
    end
    object cbBusinessType: TcxDBLookupComboBox
      Left = 106
      Top = 32
      DataBinding.DataField = 'BusinessTypeID'
      DataBinding.DataSource = dsContractor
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'Description'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsBusinessType
      Properties.OnChange = cbBusinessTypePropertiesChange
      Properties.OnCloseUp = edtCustomerTypePropertiesCloseUp
      Style.Color = 11777023
      TabOrder = 0
      Width = 145
    end
    object cbOpenClosed: TcxDBLookupComboBox
      Left = 106
      Top = 86
      DataBinding.DataField = 'OpenClosedID'
      DataBinding.DataSource = dsContractor
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'Status'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsStatus
      Properties.OnChange = cbOpenClosedIDPropertiesChange
      Style.Color = 11777023
      TabOrder = 4
      Width = 145
    end
    object edtPhone: TcxDBMaskEdit
      Left = 106
      Top = 248
      DataBinding.DataField = 'Phone'
      DataBinding.DataSource = dsContractor
      Properties.Alignment.Horz = taCenter
      Properties.EditMask = '!\(999\) 999-9999;1;_'
      Properties.MaxLength = 0
      Properties.ValidateOnEnter = False
      TabOrder = 12
      Width = 145
    end
  end
  object ActionList1: TActionList
    Images = dmAccountManager.imgLstNavButtons
    OnUpdate = ActionList1Update
    Left = 344
    Top = 137
    object acSave: TAction
      Caption = 'Save'
      Hint = 'Save Changes'
      ImageIndex = 19
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Caption = 'Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 18
      OnExecute = acCancelExecute
    end
  end
  object dsContractor: TDataSource
    DataSet = datContractor
    Left = 320
    Top = 64
  end
  object dsCities: TDataSource
    DataSet = qryCities
    Left = 168
    Top = 350
  end
  object dsBusinessType: TDataSource
    DataSet = qryBusinessType
    Left = 248
    Top = 350
  end
  object dsLeadTypes: TDataSource
    DataSet = qryLeadTypes
    Left = 496
    Top = 286
  end
  object dsLeadCategories: TDataSource
    DataSet = qryLeadCategories
    Left = 528
    Top = 278
  end
  object dsLeadSources: TDataSource
    DataSet = qryLeadSources
    Left = 560
    Top = 278
  end
  object dsStatus: TDataSource
    DataSet = qryStatus
    Left = 208
    Top = 350
  end
  object qryCities: TFDQuery
    Connection = dmAccountManager.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM Cities')
    Left = 168
    Top = 305
  end
  object qryStatus: TFDQuery
    Connection = dmAccountManager.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT ID, Status +'#39' - '#39'+ Description AS Status '
      'FROM ContractorOpenClosedReason'
      'WHERE ClosedDate IS NULL'
      'ORDER BY Status, Description')
    Left = 208
    Top = 305
  end
  object qryBusinessType: TFDQuery
    Connection = dmAccountManager.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT * '
      'FROM BusinessType'
      'ORDER BY Description')
    Left = 248
    Top = 305
  end
  object qryLeadTypes: TFDQuery
    Connection = dmAccountManager.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM Lead_Types'
      'ORDER BY Name')
    Left = 496
    Top = 249
  end
  object qryLeadCategories: TFDQuery
    Connection = dmAccountManager.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT LC.TypeID'
      #9',LT.Name AS TypeName'
      #9',LC.CatID AS CategoryID'
      #9',LC.Name AS Category'
      'FROM Lead_Categories LC'
      #9'INNER JOIN Lead_Types LT ON LT.TypeID = LC.TypeID'
      'WHERE LT.Name = :TypeName'
      'ORDER BY LC.Name')
    Left = 528
    Top = 249
    ParamData = <
      item
        Name = 'TYPENAME'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryLeadSources: TFDQuery
    Connection = dmAccountManager.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      ' SELECT *'
      'FROM vLeadSources'
      'WHERE Category = :Category'
      'ORDER BY LeadSource')
    Left = 560
    Top = 249
    ParamData = <
      item
        Name = 'CATEGORY'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
  end
  object datContractor: TFDQuery
    BeforePost = datContractorBeforePost
    AfterPost = datContractorAfterPost
    OnNewRecord = datContractorNewRecord
    Connection = dmAccountManager.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM Contractor'
      'WHERE ID = :ContractorID')
    Left = 288
    Top = 65
    ParamData = <
      item
        Name = 'CONTRACTORID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryEmailWebSite: TFDQuery
    Connection = dmAccountManager.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @LICENSE VARCHAR(20) = :LicenseNumber'
      'SELECT TOP 1 ID, License, Email, WebSite, ReportDate '
      'FROM JobLeads.dbo.Permits '
      'WHERE License = @LICENSE'
      'ORDER BY ReportDate DESC'
      '')
    Left = 424
    Top = 105
    ParamData = <
      item
        Name = 'LICENSENUMBER'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
  end
  object InsChangelogOpenClosed: TFDCommand
    Connection = dmAccountManager.conMPCS
    CommandText.Strings = (
      'DECLARE @CONTRACTORID INT = :ContractorID'
      'DECLARE @OPENCLOSED VARCHAR(150) = :OpenClosed'
      'DECLARE @USERID VARCHAR(50) = :UserID'
      'DECLARE @OPENCLOSEDID INT '
      ''
      
        'SET @OPENCLOSEDID = (SELECT ID FROM ContractorOpenClosedReason W' +
        'HERE Status +'#39' - '#39'+ Description = @OPENCLOSED)'
      ''
      'INSERT INTO ChangeLog_OpenClosedReason VALUES'
      '      (@CONTRACTORID,'
      '      @OPENCLOSEDID,'
      '      '#39'Initial Entry'#39','
      '      @USERID,'
      '      GETDATE())')
    ParamData = <
      item
        Name = 'CONTRACTORID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'OPENCLOSED'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'USERID'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
    Left = 200
    Top = 121
  end
  object InsChangelogBusinessType: TFDCommand
    Connection = dmAccountManager.conMPCS
    CommandText.Strings = (
      'DECLARE @CONTRACTORID INT = :ContractorID'
      'DECLARE @BUSINESSTYPE VARCHAR(150) = :BusinessType'
      'DECLARE @USERID VARCHAR(50) = :UserID'
      'DECLARE @BUSINESSTYPEID INT '
      ''
      
        'SET @BUSINESSTYPEID = (SELECT ID FROM BusinessType WHERE Descrip' +
        'tion = @BUSINESSTYPE)'
      ''
      'INSERT INTO ChangeLog_BusinessType VALUES'
      '      (@CONTRACTORID,'
      '      @BUSINESSTYPEID,'
      '      '#39'Initial Entry'#39','
      '      @USERID,'
      '      GETDATE())')
    ParamData = <
      item
        Name = 'CONTRACTORID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'BUSINESSTYPE'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'USERID'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
    Left = 232
    Top = 121
  end
  object qryContractorName: TFDQuery
    Connection = dmAccountManager.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT DISTINCT Name '
      'FROM Contractor'
      'ORDER BY Name')
    Left = 144
    Top = 201
  end
  object qryJobs: TFDQuery
    Connection = dmAccountManager.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT'
      
        #9'CASE WHEN LEN(Part) = 0 THEN CAST(JobNum AS VARCHAR(10)) ELSE C' +
        'AST(JobNum AS VARCHAR(10))+'#39'-'#39'+Part END AS JobNumPart'
      'FROM PCJobData '
      'WHERE Finalized_Sales IS NOT NULL'
      'ORDER BY JobNum, Part')
    Left = 181
    Top = 201
  end
  object qryMasterlistExists: TFDQuery
    Connection = dmAccountManager.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT LicenseNo'
      #9',dbo.fnProperCase(BusinessName) AS BusinessName'
      #9',dbo.fnProperCase(MailingAddress) AS MailingAddress'
      #9',dbo.fnProperCase(City) AS City'
      #9',State'
      #9',ZipCode'
      #9',BusinessPhone'
      #9',[Classifications(s)]'
      
        #9',CAST(CASE WHEN CHARINDEX('#39'B'#39',[Classifications(s)]) > 0 THEN 1 ' +
        'ELSE 0 END AS BIT) AS BClassLicense'
      'FROM JobLeads.dbo.MasterLicenseData'
      'WHERE LicenseNo = :LicenseNumber')
    Left = 218
    Top = 201
    ParamData = <
      item
        Name = 'LICENSENUMBER'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryCSLB: TFDQuery
    Connection = dmAccountManager.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT Value'
      'FROM SystemValues'
      'WHERE Name = :Name')
    Left = 256
    Top = 201
    ParamData = <
      item
        Name = 'NAME'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryLeadsContacts: TFDQuery
    Connection = dmAccountManager.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT DISTINCT Name'
      'FROM Leads_Contacts '
      'WHERE Contact_Type  = '#39'Trade Partner'#39' AND CloseDate IS NULL')
    Left = 293
    Top = 201
  end
  object qryCity: TFDQuery
    Connection = dmAccountManager.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT City '
      'FROM Cities'
      'ORDER BY City')
    Left = 330
    Top = 201
  end
  object qryContractorExists: TFDQuery
    Connection = dmAccountManager.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT ID '
      'FROM Contractor '
      'WHERE LicenseNumber = :LicenseNumber')
    Left = 368
    Top = 201
    ParamData = <
      item
        Name = 'LICENSENUMBER'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
  end
  object updPermit: TFDCommand
    Connection = dmAccountManager.conMPCS
    CommandText.Strings = (
      'DECLARE @CONTRACTORID INT = :ContractorID'
      'DECLARE @PERMITID INT = :PermitID'
      'DECLARE @USERID VARCHAR(10) = :UserID'
      ''
      'UPDATE JobLeads.dbo.Permits'
      #9'SET ContractorID = @CONTRACTORID'
      #9',ContractorLinkedBy = @USERID'
      #9',ContractorLinkedDate = GETDATE()'
      #9',ContractorLinkedMethod = '#39'New Busines'#39
      'WHERE ID = @PERMITID'
      '')
    ParamData = <
      item
        Name = 'CONTRACTORID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PERMITID'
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
    Left = 664
    Top = 294
  end
end

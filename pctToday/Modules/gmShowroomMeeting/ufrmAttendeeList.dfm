object frmAttendeeList: TfrmAttendeeList
  Left = 0
  Top = 0
  Caption = 'Attendees'
  ClientHeight = 596
  ClientWidth = 979
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 13
  object pnlMain: TPanel
    Left = 0
    Top = 0
    Width = 979
    Height = 555
    Align = alClient
    TabOrder = 0
    object grdAttendeeList: TcxGrid
      Left = 1
      Top = 1
      Width = 977
      Height = 553
      Hint = 'Select Attendees then click OK'
      Align = alClient
      TabOrder = 0
      object tvAttendeeList: TcxGridDBTableView
        OnEditing = tvAttendeeListEditing
        DataController.DataSource = dsAttendeeList
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Deleting = False
        OptionsData.DeletingConfirmation = False
        OptionsData.Editing = False
        OptionsData.Inserting = False
        OptionsSelection.MultiSelect = True
        OptionsView.CellAutoHeight = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmJobContacts.styOdd
        object tvAttendeeListID: TcxGridDBColumn
          Caption = 'Contact ID'
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvAttendeeListContractorID: TcxGridDBColumn
          Caption = 'Contractor ID'
          DataBinding.FieldName = 'ContractorID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvAttendeeListVendorID: TcxGridDBColumn
          Caption = 'Vendor ID'
          DataBinding.FieldName = 'VendorID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvAttendeeListJobNumber: TcxGridDBColumn
          Caption = 'Job#'
          DataBinding.FieldName = 'JobNumber'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvAttendeeListName: TcxGridDBColumn
          DataBinding.FieldName = 'Name'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 119
        end
        object tvAttendeeListContact_Type: TcxGridDBColumn
          Caption = 'Contact Type'
          DataBinding.FieldName = 'Contact_Type'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 112
        end
        object tvAttendeeListTrade: TcxGridDBColumn
          DataBinding.FieldName = 'Trade'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 88
        end
        object tvAttendeeListCompany_Name: TcxGridDBColumn
          Caption = 'Company Name'
          DataBinding.FieldName = 'Company_Name'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 172
        end
        object tvAttendeeListSalutation: TcxGridDBColumn
          DataBinding.FieldName = 'Salutation'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 63
        end
        object tvAttendeeListFirst_Name: TcxGridDBColumn
          Caption = 'First Name'
          DataBinding.FieldName = 'First_Name'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 90
        end
        object tvAttendeeListLast_Name: TcxGridDBColumn
          Caption = 'Last Name'
          DataBinding.FieldName = 'Last_Name'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 94
        end
        object tvAttendeeListTitle: TcxGridDBColumn
          DataBinding.FieldName = 'Title'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 142
        end
        object tvAttendeeListCustomer_Type: TcxGridDBColumn
          Caption = 'Customer Type'
          DataBinding.FieldName = 'Customer_Type'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 90
        end
        object tvAttendeeListPhone: TcxGridDBColumn
          DataBinding.FieldName = 'Phone'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 90
        end
        object tvAttendeeListPhone_ext: TcxGridDBColumn
          Caption = 'Ext.'
          DataBinding.FieldName = 'Phone_ext'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 69
        end
        object tvAttendeeListCell: TcxGridDBColumn
          DataBinding.FieldName = 'Cell'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 90
        end
        object tvAttendeeListHomePhone: TcxGridDBColumn
          Caption = 'Home Phone'
          DataBinding.FieldName = 'HomePhone'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 90
        end
        object tvAttendeeListFax: TcxGridDBColumn
          DataBinding.FieldName = 'Fax'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 90
        end
        object tvAttendeeListEmail: TcxGridDBColumn
          DataBinding.FieldName = 'Email'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 232
        end
        object tvAttendeeListStreet_Number: TcxGridDBColumn
          Caption = 'Street#'
          DataBinding.FieldName = 'Street_Number'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 90
        end
        object tvAttendeeListStreet_Name: TcxGridDBColumn
          Caption = 'Street Name'
          DataBinding.FieldName = 'Street_Name'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 101
        end
        object tvAttendeeListAddress2: TcxGridDBColumn
          Caption = 'Address'
          DataBinding.FieldName = 'Address2'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 93
        end
        object tvAttendeeListCity: TcxGridDBColumn
          DataBinding.FieldName = 'City'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 92
        end
        object tvAttendeeListState: TcxGridDBColumn
          DataBinding.FieldName = 'State'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 43
        end
        object tvAttendeeListZip: TcxGridDBColumn
          DataBinding.FieldName = 'Zip'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 74
        end
        object tvAttendeeListLogin_Date: TcxGridDBColumn
          Caption = 'Login Date'
          DataBinding.FieldName = 'Login_Date'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 98
        end
        object tvAttendeeListLogin_By: TcxGridDBColumn
          Caption = 'Login By'
          DataBinding.FieldName = 'Login_By'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvAttendeeListStage: TcxGridDBColumn
          DataBinding.FieldName = 'Stage'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 146
        end
        object tvAttendeeListCloseBy: TcxGridDBColumn
          Caption = 'Close By'
          DataBinding.FieldName = 'CloseBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvAttendeeListCloseDate: TcxGridDBColumn
          Caption = 'Close Date'
          DataBinding.FieldName = 'CloseDate'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 66
        end
        object tvAttendeeListCloseMemo: TcxGridDBColumn
          Caption = 'Close Comments'
          DataBinding.FieldName = 'CloseMemo'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
      end
      object lvAttendeeList: TcxGridLevel
        GridView = tvAttendeeList
      end
    end
  end
  object pnlBottom: TPanel
    Left = 0
    Top = 555
    Width = 979
    Height = 41
    Align = alBottom
    TabOrder = 1
    DesignSize = (
      979
      41)
    object btnOK: TButton
      Left = 24
      Top = 8
      Width = 75
      Height = 25
      Caption = 'OK'
      TabOrder = 0
      OnClick = btnOKClick
    end
    object btnCancel: TButton
      Left = 874
      Top = 8
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = 'Cancel'
      TabOrder = 1
      OnClick = btnCancelClick
    end
  end
  object dsAttendeeList: TDataSource
    DataSet = qryAttendeeList
    Left = 128
    Top = 191
  end
  object UpdMeetinAttendees: TFDCommand
    Connection = dmShowroomMeeting.conMPCS
    CommandText.Strings = (
      'DECLARE @SHOWROOMMEETINGID INT = :ShowroomMeetingID'
      'DECLARE @FIRSTNAME VARCHAR(150) = :FirstName'
      'DECLARE @LASTNAME VARCHAR(150) = :LastName'
      'DECLARE @EMAIL VARCHAR(150) = :Email'
      'DECLARE @TELEPHONE VARCHAR(150) = :Telephone'
      'DECLARE @TITLE VARCHAR(150) = :Title'
      'DECLARE @CONTACTID INT = :ContactID'
      ''
      'INSERT INTO MeetingAttendees '
      
        #9'VALUES(@SHOWROOMMEETINGID, @FIRSTNAME, @LASTNAME, @EMAIL, @TELE' +
        'PHONE ,@TITLE, @CONTACTID) ')
    ParamData = <
      item
        Name = 'SHOWROOMMEETINGID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'FIRSTNAME'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'LASTNAME'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'EMAIL'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'TELEPHONE'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'TITLE'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CONTACTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    Left = 320
    Top = 72
  end
  object qryAttendeeList: TFDQuery
    Connection = dmShowroomMeeting.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @CONTRACTORID INT = :ContractorID'
      'DECLARE @ARCHITECTID INT = :ArchitectID'
      'DECLARE @DESIGNERID INT = :DesignerID'
      'DECLARE @JOBNUMBER INT = :JobNumber'
      'DECLARE @JOBID INT = :JobID'
      ''
      'DECLARE @CABINET BIT = :CabinetSpecialist'
      'DECLARE @APPLIANCE BIT = :ApplianceSpecialist'
      'DECLARE @SOLIDSURFACE BIT = :SolidSurfaceSpecialist'
      'DECLARE @FLOOR BIT = :FloorSpecialist'
      'DECLARE @DESIGN BIT = :DesignSpecialist'
      'DECLARE @WINDOW BIT = :WindowSpecialist'
      ''
      'SELECT '
      #9' LC.ID'
      #9',LC.ContractorID'
      #9',LC.VendorID'
      #9',LC.JobNumber'
      #9',LC.Contact_Type'
      #9',LC.Trade'
      #9',C.Name AS Company_Name'
      #9',LC.Name'
      #9',LC.Salutation'
      #9',LC.First_Name'
      #9',LC.Last_Name'
      #9',LC.Title'
      #9',LC.Phone'
      #9',LC.Phone_ext'
      #9',LC.Cell'
      #9',LC.HomePhone'
      #9',LC.Fax'
      #9',LC.Email'
      #9',LC.Street_Number'
      #9',LC.Street_Name'
      #9',LC.Address2'
      #9',LC.City'
      #9',LC.State'
      #9',LC.Zip'
      #9',LC.Login_Date'
      #9',LC.Login_By'
      #9',LC.Stage'
      #9',C.Customer_Type'
      #9',LC.CloseBy'
      #9',LC.CloseDate'
      #9',LC.CloseMemo'
      'FROM Leads_Contacts LC'
      #9'LEFT OUTER JOIN Contractor C ON C.ID = LC.ContractorID'
      
        'WHERE  (C.ID IN (@CONTRACTORID, @ARCHITECTID, @DESIGNERID) OR LC' +
        '.JobNumber = @JOBNUMBER OR LC.Job_Number = @JOBID)'
      ''
      'UNION ALL'
      ''
      'SELECT '
      #9' 1 AS ID'
      #9',NULL AS ContractorID'
      #9',NULL AS VendorID'
      #9',NULL AS JobNumber'
      #9','#39'Cab. Rep'#39' AS Contact_Type'
      #9',NULL AS Trade'
      #9','#39'Precision Cabinets'#39' AS Company_Name'
      #9',SR.Name'
      #9',NULL AS Salutation'
      #9',U.FirstName'
      #9',U.LastName'
      #9',NULL AS Title'
      #9',NULL AS Phone'
      #9',NULL AS Phone_ext'
      #9',NULL AS Cell'
      #9',NULL AS HomePhone'
      #9',NULL AS Fax'
      #9',U.eMail'
      #9',NULL AS Street_Number'
      #9',NULL AS Street_Name'
      #9',NULL AS Address2'
      #9',NULL AS City'
      #9',NULL AS State'
      #9',NULL AS Zip'
      #9',NULL AS Login_Date'
      #9',NULL AS Login_By'
      #9',NULL AS Stage'
      #9',NULL AS Customer_Type'
      #9',NULL AS CloseBy'
      #9',NULL AS CloseDate'
      #9',NULL AS CloseMemo'
      'FROM SalesReps SR'
      #9'LEFT OUTER JOIN gasBinder.dbo.Users U ON U.UserID = SR.UserID'
      'WHERE SR.Active = 1 AND SR.IsCab = @CABINET'
      ''
      'UNION ALL'
      ''
      'SELECT '
      #9' 1 AS ID'
      #9',NULL AS ContractorID'
      #9',NULL AS VendorID'
      #9',NULL AS JobNumber'
      #9','#39'App. Rep'#39' AS Contact_Type'
      #9',NULL AS Trade'
      #9','#39'Precision Cabinets'#39' AS Company_Name'
      #9',SR.Name'
      #9',NULL AS Salutation'
      #9',U.FirstName'
      #9',U.LastName'
      #9',NULL AS Title'
      #9',NULL AS Phone'
      #9',NULL AS Phone_ext'
      #9',NULL AS Cell'
      #9',NULL AS HomePhone'
      #9',NULL AS Fax'
      #9',U.eMail'
      #9',NULL AS Street_Number'
      #9',NULL AS Street_Name'
      #9',NULL AS Address2'
      #9',NULL AS City'
      #9',NULL AS State'
      #9',NULL AS Zip'
      #9',NULL AS Login_Date'
      #9',NULL AS Login_By'
      #9',NULL AS Stage'
      #9',NULL AS Customer_Type'
      #9',NULL AS CloseBy'
      #9',NULL AS CloseDate'
      #9',NULL AS CloseMemo'
      'FROM SalesReps SR'
      #9'LEFT OUTER JOIN gasBinder.dbo.Users U ON U.UserID = SR.UserID'
      'WHERE SR.Active = 1 AND SR.IsApp = @APPLIANCE'
      ''
      'UNION ALL'
      ''
      'SELECT '
      #9' 1 AS ID'
      #9',NULL AS ContractorID'
      #9',NULL AS VendorID'
      #9',NULL AS JobNumber'
      #9','#39'SS. Rep'#39' AS Contact_Type'
      #9',NULL AS Trade'
      #9','#39'Precision Cabinets'#39' AS Company_Name'
      #9',SR.Name'
      #9',NULL AS Salutation'
      #9',U.FirstName'
      #9',U.LastName'
      #9',NULL AS Title'
      #9',NULL AS Phone'
      #9',NULL AS Phone_ext'
      #9',NULL AS Cell'
      #9',NULL AS HomePhone'
      #9',NULL AS Fax'
      #9',U.eMail'
      #9',NULL AS Street_Number'
      #9',NULL AS Street_Name'
      #9',NULL AS Address2'
      #9',NULL AS City'
      #9',NULL AS State'
      #9',NULL AS Zip'
      #9',NULL AS Login_Date'
      #9',NULL AS Login_By'
      #9',NULL AS Stage'
      #9',NULL AS Customer_Type'
      #9',NULL AS CloseBy'
      #9',NULL AS CloseDate'
      #9',NULL AS CloseMemo'
      'FROM SalesReps SR'
      #9'LEFT OUTER JOIN gasBinder.dbo.Users U ON U.UserID = SR.UserID'
      'WHERE SR.Active = 1 AND SR.IsSS = @SOLIDSURFACE'
      'UNION ALL'
      ''
      'SELECT '
      #9' 1 AS ID'
      #9',NULL AS ContractorID'
      #9',NULL AS VendorID'
      #9',NULL AS JobNumber'
      #9','#39'FL. Rep'#39' AS Contact_Type'
      #9',NULL AS Trade'
      #9','#39'Precision Cabinets'#39' AS Company_Name'
      #9',SR.Name'
      #9',NULL AS Salutation'
      #9',U.FirstName'
      #9',U.LastName'
      #9',NULL AS Title'
      #9',NULL AS Phone'
      #9',NULL AS Phone_ext'
      #9',NULL AS Cell'
      #9',NULL AS HomePhone'
      #9',NULL AS Fax'
      #9',U.eMail'
      #9',NULL AS Street_Number'
      #9',NULL AS Street_Name'
      #9',NULL AS Address2'
      #9',NULL AS City'
      #9',NULL AS State'
      #9',NULL AS Zip'
      #9',NULL AS Login_Date'
      #9',NULL AS Login_By'
      #9',NULL AS Stage'
      #9',NULL AS Customer_Type'
      #9',NULL AS CloseBy'
      #9',NULL AS CloseDate'
      #9',NULL AS CloseMemo'
      'FROM SalesReps SR'
      #9'LEFT OUTER JOIN gasBinder.dbo.Users U ON U.UserID = SR.UserID'
      'WHERE SR.Active = 1 AND SR.IsFL = @FLOOR'
      'UNION ALL'
      ''
      'SELECT '
      #9' 1 AS ID'
      #9',NULL AS ContractorID'
      #9',NULL AS VendorID'
      #9',NULL AS JobNumber'
      #9','#39'DS. Rep'#39' AS Contact_Type'
      #9',NULL AS Trade'
      #9','#39'Precision Cabinets'#39' AS Company_Name'
      #9',SR.Name'
      #9',NULL AS Salutation'
      #9',U.FirstName'
      #9',U.LastName'
      #9',NULL AS Title'
      #9',NULL AS Phone'
      #9',NULL AS Phone_ext'
      #9',NULL AS Cell'
      #9',NULL AS HomePhone'
      #9',NULL AS Fax'
      #9',U.eMail'
      #9',NULL AS Street_Number'
      #9',NULL AS Street_Name'
      #9',NULL AS Address2'
      #9',NULL AS City'
      #9',NULL AS State'
      #9',NULL AS Zip'
      #9',NULL AS Login_Date'
      #9',NULL AS Login_By'
      #9',NULL AS Stage'
      #9',NULL AS Customer_Type'
      #9',NULL AS CloseBy'
      #9',NULL AS CloseDate'
      #9',NULL AS CloseMemo'
      'FROM SalesReps SR'
      #9'LEFT OUTER JOIN gasBinder.dbo.Users U ON U.UserID = SR.UserID'
      'WHERE SR.Active = 1 AND SR.IsDS = @DESIGN '
      'UNION ALL'
      ''
      'SELECT '
      #9' 1 AS ID'
      #9',NULL AS ContractorID'
      #9',NULL AS VendorID'
      #9',NULL AS JobNumber'
      #9','#39'WC. Rep'#39' AS Contact_Type'
      #9',NULL AS Trade'
      #9','#39'Precision Cabinets'#39' AS Company_Name'
      #9',SR.Name'
      #9',NULL AS Salutation'
      #9',U.FirstName'
      #9',U.LastName'
      #9',NULL AS Title'
      #9',NULL AS Phone'
      #9',NULL AS Phone_ext'
      #9',NULL AS Cell'
      #9',NULL AS HomePhone'
      #9',NULL AS Fax'
      #9',U.eMail'
      #9',NULL AS Street_Number'
      #9',NULL AS Street_Name'
      #9',NULL AS Address2'
      #9',NULL AS City'
      #9',NULL AS State'
      #9',NULL AS Zip'
      #9',NULL AS Login_Date'
      #9',NULL AS Login_By'
      #9',NULL AS Stage'
      #9',NULL AS Customer_Type'
      #9',NULL AS CloseBy'
      #9',NULL AS CloseDate'
      #9',NULL AS CloseMemo'
      'FROM SalesReps SR'
      #9'LEFT OUTER JOIN gasBinder.dbo.Users U ON U.UserID = SR.UserID'
      'WHERE SR.Active = 1 AND SR.IsWC = @WINDOW'
      '')
    Left = 136
    Top = 120
    ParamData = <
      item
        Name = 'CONTRACTORID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ARCHITECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DESIGNERID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'JOBNUMBER'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CABINETSPECIALIST'
        DataType = ftBoolean
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'APPLIANCESPECIALIST'
        DataType = ftBoolean
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'SOLIDSURFACESPECIALIST'
        DataType = ftBoolean
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'FLOORSPECIALIST'
        DataType = ftBoolean
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DESIGNSPECIALIST'
        DataType = ftBoolean
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'WINDOWSPECIALIST'
        DataType = ftBoolean
        ParamType = ptInput
        Value = Null
      end>
  end
end

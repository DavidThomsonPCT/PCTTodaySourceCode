object frmPCTPMList: TfrmPCTPMList
  Left = 0
  Top = 0
  Caption = 'Department Employee Pick from List'
  ClientHeight = 593
  ClientWidth = 722
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnShow = FormShow
  TextHeight = 15
  object ToolBar1: TToolBar
    Left = 0
    Top = 0
    Width = 722
    Height = 39
    ButtonHeight = 39
    ButtonWidth = 39
    Caption = 'ToolBar1'
    Color = clBtnFace
    DrawingStyle = dsGradient
    Images = dmProdSchedule.imgList
    ParentColor = False
    TabOrder = 0
    object btnPost: TToolButton
      Left = 0
      Top = 0
      Action = acSave
    end
    object btnCancel: TToolButton
      Left = 39
      Top = 0
      Action = acCancel
    end
    object ToolButton1: TToolButton
      Left = 78
      Top = 0
      Width = 8
      Caption = 'ToolButton1'
      ImageIndex = 13
      Style = tbsSeparator
    end
    object btnNew: TToolButton
      Left = 86
      Top = 0
      Action = acNew
    end
  end
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 39
    Width = 722
    Height = 554
    Align = alClient
    Buttons = []
    Caption = 'Department Employee Pick from List'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    ExplicitHeight = 393
    object grdProjectUsers: TcxGrid
      Left = 1
      Top = 24
      Width = 714
      Height = 523
      Align = alClient
      TabOrder = 0
      ExplicitHeight = 362
      object tvProjectUsers: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnEditing = tvProjectUsersEditing
        DataController.DataSource = dsProjectUsers
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'EmployeeID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvProjectUsersFirstName
          end>
        DataController.Summary.SummaryGroups = <>
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmProdSchedule.styOddRow
        object tvProjectUsersUserID: TcxGridDBColumn
          DataBinding.FieldName = 'UserID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 90
        end
        object tvProjectUsersEmployeeID: TcxGridDBColumn
          Caption = 'Employee ID'
          DataBinding.FieldName = 'EmployeeID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Properties.ReadOnly = True
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 66
        end
        object tvProjectUsersFirstName: TcxGridDBColumn
          Caption = 'Displayed Name'
          DataBinding.FieldName = 'PreferredName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 166
        end
        object tvProjectUsersFullName: TcxGridDBColumn
          Caption = 'Full Name'
          DataBinding.FieldName = 'FullName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 139
        end
        object tvProjectUsersDepartment: TcxGridDBColumn
          DataBinding.FieldName = 'Department'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvProjectUsersJobTitle: TcxGridDBColumn
          DataBinding.FieldName = 'JobTitle'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 125
        end
        object tvProjectUsersAllowPCTPM: TcxGridDBColumn
          Caption = 'Active'
          DataBinding.FieldName = 'AllowPCTPM'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Items = <
            item
              Description = 'Yes'
              ImageIndex = 0
              Value = True
            end
            item
              Description = 'No'
              Value = False
            end>
          Visible = False
          HeaderAlignmentHorz = taCenter
          VisibleForCustomization = False
          Width = 63
        end
        object tvProjectUsersEmployeeStatus: TcxGridDBColumn
          Caption = 'Employee Status'
          DataBinding.FieldName = 'EmployeeStatus'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 87
        end
        object tvProjectUsersBidandMerchPM: TcxGridDBColumn
          Caption = 'Bid & Merch PM'
          DataBinding.FieldName = 'cBidandMerchPM'
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.Alignment = taCenter
          Properties.NullStyle = nssUnchecked
          Properties.ReadOnly = False
          HeaderAlignmentHorz = taCenter
          Width = 120
        end
        object tvProjectUsersOrderProcessingPM: TcxGridDBColumn
          Caption = 'Order Processing PM'
          DataBinding.FieldName = 'cOrderProcessingPM'
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.Alignment = taCenter
          Properties.NullStyle = nssUnchecked
          Properties.ReadOnly = False
          HeaderAlignmentHorz = taCenter
          Width = 120
        end
        object tvProjectUsersPCTDesigner: TcxGridDBColumn
          Caption = 'PCT Designer'
          DataBinding.FieldName = 'cPCTDesigner'
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.Alignment = taCenter
          Properties.NullStyle = nssUnchecked
          Properties.ReadOnly = False
          HeaderAlignmentHorz = taCenter
          Width = 120
        end
      end
      object lvProjectUsers: TcxGridLevel
        GridView = tvProjectUsers
      end
    end
  end
  object ActionList1: TActionList
    Images = dmProdSchedule.imgList
    OnUpdate = ActionList1Update
    Left = 32
    Top = 96
    object acSave: TAction
      Caption = 'Save'
      Hint = 'Save Changes'
      ImageIndex = 11
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Caption = 'Cancel'
      Hint = 'Cancel Updates'
      ImageIndex = 12
      OnExecute = acCancelExecute
    end
    object acNew: TAction
      Caption = 'New'
      Hint = 'Add PCT PM'
      ImageIndex = 22
      OnExecute = acNewExecute
    end
  end
  object qryProjectUsers: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9'EL.PCTUserID As UserID'#13#10#9',EL.ID AS EmployeeID'#13#10#9',EL.Pr' +
      'eferredFirstName AS PreferredName'#13#10#9',ISNULL(EL.PreferredFirstNam' +
      'e, EL.FirstName) AS FirstName'#13#10#9',EL.FullName'#13#10#9',EL.Department'#13#10#9 +
      ',EL.JobTitle'#13#10#9',ISNULL(U.ProductionBidandMerch,0) AS BidandMerch' +
      'PM'#13#10#9',ISNULL(U.ProductionOP,0) AS OrderProcessingPM'#13#10#9',ISNULL(U.' +
      'ProductionDES,0) AS PCTDesigner'#13#10#9',EL.EmployeeStatus'#13#10'FROM gasBi' +
      'nder.dbo.Users U'#13#10#9'INNER JOIN HR.dbo.vEmployeeList EL ON  EL.PCT' +
      'UserID = U.UserID'#13#10'WHERE EL.ID IN (SELECT EmployeeID FROM DesEng' +
      'DeptEmployees WHERE DepartmentID = 11)'#13#10'ORDER BY EL.PCTUserID'#13#10
    Parameters = <>
    Left = 120
    Top = 101
  end
  object dsProjectUsers: TDataSource
    DataSet = cdsProjectUsers
    Left = 120
    Top = 197
  end
  object dspProjectUsers: TDataSetProvider
    DataSet = qryProjectUsers
    UpdateMode = upWhereKeyOnly
    Left = 120
    Top = 133
  end
  object cdsProjectUsers: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspProjectUsers'
    AfterPost = cdsProjectUsersAfterPost
    Left = 120
    Top = 165
    object cdsProjectUsersUserID: TStringField
      FieldName = 'UserID'
      Size = 50
    end
    object cdsProjectUsersEmployeeID: TIntegerField
      FieldName = 'EmployeeID'
    end
    object cdsProjectUsersFirstName: TStringField
      FieldName = 'FirstName'
      Size = 50
    end
    object cdsProjectUsersFullName: TStringField
      FieldName = 'FullName'
      ReadOnly = True
      Size = 101
    end
    object cdsProjectUsersDepartment: TStringField
      FieldName = 'Department'
      ReadOnly = True
      Size = 150
    end
    object cdsProjectUsersJobTitle: TStringField
      FieldName = 'JobTitle'
      ReadOnly = True
      Size = 150
    end
    object cdsProjectUsersBidandMerchPM: TBooleanField
      FieldName = 'BidandMerchPM'
      ReadOnly = True
    end
    object cdsProjectUserscBidandMerchPM: TBooleanField
      FieldKind = fkInternalCalc
      FieldName = 'cBidandMerchPM'
    end
    object cdsProjectUsersOrderProcessingPM: TBooleanField
      FieldName = 'OrderProcessingPM'
      ReadOnly = True
    end
    object cdsProjectUserscOrderProcessingPM: TBooleanField
      FieldKind = fkInternalCalc
      FieldName = 'cOrderProcessingPM'
    end
    object cdsProjectUsersPCTDesigner: TBooleanField
      FieldName = 'PCTDesigner'
      ReadOnly = True
    end
    object cdsProjectUsersEmployeeStatus: TStringField
      FieldName = 'EmployeeStatus'
      ReadOnly = True
      Size = 150
    end
    object cdsProjectUserscPCTDesigner: TBooleanField
      FieldKind = fkInternalCalc
      FieldName = 'cPCTDesigner'
    end
    object cdsProjectUsersPreferredName: TStringField
      FieldName = 'PreferredName'
      Size = 50
    end
  end
  object updUsers: TADOCommand
    CommandText = 
      'DECLARE @USERID VARCHAR(50) = :UserID'#13#10'DECLARE @PRODUCTIONBIDAND' +
      'MERCH BIT = :ProductionBidandMerch'#13#10'DECLARE @PRODUCTIONOP BIT = ' +
      ':ProductionOP'#13#10'DECLARE @PRODUCTIONDES BIT = :ProductionDES'#13#10'DECL' +
      'ARE @DISPLAYNAME VARCHAR(50) = :DisplayName'#13#10'DECLARE @EMPLOYEEID' +
      ' INT = :EmployeeID'#13#10#13#10'UPDATE gasBinder.dbo.Users'#13#10#9'SET Productio' +
      'nBidandMerch = @PRODUCTIONBIDANDMERCH'#13#10#9#9',ProductionOP = @PRODUC' +
      'TIONOP'#13#10#9#9',ProductionDES = @PRODUCTIONDES'#13#10'WHERE UserID = @USERI' +
      'D'#13#10#13#10'UPDATE HR.dbo.Employees SET PreferredFirstName = @DISPLAYNA' +
      'ME '#13#10'WHERE HR.dbo.Employees.ID = @EMPLOYEEID AND ISNULL(Preferre' +
      'dFirstName,'#39#39') <> ISNULL(@DISPLAYNAME,'#39#39')'#13#10#13#10
    Connection = dmProdSchedule.ConnCompetitors
    Parameters = <
      item
        Name = 'UserID'
        DataType = ftString
        Size = -1
        Value = Null
      end
      item
        Name = 'ProductionBidandMerch'
        DataType = ftBoolean
        Size = -1
        Value = Null
      end
      item
        Name = 'ProductionOP'
        DataType = ftBoolean
        Size = -1
        Value = Null
      end
      item
        Name = 'ProductionDES'
        DataType = ftBoolean
        Size = -1
        Value = Null
      end
      item
        Name = 'DisplayName'
        DataType = ftString
        Size = -1
        Value = Null
      end
      item
        Name = 'EmployeeID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end>
    Left = 248
    Top = 151
  end
end

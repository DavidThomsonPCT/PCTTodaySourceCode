object frmFindAD: TfrmFindAD
  Left = 392
  Top = 253
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'Active Directory'
  ClientHeight = 605
  ClientWidth = 1131
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  Scaled = False
  OnClose = FormClose
  PixelsPerInch = 96
  TextHeight = 16
  object pnlButton: TPanel
    Left = 0
    Top = 564
    Width = 1131
    Height = 41
    Align = alBottom
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 1
    DesignSize = (
      1131
      41)
    object btnOk: TButton
      Left = 940
      Top = 6
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = 'Ok'
      Default = True
      ModalResult = 1
      TabOrder = 0
      OnClick = btnOkClick
    end
    object btnCancel: TButton
      Left = 1036
      Top = 6
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Cancel = True
      Caption = 'Cancel'
      ModalResult = 2
      TabOrder = 1
    end
  end
  object pnlBody: TPanel
    Left = 0
    Top = 0
    Width = 1131
    Height = 564
    Align = alClient
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    object Label2: TLabel
      Left = 23
      Top = 11
      Width = 34
      Height = 13
      Caption = 'Search'
    end
    object grd: TcxGrid
      Left = 1
      Top = 40
      Width = 1129
      Height = 523
      Align = alBottom
      TabOrder = 0
      object tv: TcxGridDBTableView
        OnDblClick = tvDblClick
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = dsAD
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            FieldName = 'MTO'
          end>
        DataController.Summary.SummaryGroups = <>
        OptionsBehavior.CellHints = True
        OptionsData.Deleting = False
        OptionsData.Editing = False
        OptionsData.Inserting = False
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = styOdd
        Styles.Header = styHeader
        object tvUserID: TcxGridDBColumn
          DataBinding.FieldName = 'UserID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 119
        end
        object tvFirstName: TcxGridDBColumn
          Caption = 'First Name'
          DataBinding.FieldName = 'FirstName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvLastName: TcxGridDBColumn
          Caption = 'Last Name'
          DataBinding.FieldName = 'LastName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 81
        end
        object tvdisplayName: TcxGridDBColumn
          Caption = 'Full Name'
          DataBinding.FieldName = 'displayName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 128
        end
        object tvEmail: TcxGridDBColumn
          DataBinding.FieldName = 'Email'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 218
        end
        object tvdepartment: TcxGridDBColumn
          Caption = 'Dept'
          DataBinding.FieldName = 'department'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 159
        end
        object tvDeptID: TcxGridDBColumn
          DataBinding.FieldName = 'DeptID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 60
        end
        object tvtitle: TcxGridDBColumn
          Caption = 'Position/Title'
          DataBinding.FieldName = 'title'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 270
        end
        object tvtelephoneNumber: TcxGridDBColumn
          Caption = 'Phone'
          DataBinding.FieldName = 'telephoneNumber'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
      end
      object lv: TcxGridLevel
        GridView = tv
      end
    end
    object edtAD: TEdit
      Left = 63
      Top = 8
      Width = 185
      Height = 21
      TabOrder = 1
      OnChange = edtADChange
      OnEnter = edtADEnter
      OnExit = edtADExit
    end
  end
  object qryAD: TADODataSet
    Connection = dmGASBinder.dbGASBinder
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @SEARCH VARCHAR(20) = :SEARCH'#13#10'SET @SEARCH = '#39'%'#39'+@SEARCH' +
      '+'#39'%'#39#13#10#13#10'SELECT '#13#10#9'givenName+LEFT(sn,1) AS UserID'#13#10#9',givenName AS' +
      ' FirstName'#13#10#9',sn AS LastName'#13#10#9',mail As Email'#13#10#9',department'#13#10#9',U' +
      'D.DeptID'#13#10#9',title'#13#10#9',displayName'#13#10#9',userPrincipalName'#13#10#9',telepho' +
      'neNumber'#13#10'FROM OpenQuery ('#13#10#9'ADSI,'#13#10#9#9#39'SELECT givenName,sn,displ' +
      'ayName,mail,userPrincipalName,title,department,telephoneNumber'#13#10 +
      #9#9#9'FROM '#39#39'LDAP://pctinternal.net/DC=pctinternal,DC=net'#39#39#13#10#9#9#9'WHE' +
      'RE objectClass = '#39#39'User'#39#39' AND '#39#39'userAccountControl:1.2.840.11355' +
      '6.1.4.803:'#39#39'<>2'#13#10#9#9#39') AD'#13#10'LEFT OUTER JOIN (SELECT DeptID,[Name] ' +
      'FROM gasBinder.dbo.UserDepts) UD ON UD.[Name] = AD.department'#13#10'W' +
      'HERE mail IS NOT NULL --AND userAccountControl <>  512'#13#10#9'AND dis' +
      'playName LIKE @SEARCH'#13#10'ORDER BY mail'
    Parameters = <
      item
        Name = 'SEARCH'
        DataType = ftString
        Size = 5
        Value = 'a'
      end>
    Left = 208
    Top = 248
  end
  object dsAD: TDataSource
    DataSet = qryAD
    Left = 208
    Top = 304
  end
  object cxStyleRepository1: TcxStyleRepository
    Left = 96
    Top = 88
    PixelsPerInch = 96
    object styHeader: TcxStyle
      AssignedValues = [svFont]
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
    end
    object styOdd: TcxStyle
      AssignedValues = [svColor, svFont]
      Color = clInfoBk
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
    end
  end
end

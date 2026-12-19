object frmFindEmployee: TfrmFindEmployee
  Left = 0
  Top = 0
  Caption = 'Find Employee'
  ClientHeight = 303
  ClientWidth = 1007
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 13
  object pnlEmployees: TJvCaptionPanel
    Left = 0
    Top = 0
    Width = 1007
    Height = 303
    Align = alClient
    Buttons = []
    Caption = 'Employees'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    ExplicitWidth = 887
    ExplicitHeight = 302
    object grdFind: TcxGrid
      Left = 1
      Top = 59
      Width = 999
      Height = 237
      Align = alClient
      TabOrder = 0
      ExplicitWidth = 879
      ExplicitHeight = 236
      object tvFind: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = dsEmployees
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        Styles.ContentOdd = dmTimeCards.styOddRow
        object tvFindEmployeeID: TcxGridDBColumn
          Caption = 'Badge #'
          DataBinding.FieldName = 'BadgeNumber'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvFindLegalFirstName: TcxGridDBColumn
          Caption = 'First Name'
          DataBinding.FieldName = 'FirstName'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 109
        end
        object tvFindContactName: TcxGridDBColumn
          Caption = 'Preferred First Name'
          DataBinding.FieldName = 'PreferredFirstName'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 112
        end
        object tvFindLegalLastName: TcxGridDBColumn
          Caption = 'Last Name'
          DataBinding.FieldName = 'LastName'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 129
        end
        object tvFindFullName: TcxGridDBColumn
          Caption = 'Full Name'
          DataBinding.FieldName = 'FullName'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 155
        end
        object tvFindJobTitle: TcxGridDBColumn
          Caption = 'Job Title'
          DataBinding.FieldName = 'JobTitle'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 110
        end
        object tvFindMainDept: TcxGridDBColumn
          Caption = 'Main Department'
          DataBinding.FieldName = 'MainDepartment'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 108
        end
        object tvFindSubDept: TcxGridDBColumn
          DataBinding.FieldName = 'Department'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 101
        end
        object tvFindTermDate: TcxGridDBColumn
          Caption = 'Term. Date'
          DataBinding.FieldName = 'TerminationDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 76
        end
      end
      object lvFind: TcxGridLevel
        GridView = tvFind
      end
    end
    object pnlSearch: TPanel
      Left = 1
      Top = 24
      Width = 999
      Height = 35
      Align = alTop
      BevelOuter = bvNone
      TabOrder = 1
      ExplicitWidth = 879
      object Label1: TLabel
        Left = 24
        Top = 6
        Width = 31
        Height = 13
        Caption = 'Name:'
      end
      object edtSearch: TEdit
        Left = 61
        Top = 3
        Width = 148
        Height = 21
        TabOrder = 0
        OnChange = edtSearchChange
      end
    end
  end
  object qryEmployees: TADODataSet
    Connection = dmTimeCards.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @FIND VARCHAR(50) = :Find'#13#10#13#10'SET @FIND = '#39'%'#39'+@FIND+'#39'%'#39#13#10 +
      'SELECT '#13#10#9'BadgeNumber'#13#10#9',FirstName'#13#10#9',PreferredFirstName'#13#10#9',Last' +
      'Name'#13#10#9',FullName'#13#10#9',JobTitle'#13#10#9',MainDepartment'#13#10#9',Department'#13#10#9',' +
      'TerminationDate'#13#10'FROM HR.dbo.vEmployeeList'#13#10'WHERE FirstName LIKE' +
      ' @FIND'#13#10#9'OR LastName LIKE @FIND'#13#10#9'OR FullName LIKE @FIND'
    Parameters = <
      item
        Name = 'Find'
        DataType = ftString
        Size = 5
        Value = 'ramos'
      end>
    Left = 224
    Top = 168
  end
  object dsEmployees: TDataSource
    DataSet = qryEmployees
    Left = 224
    Top = 216
  end
end

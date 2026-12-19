object frmFindContractor: TfrmFindContractor
  Left = 392
  Top = 253
  BorderIcons = []
  BorderStyle = bsSingle
  Caption = 'Find Contractor'
  ClientHeight = 382
  ClientWidth = 673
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
    Top = 341
    Width = 673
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
      673
      41)
    object btnOk: TButton
      Left = 482
      Top = 6
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = 'Ok'
      Default = True
      Enabled = False
      ModalResult = 1
      TabOrder = 0
      OnClick = btnOkClick
    end
    object btnCancel: TButton
      Left = 578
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
    Width = 673
    Height = 341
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
      Top = 38
      Width = 671
      Height = 302
      Align = alBottom
      TabOrder = 0
      object tv: TcxGridDBTableView
        OnDblClick = tvDblClick
        Navigator.Buttons.CustomButtons = <>
        DataController.DataSource = dsContractor
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            FieldName = 'Name'
            Column = tvName
          end>
        DataController.Summary.SummaryGroups = <>
        OptionsBehavior.CellHints = True
        OptionsData.Deleting = False
        OptionsData.Editing = False
        OptionsData.Inserting = False
        OptionsView.ColumnAutoWidth = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        Styles.ContentOdd = styOdd
        Styles.Header = styBold
        object tvName: TcxGridDBColumn
          Caption = 'Contractor Name'
          DataBinding.FieldName = 'Name'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.Header = styBold
          Width = 187
        end
        object tvStreet_Number: TcxGridDBColumn
          Caption = 'Street #'
          DataBinding.FieldName = 'Street_Number'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.Header = styBold
          Width = 65
        end
        object tvStreet_Name: TcxGridDBColumn
          Caption = 'Street'
          DataBinding.FieldName = 'Street_Name'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.Header = styBold
          Width = 147
        end
        object tvCity: TcxGridDBColumn
          DataBinding.FieldName = 'City'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.Header = styBold
          Width = 92
        end
        object tvZip: TcxGridDBColumn
          DataBinding.FieldName = 'Zip'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.Header = styBold
          Width = 60
        end
        object tvLicenseNumber: TcxGridDBColumn
          DataBinding.FieldName = 'LicenseNumber'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.Header = styBold
          Width = 118
        end
      end
      object lv: TcxGridLevel
        GridView = tv
      end
    end
    object edtName: TEdit
      Left = 72
      Top = 8
      Width = 185
      Height = 21
      TabOrder = 1
      Text = 'edtName'
      OnEnter = edtNameEnter
      OnExit = edtNameExit
      OnKeyDown = edtNameKeyDown
    end
  end
  object qryContractor: TADODataSet
    ConnectionString = 
      'Provider=SQLOLEDB.1;Integrated Security=SSPI;Persist Security In' +
      'fo=False;Initial Catalog=mpcs;Data Source=PCT-SQLPROD'
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @SEARCH VARCHAR(20) =  :SEARCH'#13#10'SET @SEARCH = '#39'%'#39'+@SEARC' +
      'H+'#39'%'#39#13#10#13#10'SELECT '#13#10#9' ID'#13#10#9',Name'#13#10#9',Street_Number'#13#10#9',Street_Name'#13#10 +
      #9',City'#13#10#9',Zip'#13#10#9',LicenseNumber'#13#10'FROM Contractor'#13#10'WHERE '#13#10#9'Name L' +
      'IKE @SEARCH'
    Parameters = <
      item
        Name = 'SEARCH'
        DataType = ftString
        Size = 5
        Value = 'tol'
      end>
    Left = 192
    Top = 128
  end
  object dsContractor: TDataSource
    DataSet = qryContractor
    Left = 192
    Top = 192
  end
  object cxStyleRepository1: TcxStyleRepository
    Left = 40
    Top = 24
    PixelsPerInch = 96
    object styBold: TcxStyle
      AssignedValues = [svFont]
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
    end
    object styOdd: TcxStyle
      AssignedValues = [svColor]
      Color = clInfoBk
    end
  end
end

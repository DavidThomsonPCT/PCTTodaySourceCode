object frmPermitClosed: TfrmPermitClosed
  Left = 0
  Top = 0
  Caption = 'Permit Job# / Closed'
  ClientHeight = 281
  ClientWidth = 398
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object ToolBar1: TToolBar
    Left = 0
    Top = 0
    Width = 398
    Height = 39
    ButtonHeight = 38
    ButtonWidth = 39
    Caption = 'ToolBar1'
    DrawingStyle = dsGradient
    Images = dmLeads.imgLstNavButtons
    ParentShowHint = False
    ShowHint = True
    TabOrder = 0
    ExplicitWidth = 335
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
  end
  object pnlClosed: TPanel
    Left = 0
    Top = 39
    Width = 398
    Height = 242
    Align = alClient
    TabOrder = 1
    ExplicitTop = 97
    ExplicitWidth = 335
    ExplicitHeight = 302
    object Label3: TLabel
      Left = 42
      Top = 24
      Width = 29
      Height = 13
      Caption = 'Job#:'
    end
    object lbJobNumPart: TLabel
      Left = 80
      Top = 24
      Width = 35
      Height = 13
      Caption = '00000'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object btnAssignJobNum: TButton
      Left = 140
      Top = 19
      Width = 75
      Height = 25
      Caption = 'Assign Job#'
      TabOrder = 0
      OnClick = btnAssignJobNumClick
    end
    object GroupBox1: TGroupBox
      Left = 5
      Top = 50
      Width = 377
      Height = 167
      Caption = 'Closed '
      TabOrder = 1
      object Label1: TLabel
        Left = 249
        Top = 24
        Width = 27
        Height = 13
        Caption = 'Date:'
      end
      object Label4: TLabel
        Left = 26
        Top = 24
        Width = 40
        Height = 13
        Caption = 'Reason:'
      end
      object Label2: TLabel
        Left = 12
        Top = 56
        Width = 54
        Height = 13
        Caption = 'Comments:'
      end
      object edtClosedDate: TcxDBDateEdit
        Left = 282
        Top = 21
        DataBinding.DataField = 'ClosedDate'
        DataBinding.DataSource = dsPermit
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = []
        Properties.ReadOnly = True
        Properties.SaveTime = False
        Properties.ShowTime = False
        Style.Color = clBtnShadow
        TabOrder = 0
        Width = 81
      end
      object edtClosedReason: TcxDBLookupComboBox
        Left = 72
        Top = 21
        DataBinding.DataField = 'ClosedReasonID'
        DataBinding.DataSource = dsPermit
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'PermitClosedReasonID'
        Properties.ListColumns = <
          item
            FieldName = 'Description'
          end>
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsPermitClosedReason
        TabOrder = 1
        OnEnter = edtClosedReasonEnter
        Width = 145
      end
      object mClosedComments: TcxDBMemo
        Left = 72
        Top = 53
        DataBinding.DataField = 'ClosedComments'
        DataBinding.DataSource = dsPermit
        TabOrder = 2
        Height = 104
        Width = 291
      end
    end
  end
  object alDB: TActionList
    Images = dmLeads.imgLstNavButtons
    OnUpdate = alDBUpdate
    Left = 112
    Top = 8
    object acSave: TAction
      Category = 'DBAction'
      Caption = '&Save'
      Hint = 'Save all changes made'
      ImageIndex = 19
      ShortCut = 16467
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Category = 'DBAction'
      Caption = '&Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 18
      ShortCut = 16474
      OnExecute = acCancelExecute
    end
  end
  object datPermit: TADODataSet
    Connection = dmLeads.ConnPermits
    CursorType = ctStatic
    CommandText = 
      'SELECT ID, ClosedDate, ClosedReasonID, ClosedComments, LinkedJob' +
      'ID, ContractorID'#13#10'FROM Permits'#13#10'WHERE ID = :PermitID'
    Parameters = <
      item
        Name = 'PermitID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Prepared = True
    Left = 256
    Top = 32
    object datPermitID: TAutoIncField
      FieldName = 'ID'
      ProviderFlags = [pfInKey]
      ReadOnly = True
    end
    object datPermitClosedDate: TDateTimeField
      FieldName = 'ClosedDate'
    end
    object datPermitClosedComments: TWideStringField
      FieldName = 'ClosedComments'
      Size = 500
    end
    object datPermitLinkedJobID: TIntegerField
      FieldName = 'LinkedJobID'
    end
    object datPermitClosedReasonID: TIntegerField
      FieldName = 'ClosedReasonID'
    end
    object datPermitContractorID: TIntegerField
      FieldName = 'ContractorID'
    end
  end
  object dspPermit: TDataSetProvider
    DataSet = datPermit
    UpdateMode = upWhereKeyOnly
    Left = 256
    Top = 80
  end
  object cdsPermit: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspPermit'
    BeforePost = cdsPermitBeforePost
    Left = 256
    Top = 128
  end
  object dsPermit: TDataSource
    DataSet = cdsPermit
    Left = 256
    Top = 184
  end
  object qryPermitClosedReason: TADODataSet
    Connection = dmLeads.ConnPermits
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT * FROM PermitClosedReason'
    Parameters = <>
    Left = 40
    Top = 129
  end
  object dsPermitClosedReason: TDataSource
    DataSet = qryPermitClosedReason
    Left = 40
    Top = 177
  end
  object qryPCJobData: TADODataSet
    Connection = dmLeads.ConnMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9'ID'#13#10#9',JobNum'#13#10#9',Part'#13#10#9',CAST(JobNum AS VARCHAR(10)) + ' +
      #39'-'#39' + CAST(Part AS VARCHAR(10)) '#13#10#9',CASE '#13#10#9#9'WHEN LEN(CAST(Part ' +
      'AS VARCHAR(10)) ) = 0 THEN CAST(JobNum AS VARCHAR(10)) '#13#10#9' ELSE ' +
      'CAST(JobNum AS VARCHAR(10))+'#39'-'#39'+CAST(Part AS VARCHAR(10)) '#13#10#9' EN' +
      'D AS JobNumPart '#13#10'FROM PCJobData'#13#10'WHERE ID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 19
        Size = 19
        Value = Null
      end>
    Left = 152
    Top = 129
  end
  object dsPCJobData: TDataSource
    DataSet = qryPCJobData
    Left = 152
    Top = 177
  end
end

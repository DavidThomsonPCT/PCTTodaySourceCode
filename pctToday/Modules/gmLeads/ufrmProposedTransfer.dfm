object frmProposedTransfer: TfrmProposedTransfer
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  Caption = 'Proposed Sales Rep'
  ClientHeight = 296
  ClientWidth = 554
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
  object pnlComments: TJvCaptionPanel
    Left = 0
    Top = 127
    Width = 554
    Height = 169
    Align = alClient
    Buttons = []
    Caption = 'Proposed Sales Rep'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    ExplicitTop = 145
    ExplicitHeight = 168
    object Label1: TLabel
      Left = 16
      Top = 32
      Width = 47
      Height = 13
      Alignment = taRightJustify
      Caption = 'Sales Rep'
    end
    object Label2: TLabel
      Left = 245
      Top = 32
      Width = 50
      Height = 13
      Alignment = taRightJustify
      Caption = 'Logged By'
    end
    object Label3: TLabel
      Left = 400
      Top = 32
      Width = 23
      Height = 13
      Alignment = taRightJustify
      Caption = 'Date'
    end
    object Label4: TLabel
      Left = 18
      Top = 56
      Width = 45
      Height = 13
      Alignment = taRightJustify
      Caption = 'Comment'
    end
    object edtComments: TcxDBMemo
      Left = 69
      Top = 56
      DataBinding.DataField = 'Comment'
      DataBinding.DataSource = dsProposed
      TabOrder = 0
      Height = 97
      Width = 430
    end
    object edtProposedSalesRep: TcxDBLookupComboBox
      Left = 69
      Top = 29
      DataBinding.DataField = 'ProposedSalesRep'
      DataBinding.DataSource = dsProposed
      Properties.Alignment.Horz = taCenter
      Properties.KeyFieldNames = 'SalesRep'
      Properties.ListColumns = <
        item
          FieldName = 'SalesRep'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsSalesRep
      TabOrder = 1
      Width = 65
    end
    object edtLoggedBy: TcxDBTextEdit
      Left = 301
      Top = 29
      DataBinding.DataField = 'LoggedBy'
      DataBinding.DataSource = dsProposed
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 92
    end
    object edtLoggedDate: TcxDBDateEdit
      Left = 429
      Top = 29
      DataBinding.DataField = 'LoggedDate'
      DataBinding.DataSource = dsProposed
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 70
    end
  end
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 554
    Height = 41
    Align = alTop
    TabOrder = 1
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 86
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmLeads.imgLstNavButtons
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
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
  end
  object pnlContractorInfo: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 554
    Height = 86
    Align = alTop
    Buttons = []
    Caption = 'Contractor Info'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    object Label5: TLabel
      Left = 56
      Top = 29
      Width = 27
      Height = 13
      Alignment = taRightJustify
      Caption = 'Name'
    end
    object Label6: TLabel
      Left = 10
      Top = 56
      Width = 73
      Height = 13
      Alignment = taRightJustify
      Caption = 'Cab. Sales Rep'
    end
    object edtName: TcxDBTextEdit
      Left = 89
      Top = 26
      DataBinding.DataField = 'Name'
      DataBinding.DataSource = dsContractorInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 410
    end
    object edtSalesPerson: TcxDBTextEdit
      Left = 89
      Top = 53
      DataBinding.DataField = 'Sales_Person'
      DataBinding.DataSource = dsContractorInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 72
    end
  end
  object datProposed: TADODataSet
    Connection = dmLeads.ConnMPCS
    CursorType = ctStatic
    OnNewRecord = datProposedNewRecord
    CommandText = 
      'SELECT '#13#10#9'ContractorID'#13#10#9',ProposedSalesRep'#13#10#9',Comment'#13#10#9',LoggedB' +
      'y'#13#10#9',LoggedDate'#13#10'FROM ContractorTransfer'#13#10'WHERE ContractorID = :' +
      'ContractorID'
    Parameters = <
      item
        Name = 'ContractorID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 272
    Top = 127
  end
  object dsProposed: TDataSource
    DataSet = datProposed
    Left = 368
    Top = 127
  end
  object alDB: TActionList
    Images = dmLeads.imgLstNavButtons
    OnUpdate = alDBUpdate
    Left = 200
    Top = 128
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
  object qrySalesRep: TADODataSet
    Connection = dmLeads.ConnMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT SalesRep'#13#10'FROM SalesReps'#13#10'WHERE Active = 1'#13#10'ORDER BY Sale' +
      'sRep'
    Parameters = <>
    Left = 104
    Top = 137
  end
  object dsSalesRep: TDataSource
    DataSet = qrySalesRep
    Left = 152
    Top = 129
  end
  object qryContractorInfo: TADODataSet
    Connection = dmLeads.ConnMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT ID'#13#10#9',Name'#13#10#9',Sales_Person '#13#10'FROM Contractor '#13#10'WHERE ID =' +
      ' :ContractorID'
    Parameters = <
      item
        Name = 'ContractorID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 18
        Size = 19
        Value = Null
      end>
    Left = 264
    Top = 209
  end
  object dsContractorInfo: TDataSource
    DataSet = qryContractorInfo
    Left = 384
    Top = 209
  end
end

object frmAddEmployee: TfrmAddEmployee
  Left = 0
  Top = 0
  Caption = 'Add Employee to Skill Matrix'
  ClientHeight = 74
  ClientWidth = 690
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
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 0
    Width = 690
    Height = 74
    Align = alClient
    AutoDrag = False
    Buttons = []
    Caption = 'Add Employee'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    object cxLabel1: TcxLabel
      Left = 24
      Top = 32
      Caption = 'Employee Name'
      TabOrder = 0
    end
    object cbEmployeeID: TcxDBLookupComboBox
      Left = 121
      Top = 31
      DataBinding.DataField = 'EmployeeID'
      DataBinding.DataSource = dsCrossTrained
      Properties.Alignment.Horz = taCenter
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'FullName'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsEmployees
      TabOrder = 1
      Width = 304
    end
    object cxButton1: TcxButton
      Left = 448
      Top = 25
      Width = 95
      Height = 35
      Action = acSave
      TabOrder = 2
    end
    object cxButton2: TcxButton
      Left = 569
      Top = 25
      Width = 95
      Height = 35
      Action = acCancel
      TabOrder = 3
    end
  end
  object dsCrossTrained: TDataSource
    DataSet = datCrossTrained
    Left = 224
    Top = 24
  end
  object dsEmployees: TDataSource
    DataSet = qryEmployees
    Left = 352
    Top = 24
  end
  object ActionList1: TActionList
    Images = dmShopStaffing.ButtonImageList
    OnUpdate = ActionList1Update
    Left = 120
    Top = 16
    object acSave: TAction
      Caption = 'Add'
      ImageIndex = 8
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Caption = 'Cancel'
      ImageIndex = 9
      OnExecute = acCancelExecute
    end
  end
  object datCrossTrained: TFDQuery
    OnNewRecord = datCrossTrainedNewRecord
    Connection = dmShopStaffing.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM Training_CrossTrained'
      'WHERE EmployeeID = 0')
    Left = 192
    Top = 24
  end
  object qryEmployees: TFDQuery
    Connection = dmShopStaffing.conMPCS
    SQL.Strings = (
      
        'SELECT E.EmployeeID AS ID, E.FullName, EL.JobTitle, E.BadgeNumbe' +
        'r'
      'FROM vTraining_Employees E'
      
        #9'LEFT OUTER JOIN Training_CrossTrained CT ON CT.EmployeeID = E.E' +
        'mployeeID'
      
        #9'LEFt OUTER JOIN HR.dbo.vEmployeeList EL ON EL.BadgeNumber = E.B' +
        'adgeNumber'
      'WHERE E.TermDate IS NULL AND E.BadgeNumber <> -1'
      #9'AND CT.EmployeeID IS NULL'
      'ORDER BY E.FullName')
    Left = 320
    Top = 24
  end
end

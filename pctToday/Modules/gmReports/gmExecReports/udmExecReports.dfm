object dmExecReports: TdmExecReports
  OnCreate = DataModuleCreate
  Height = 480
  Width = 640
  object dbReports: TADOConnection
    ConnectionString = 
      'Provider=SQLOLEDB.1;Integrated Security=SSPI;Persist Security In' +
      'fo=False;Initial Catalog=pctToday;Data Source=PCT-SQLPROD;Use Pr' +
      'ocedure for Prepare=1;Auto Translate=True;Packet Size=4096;Works' +
      'tation ID=QCT1250-98TW0K4;Use Encryption for Data=False;Tag with' +
      ' column collation when possible=False;'
    LoginPrompt = False
    Provider = 'SQLOLEDB.1'
    Left = 62
    Top = 40
  end
end

object dmJobSearchProduction: TdmJobSearchProduction
  OnCreate = DataModuleCreate
  Height = 272
  Width = 388
  object conMPCS: TADOConnection
    ConnectionString = 
      'Provider=SQLOLEDB.1;Integrated Security=SSPI;Persist Security In' +
      'fo=False;Initial Catalog=mpcs;Data Source=PCT-SQLPROD;'
    LoginPrompt = False
    Provider = 'SQLOLEDB.1'
    Left = 40
    Top = 32
  end
end

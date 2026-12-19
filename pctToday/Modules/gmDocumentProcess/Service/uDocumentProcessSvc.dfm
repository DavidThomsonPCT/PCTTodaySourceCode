object DocumentProcessSvc: TDocumentProcessSvc
  AllowPause = False
  DisplayName = 'PCT Document Process'
  OnExecute = ServiceExecute
  OnStart = ServiceStart
  OnStop = ServiceStop
  Height = 150
  Width = 215
end

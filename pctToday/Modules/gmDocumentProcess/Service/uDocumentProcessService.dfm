object DocumentProcessService: TDocumentProcessService
  AllowPause = False
  DisplayName = 'DocumentProcess'
  OnExecute = ServiceExecute
  OnStart = ServiceStart
  OnStop = ServiceStop
  Height = 150
  Width = 215
end

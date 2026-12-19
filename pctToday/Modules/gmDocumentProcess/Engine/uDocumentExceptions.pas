unit uDocumentExceptions;

interface

uses
  System.SysUtils;

type
  EBusinessRuleException = class(Exception);
  EFileInUseException = class(Exception);

implementation

end.

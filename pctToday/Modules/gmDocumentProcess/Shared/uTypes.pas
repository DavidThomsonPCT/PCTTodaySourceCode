unit uTypes;

interface

type
  TDocumentType =
  (
    dtUnknown,
    dtGreenFolder,
    dtWorkOrder,
    dtCustomApp,
    dtSurvey
  );

  TDocumentInfo = record
    FileName      : string;
    FullPath      : string;
    DocumentType  : TDocumentType;
    DocumentID    : string;
    JobNumber     : Integer;
    Part          : string;
    Destination   : string;
  end;

const
  PROCESS_SURVEY       = 2;
  PROCESS_GREEN_FOLDER = 3;
  PROCESS_WORKORDER    = 7;
  PROCESS_CUSTOM_APP   = 8;

function DocumentTypeToString(
  AType : TDocumentType) : string;

implementation

function DocumentTypeToString(
  AType : TDocumentType) : string;
begin

  case AType of

    dtGreenFolder :
      Result := 'Green Folder';

    dtWorkOrder :
      Result := 'Work Order';

    dtCustomApp :
      Result := 'Custom App';

    dtSurvey :
      Result := 'Customer Survey';

  else
    Result := 'Unknown';
  end;

end;

end.